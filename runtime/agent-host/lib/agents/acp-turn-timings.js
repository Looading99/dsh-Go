// Persistent per-session live turn timings for ACP backends.
//
// ACP `session/load` notifications carry no timestamps, so `AcpTranslator` stamps
// every replayed event with `Date.now()` in a single tick (0-5 ms per turn).
// Rather than fabricating durations from external log files, the host records
// exact wall-clock start/end times for turns that actually ran live here and
// marks any remaining synthetic replay turns as `untimed: true` so clients can
// honestly show "unknown duration" instead of "<0.1 s" / "0:00".
import { createHash } from 'node:crypto';
import { mkdir, readFile, rename, writeFile } from 'node:fs/promises';
import { dirname, join } from 'node:path';

const MAX_SESSIONS = 200;
const MAX_TURNS_PER_SESSION = 500;
// Slack before `backend.open()` start time to detect synthetic `Date.now()` replay timestamps.
const REPLAY_CLOCK_SLACK_MS = 1000;

export function hashPrompt(text) {
  if (typeof text !== 'string') return null;
  const normalized = text.replace(/\r\n/g, '\n').trim().replace(/^@\[Quote\]\s*/, '');
  if (!normalized) return null;
  return createHash('sha256').update(normalized).digest('hex').slice(0, 16);
}

const finiteMs = value => (typeof value === 'number' && Number.isFinite(value) ? Math.trunc(value) : null);

function parseRecord(raw) {
  if (!raw || typeof raw !== 'object' || Array.isArray(raw)) return null;
  const startedAt = finiteMs(raw.startedAt);
  const endedAt = finiteMs(raw.endedAt);
  if (startedAt === null || endedAt === null || endedAt < startedAt) return null;
  const turn = typeof raw.turn === 'number' && Number.isInteger(raw.turn) && raw.turn > 0 ? raw.turn : null;
  const promptHash = typeof raw.promptHash === 'string' && raw.promptHash ? raw.promptHash : null;
  return { turn, promptHash, startedAt, endedAt };
}

function parseStore(raw) {
  const map = new Map();
  if (!raw || typeof raw !== 'object' || Array.isArray(raw)) return map;
  for (const [key, list] of Object.entries(raw)) {
    if (typeof key !== 'string' || !key || !Array.isArray(list)) continue;
    const records = list.map(parseRecord).filter(Boolean).slice(-MAX_TURNS_PER_SESSION);
    if (records.length > 0) map.set(key, records);
  }
  while (map.size > MAX_SESSIONS) map.delete(map.keys().next().value);
  return map;
}

export class AcpTurnTimings {
  #file;
  #loaded;
  #writing = Promise.resolve();
  #seq = 0;

  constructor(dataRoot) {
    this.#file = dataRoot ? join(dataRoot, 'acp-turn-timings.json') : undefined;
  }

