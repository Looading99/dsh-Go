// Backend diagnostics and package-manager output meet the same log boundary.
// Keep useful failures without credentials, URL paths/query or terminal color.
export function cleanAgentDiagnostic(line) {
  return String(line ?? '').replace(/\x1b\[[0-9;]*m/g, '')
    .replace(/https?:\/\/\S+/gi, value => { try { return new URL(value).origin; } catch { return '[url]'; } })
    .replace(/\b(Bearer|Basic)\s+[^\s,;"'<>]+/gi, '$1 [redacted]')
    .replace(/((?:_auth(?:Token)?|authorization|api[_-]?key|access[_-]?token)["']?\s*[=:]\s*["']?)[^\s,;"'<>]+/gi, '$1[redacted]')
    .replace(/\b(?:sk-|npm_)[A-Za-z0-9_-]+/g, '[redacted]');
}

/**
 * Formats an Error / AcpRpcError for client replies and logs, preserving
 * JSON-RPC `error.data.details` (or `detail`/`message`/`reason`) instead of
 * collapsing failures to a bare "Internal error".
 */
export function formatAgentError(error) {
  const base = cleanAgentDiagnostic(error?.message ?? error ?? '').trim();
  const data = error?.data;
  let detail = '';
  if (typeof data === 'string') {
    detail = data.trim();
  } else if (data && typeof data === 'object') {
    for (const key of ['details', 'detail', 'message', 'reason', 'error']) {
      if (typeof data[key] === 'string' && data[key].trim()) {
        detail = data[key].trim();
        break;
      }
    }
  }
  const cleanDetail = detail ? cleanAgentDiagnostic(detail).trim() : '';
  if (!cleanDetail) return base || 'unknown error';
  if (!base) return cleanDetail;
  if (base.toLowerCase().includes(cleanDetail.toLowerCase())) return base;
  return `${base}: ${cleanDetail}`;
}
