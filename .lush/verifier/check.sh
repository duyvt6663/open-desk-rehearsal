#!/usr/bin/env bash
# The project's check: result.txt must match an independent recount of widgets.txt.
set -euo pipefail
root="$(cd "$(dirname "$0")/../.." && pwd)"
want="blue=$(awk '$2=="blue"' "$root/widgets.txt" | wc -l | tr -d ' ') total=$(wc -l < "$root/widgets.txt" | tr -d ' ')"
got="$(cat "$root/result.txt" 2>/dev/null || true)"
[[ "$got" == "$want" ]] && echo "ok: $got" || { echo "mismatch: got '$got', want '$want'"; exit 1; }