  #read() {
    return this.#loaded ??= (this.#file
      ? readFile(this.#file, 'utf8').then(text => parseStore(JSON.parse(text))).catch(() => new Map())
      : Promise.resolve(new Map()));
  }

  async get(key) {
    const records = (await this.#read()).get(key);
    return records ? records.map(r => ({ ...r })) : [];
  }

  async record(key, entry) {
    if (typeof key !== 'string' || !key) return;
    const parsed = parseRecord(entry);
    if (!parsed) return;
    const store = await this.#read();
    const existing = store.get(key) ?? [];
    const next = parsed.turn === null
      ? [...existing, parsed]
      : [...existing.filter(r => r.turn !== parsed.turn), parsed];
    const trimmed = next.slice(-MAX_TURNS_PER_SESSION);
    store.delete(key);
    store.set(key, trimmed);
    while (store.size > MAX_SESSIONS) store.delete(store.keys().next().value);
    if (!this.#file) return;
    const snapshot = JSON.stringify(Object.fromEntries(store));
    const op = this.#writing.then(async () => {
      await mkdir(dirname(this.#file), { recursive: true, mode: 0o700 });
      const tmp = `${this.#file}.${process.pid}.${++this.#seq}.tmp`;
      await writeFile(tmp, snapshot, { mode: 0o600 });
      await rename(tmp, this.#file);
    });
    this.#writing = op.catch(() => {});
    await op;
  }

  /**
   * Restores host-recorded live turn timestamps onto synthetic ACP replay turns,
   * and marks any unmatched synthetic replay turn as `untimed: true`.
   * Turns that already carry real historical timestamps (`< replayStartedAt - slack`)
   * are left untouched automatically.
   */
  async applyReplay(key, history, { replayStartedAt = Date.now() } = {}) {
    if (!Array.isArray(history) || history.length === 0) return history;
    const cutoff = replayStartedAt - REPLAY_CLOCK_SLACK_MS;

    // Group top-level turns by walking turn.start .. turn.end.
    const turns = [];
    let current = null;
    for (let i = 0; i < history.length; i++) {
      const event = history[i];
      if (!event || event.parentCallId !== undefined) continue;
      if (event.type === 'turn.start') {
        current = {
          turn: typeof event.turn === 'number' ? event.turn : null,
          startIndex: i,
          endIndex: -1,
          startTime: finiteMs(event.time),
          endTime: null,
          alreadyUntimed: event.untimed === true,
          promptHash: null,
        };
      } else if (event.type === 'user.message' && current && current.promptHash === null) {
        if ((event.source ?? 'user') === 'user') current.promptHash = hashPrompt(event.text);
      } else if (event.type === 'turn.end' && current && (event.turn === undefined || current.turn === null || event.turn === current.turn)) {
        current.endIndex = i;
        current.endTime = finiteMs(event.time);
        current.alreadyUntimed = current.alreadyUntimed || event.untimed === true;
        turns.push(current);
        current = null;
      }
    }

    const synthetic = turns.filter(t =>
      !t.alreadyUntimed
      && t.startTime !== null
      && t.endTime !== null
      && t.startTime >= cutoff
      && t.endTime >= cutoff);

    if (synthetic.length === 0) return history;

    const saved = await this.get(key);
    const used = new Set();
    const matched = new Map(); // turn object -> saved record

    // Pass 1: exact (turn, promptHash) match.
    for (const t of synthetic) {
      for (let j = saved.length - 1; j >= 0; j--) {
        if (used.has(j)) continue;
        const rec = saved[j];
        if (rec.turn !== null && rec.turn === t.turn && rec.promptHash === t.promptHash) {
          used.add(j);
          matched.set(t, rec);
          break;
        }
      }
    }

    // Pass 2: reverse-order promptHash match (most recent turns first) for renumbered/trimmed replays.
    for (let i = synthetic.length - 1; i >= 0; i--) {
      const t = synthetic[i];
      if (matched.has(t) || t.promptHash === null) continue;
      for (let j = saved.length - 1; j >= 0; j--) {
        if (used.has(j)) continue;
        const rec = saved[j];
        if (rec.promptHash === t.promptHash) {
          used.add(j);
          matched.set(t, rec);
          break;
        }
      }
    }

    const out = history.slice();
    for (const t of synthetic) {
      const rec = matched.get(t);
      if (rec) {
        for (let i = t.startIndex; i <= t.endIndex; i++) {
          const ev = out[i];
          if (!ev || ev.parentCallId !== undefined) continue;
          if (ev.type === 'turn.start' || ev.type === 'user.message') {
            const copy = { ...ev, time: rec.startedAt };
            delete copy.untimed;
            out[i] = copy;
          } else if (ev.type === 'turn.end' || ev.type === 'assistant.message' || ev.type === 'usage') {
            const copy = { ...ev, time: rec.endedAt };
            delete copy.untimed;
            out[i] = copy;
          } else if (typeof ev.time === 'number') {
            const clamped = Math.min(Math.max(ev.time, rec.startedAt), rec.endedAt);
            out[i] = { ...ev, time: clamped };
          }
        }
      } else {
        out[t.startIndex] = { ...out[t.startIndex], untimed: true };
        out[t.endIndex] = { ...out[t.endIndex], untimed: true };
      }
    }

    return out;
  }
}
