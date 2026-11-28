#!/usr/bin/env bash
# The project's check. It runs apart from the work and sees only a copy of out/, at $LUSH_JUDGED (or ../../out locally):
# out/result.txt must match an independent recount of out/widgets.txt.
set -euo pipefail
judged="${LUSH_JUDGED:-$(cd "$(dirname "$0")/../.." && pwd)/out}"
want="blue=$(awk '$2=="blue"' "$judged/widgets.txt" | wc -l | tr -d ' ') total=$(wc -l < "$judged/widgets.txt" | tr -d ' ')"
got="$(cat "$judged/result.txt" 2>/dev/null || true)"
[[ "$got" == "$want" ]] && echo "ok: $got" || { echo "mismatch: got '$got', want '$want'"; exit 1; }
