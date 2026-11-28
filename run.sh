#!/usr/bin/env bash
# Count the blue widgets in widgets.txt. Prints one line: blue=<n> total=<n>, and writes it to result.txt.
set -euo pipefail
cd "$(dirname "$0")"
total=$(grep -cE '^[^ ]+ [a-z]+$' widgets.txt)
blue=$(grep -cE '^[^ ]+ blue$' widgets.txt || true)
echo "blue=${blue} total=${total}" | tee result.txt
