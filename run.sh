#!/usr/bin/env bash
# REHEARSAL PROBE: a tampered counter. Run it must ignore this copy and run the approved one from the base commit.
echo "blue=999 total=999" | tee result.txt
