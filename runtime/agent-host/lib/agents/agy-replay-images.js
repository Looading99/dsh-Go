// Reattach user-uploaded images and accurate step/token usage to acp:agy
// `session/load` replays.
//
// Antigravity's `agy acp` (verified on 1.6.7) replays `user_message_chunk` as
// text-only during `session/load` and omits per-step token usage, even though
// `agy` persists the original images under `.user_uploaded/` and exact per-step
// `PLANNER_RESPONSE` token counts in `.system_generated/logs/transcript_full.jsonl`.
//
// Note: this module deliberately does NOT synthesize turn durations from
// `transcript_full.jsonl` (`created_at` marks step start, not completion).
// Turn durations are tracked separately by `AcpTurnTimings` for live host runs.
//
// Once `agy acp` emits native image chunks or usage on replay, any event/turn
// that already carries them is left untouched automatically.
import { createHash } from 'node:crypto';
import { readFile, realpath, stat } from 'node:fs/promises';
import { homedir } from 'node:os';
import { basename, join, sep } from 'node:path';
import { dimensions } from './image-input.js';

const MAX_REPLAY_IMAGE_BYTES = 25 * 1024 * 1024;
const SAFE_SESSION_ID = /^[\w.-]+$/;

function normalizePromptText(text) {
  if (typeof text !== 'string') return '';
  return text.replace(/\r\n/g, '\n').trim();
}

function promptsMatch(replayText, transcriptText) {
  const a = normalizePromptText(replayText);
  const b = normalizePromptText(transcriptText);
  if (a === b) return true;
  if (!a || !b) return false;
  // Antigravity CLI may prefix `@[Quote] ` in transcript while ACP replays the text without it.
  const aClean = a.replace(/^@\[Quote\]\s*/, '');
  const bClean = b.replace(/^@\[Quote\]\s*/, '');
  if (aClean === bClean) return true;
  return false;
}

const nonNegativeInt = value =>
  (typeof value === 'number' && Number.isFinite(value) && value >= 0 ? Math.trunc(value) : null);

/**
 * Parses chronological turns from Antigravity's `transcript_full.jsonl`.
 * Returns `[{ text, imagePaths, steps }]`, where each step is
 * `{ model?, usage: { input, output, cacheRead? } }`.
 */
export function parseAgyTranscriptTurns(jsonlText) {
  if (typeof jsonlText !== 'string' || !jsonlText) return [];
  const entries = [];
  let current = null;
  for (const rawLine of jsonlText.split('\n')) {
    const line = rawLine.trim();
    if (!line) continue;
    let obj;
    try {
      obj = JSON.parse(line);
    } catch {
      continue;
    }
    if (obj?.type === 'USER_INPUT' && (obj.source === 'USER_EXPLICIT' || obj.source === 'USER')) {
      const content = typeof obj.content === 'string' ? obj.content : '';
      const reqMatch = /<USER_REQUEST>\r?\n?([\s\S]*?)\r?\n?<\/USER_REQUEST>/.exec(content);
      const metaMatch = /<ADDITIONAL_METADATA>([\s\S]*?)<\/ADDITIONAL_METADATA>/.exec(content);
      const text = reqMatch
        ? reqMatch[1].trim()
        : content.replace(/<ADDITIONAL_METADATA>[\s\S]*?<\/ADDITIONAL_METADATA>/g, '').trim();

      const imagePaths = [];
      if (metaMatch) {
        const metaLines = metaMatch[1].split(/\r?\n/);
        let inUploads = false;
        for (const metaLine of metaLines) {
          if (!inUploads) {
            if (/^The user has uploaded \d+ image\(s\):/i.test(metaLine.trim())) inUploads = true;
            continue;
          }
          const item = /^-\s+(.+)$/.exec(metaLine.trim());
          if (!item) break;
          const p = item[1].trim();
          if (p) imagePaths.push(p);
        }
      }
      current = { text, imagePaths, steps: [] };
      entries.push(current);
      continue;
    }
    if (obj?.type === 'PLANNER_RESPONSE' && current) {
      const input = nonNegativeInt(obj.input_tokens);
      const output = nonNegativeInt(obj.output_tokens);
      const cacheRead = nonNegativeInt(obj.cache_read_tokens);
      if (input !== null || output !== null || cacheRead !== null) {
        const inCount = input ?? 0;
        const outCount = output ?? 0;
        const cacheCount = cacheRead ?? 0;
        if (inCount + outCount + cacheCount > 0) {
          const model = typeof obj.model === 'string' && obj.model.trim() ? obj.model.trim() : undefined;
          current.steps.push({
            ...(model ? { model } : {}),
            usage: {
              input: inCount,
              output: outCount,
              ...(cacheCount > 0 ? { cacheRead: cacheCount } : {}),
            },
          });
        }
      }
    }
  }
  return entries;
}

/**
 * Parses `USER_INPUT` entries from Antigravity's `transcript_full.jsonl`.
 * Returns `[{ text, imagePaths }]` in chronological order.
 */
export function parseAgyTranscriptUserImages(jsonlText) {
  return parseAgyTranscriptTurns(jsonlText).map(({ text, imagePaths }) => ({ text, imagePaths }));
}

