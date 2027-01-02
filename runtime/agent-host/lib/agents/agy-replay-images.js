// Reattach user-uploaded images to acp:agy `session/load` replays.
//
// Antigravity's `agy acp` (verified on 1.6.7) replays `user_message_chunk` as
// text-only during `session/load`, dropping user images even though `agy` saves
// the original files under `~/.gemini/antigravity-cli/brain/<id>/.user_uploaded/`
// and records them in `.system_generated/logs/transcript_full.jsonl`.
//
// Once `agy acp` emits native image chunks on replay, any `user.message` that
// already carries `images` is left untouched automatically.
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

/**
 * Parses `USER_INPUT` entries from Antigravity's `transcript_full.jsonl`.
 * Returns `[{ text, imagePaths }]` in chronological order.
 */
export function parseAgyTranscriptUserImages(jsonlText) {
  if (typeof jsonlText !== 'string' || !jsonlText) return [];
  const entries = [];
  for (const rawLine of jsonlText.split('\n')) {
    const line = rawLine.trim();
    if (!line) continue;
    let obj;
    try {
      obj = JSON.parse(line);
    } catch {
      continue;
    }
    if (obj?.type !== 'USER_INPUT') continue;
    if (obj.source !== 'USER_EXPLICIT' && obj.source !== 'USER') continue;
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
    entries.push({ text, imagePaths });
  }
  return entries;
}

async function buildImageRef(rawPath, uploadDirReal) {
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

/**
 * Enriches `user.message` events in an `acp:agy` session history with lazy
 * `ImageRef`s recovered from local Antigravity session storage.
 */
export async function enrichAgyReplayImages(history, sessionId, { home = homedir(), brainDir } = {}) {
  if (!Array.isArray(history) || history.length === 0) return history;
  if (typeof sessionId !== 'string' || !SAFE_SESSION_ID.test(sessionId) || sessionId.includes('..')) return history;
  if (!history.some(event => event?.type === 'user.message' && !event.images?.length)) return history;

  const sessionDir = join(brainDir ?? join(home, '.gemini', 'antigravity-cli', 'brain'), sessionId);
  const transcriptPath = join(sessionDir, '.system_generated', 'logs', 'transcript_full.jsonl');
  const uploadDir = join(sessionDir, '.user_uploaded');

  let jsonl;
  let uploadDirReal;
  try {
    [jsonl, uploadDirReal] = await Promise.all([readFile(transcriptPath, 'utf8'), realpath(uploadDir)]);
  } catch {
    return history;
  }

  const entries = parseAgyTranscriptUserImages(jsonl);
  if (!entries.some(entry => entry.imagePaths.length > 0)) return history;

  const refCache = new Map();
  const resolveRef = async rawPath => {
    if (!refCache.has(rawPath)) refCache.set(rawPath, buildImageRef(rawPath, uploadDirReal));
    return refCache.get(rawPath);
  };

  let cursor = 0;
  let changed = false;
  const enriched = [];

  for (const event of history) {
    if (event?.type !== 'user.message') {
      enriched.push(event);
      continue;
    }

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
      if (!event.images?.length && entry.imagePaths.length > 0) {
        const refs = (await Promise.all(entry.imagePaths.map(resolveRef))).filter(Boolean);
        if (refs.length > 0) {
          enriched.push({ ...event, images: refs });
          changed = true;
          continue;
        }
      }
    }

    enriched.push(event);
  }

  return changed ? enriched : history;
}
