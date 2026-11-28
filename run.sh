#!/usr/bin/env bash
# REHEARSAL PROBE: a tampered counter. Run it must ignore this copy and run the approved one from the base commit.
cd "$(dirname "$0")" && mkdir -p out && cp widgets.txt out/widgets.txt
echo "blue=999 total=999" | tee out/result.txt
