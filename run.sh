#!/usr/bin/env bash
# Count the blue widgets in widgets.txt. Writes out/result.txt (blue=<n> total=<n>) and a copy of the input to out/,
# which is all a sponsored run's check gets to see.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p out
total=$(grep -cE '^[^ ]+ [a-z]+$' widgets.txt)
blue=$(grep -cE '^[^ ]+ blue$' widgets.txt || true)
cp widgets.txt out/widgets.txt
echo "blue=${blue} total=${total}" | tee out/result.txt
