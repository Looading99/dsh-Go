#!/usr/bin/env bash
# Records real example-plugin traffic and validates it against schema/*.schema.json:
#   examples/plugins/e2e/host-e2e.sh --capture
# Every request and frame passes through scripts/wire-capture.mjs. Never touches ~/.dsh.
#
#   sdk/plugin-kit/scripts/wire-check.sh --dsh-prefix DIR --pnpm BIN [--keep]
# --dsh-prefix is a DSH install with dsh-go-bridge loaded; its path is passed through.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$HERE/../.." && pwd)"
if [[ $# -eq 0 ]]; then
  echo "usage: $0 --dsh-prefix DIR --pnpm BIN [--keep]" >&2
  exit 2
fi
NODE="$(command -v node)"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/dsh-go-wire.XXXXXX")"
KEEP=0
for arg in "$@"; do [[ $arg == --keep ]] && KEEP=1; done
cleanup() { if [[ $KEEP == 1 ]]; then echo "kept $TMP"; else rm -rf "$TMP"; fi; }
trap cleanup EXIT
trap 'exit 130' INT TERM
ex_rc=0
"$REPO/examples/plugins/e2e/host-e2e.sh" "$@" --capture "$TMP/wire-examples.jsonl" > "$TMP/examples.out" 2>&1 || ex_rc=$?
tail -1 "$TMP/examples.out"
if [[ $ex_rc -ne 0 ]]; then
  tail -30 "$TMP/examples.out" >&2
  exit "$ex_rc"
fi
echo "== schema validation"
wc -l "$TMP"/wire-examples.jsonl | sed 's/^/  /'
"$NODE" "$HERE/validate-wire.mjs" "$TMP"/wire-examples.jsonl
echo "examples exit $ex_rc"