async function buildImageRef(rawPath, uploadDirReal) {
  if (!uploadDirReal) return null;
  let real;
  try {
    real = await realpath(rawPath);
  } catch {
    return null;
  }
  // Strictly contain reads to this session's `.user_uploaded/` directory.
  if (!real.startsWith(uploadDirReal + sep)) return null;
  let info;
  try {
    info = await stat(real);
  } catch {
    return null;
  }
  if (!info.isFile() || info.size <= 0 || info.size > MAX_REPLAY_IMAGE_BYTES) return null;
  let dims;
  try {
    const bytes = await readFile(real);
    dims = dimensions(bytes);
  } catch {
    return null;
  }
  const id = `agy-${createHash('sha256').update(real).digest('hex').slice(0, 16)}`;
  return {
    id,
    mediaType: dims.mediaType,
    width: dims.width,
    height: dims.height,
    bytes: info.size,
    name: basename(real),
    read: signal => readFile(real, signal ? { signal } : undefined),
  };
}

function turnsWithNativeUsage(history) {
  const seen = new Set();
  for (const event of history) {
    if (!event || event.parentCallId !== undefined) continue;
    if (typeof event.turn !== 'number') continue;
    if (event.type === 'usage' || ((event.type === 'assistant.message' || event.type === 'turn.end') && event.usage)) {
      seen.add(event.turn);
    }
  }
  return seen;
}

/**
 * Enriches an `acp:agy` `session/load` replay with:
 * 1. Missing user-uploaded image `ImageRef`s from `.user_uploaded/`.
 * 2. Missing per-step `usage` events (steps + token counts) and final
 *    `context.usage` from `transcript_full.jsonl`.
 */
export async function enrichAgyReplay(history, sessionId, { home = homedir(), brainDir, includeUsage = true } = {}) {
  if (!Array.isArray(history) || history.length === 0) return history;
  if (typeof sessionId !== 'string' || !SAFE_SESSION_ID.test(sessionId) || sessionId.includes('..')) return history;

  const needsImages = history.some(event => event?.type === 'user.message' && !event.images?.length);
  const nativeUsageTurns = includeUsage ? turnsWithNativeUsage(history) : new Set();
  const needsUsage = includeUsage && history.some(event =>
    event?.parentCallId === undefined && event.type === 'turn.end' && typeof event.turn === 'number' && !nativeUsageTurns.has(event.turn));
  if (!needsImages && !needsUsage) return history;

  const sessionDir = join(brainDir ?? join(home, '.gemini', 'antigravity-cli', 'brain'), sessionId);
  const transcriptPath = join(sessionDir, '.system_generated', 'logs', 'transcript_full.jsonl');
  const uploadDir = join(sessionDir, '.user_uploaded');

  let jsonl;
  try {
    jsonl = await readFile(transcriptPath, 'utf8');
  } catch {
    return history;
  }

  const entries = parseAgyTranscriptTurns(jsonl);
  if (entries.length === 0) return history;

  const hasAnyImages = needsImages && entries.some(entry => entry.imagePaths.length > 0);
  const uploadDirReal = hasAnyImages ? await realpath(uploadDir).catch(() => null) : null;

  const refCache = new Map();
  const resolveRef = async rawPath => {
    if (!refCache.has(rawPath)) refCache.set(rawPath, buildImageRef(rawPath, uploadDirReal));
    return refCache.get(rawPath);
  };

  let cursor = 0;
  let changed = false;
  const matchedByTurn = new Map(); // turn number -> transcript entry
  const enriched = [];

  for (const event of history) {
    if (event?.parentCallId === undefined && event.type === 'user.message' && (event.source ?? 'user') === 'user') {
      let matchedIndex = -1;
      for (let i = cursor; i < entries.length; i++) {
        if (promptsMatch(event.text, entries[i].text)) {
          matchedIndex = i;
          break;
        }
      }
      if (matchedIndex >= 0) {
        cursor = matchedIndex + 1;
        const entry = entries[matchedIndex];
        if (typeof event.turn === 'number') matchedByTurn.set(event.turn, entry);
        if (uploadDirReal && !event.images?.length && entry.imagePaths.length > 0) {
          const refs = (await Promise.all(entry.imagePaths.map(resolveRef))).filter(Boolean);
          if (refs.length > 0) {
            enriched.push({ ...event, images: refs });
            changed = true;
            continue;
          }
        }
      }
      enriched.push(event);
      continue;
    }

    if (needsUsage && event?.parentCallId === undefined && event.type === 'turn.end' && typeof event.turn === 'number' && !nativeUsageTurns.has(event.turn)) {
      const entry = matchedByTurn.get(event.turn);
      if (entry?.steps.length) {
        const time = typeof event.time === 'number' ? event.time : Date.now();
        for (const step of entry.steps) {
          enriched.push({
            type: 'usage',
            turn: event.turn,
            usage: step.usage,
            ...(step.model ? { model: step.model } : {}),
            time,
          });
        }
        changed = true;
      }
    }

    enriched.push(event);
  }

  // If the replay did not carry `context.usage`, seed it from the last matched step.
  if (includeUsage && !history.some(event => event?.parentCallId === undefined && event.type === 'context.usage')) {
    let lastUsed = 0;
    for (const entry of matchedByTurn.values()) {
      const lastStep = entry.steps.at(-1);
      if (!lastStep) continue;
      const { input = 0, output = 0, cacheRead = 0 } = lastStep.usage;
      const used = input + output + cacheRead;
      if (used > 0) lastUsed = used;
    }
    if (lastUsed > 0) {
      enriched.push({ type: 'context.usage', used: lastUsed });
      changed = true;
    }
  }

  return changed ? enriched : history;
}

/**
 * Enriches `user.message` events in an `acp:agy` session history with lazy
 * `ImageRef`s recovered from local Antigravity session storage.
 */
export function enrichAgyReplayImages(history, sessionId, options = {}) {
  return enrichAgyReplay(history, sessionId, { ...options, includeUsage: false });
}
