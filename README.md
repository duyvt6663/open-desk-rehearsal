# open-desk-rehearsal

Synthetic toy data for rehearsing Research Crafter's open desk ("Run it"). Nothing here is real research.

- `widgets.txt`: one widget per line, `<name> <colour>`.
- `run.sh`: counts the blue widgets; writes `out/result.txt` (`blue=<n> total=<n>`) and copies the input to `out/`.
- `.lush/verifier/check.sh`: the project's check; it sees only `out/` (`$LUSH_JUDGED`), recounts and compares.
