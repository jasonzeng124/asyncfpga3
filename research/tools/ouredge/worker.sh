#!/bin/bash
# worker.sh QUEUE -- pop "SEED RUNG [TBATCH_NS]" lines from QUEUE (flock QUEUE.lock) and run the rung's measured-band GLS
# (gls.sh; GATE_TBATCH 60 us: collatz's longest batch is ~10 us, so a 6x slower batch is a HANG -- a passing run's verdict
# and cycles do not depend on it) into $O/sS/RUNG/gls; then vec_slope.py on its run.log. Start N workers for N slots.
set -uo pipefail
Q=$(readlink -f "$1"); R=$(cd "$(dirname "$0")/../../.." && pwd); O=${OE_RUNS:-/tmp/bot/runs/ouredge}
while :; do
  j=$(flock "$Q.lock" bash -c 'l=$(head -1 "$0"); [ -n "$l" ] && sed -i 1d "$0"; echo "$l"' "$Q")
  [ -n "$j" ] || break
  read -r s r tb <<< "$j"
  [ -s "$O/s$s/$r/gls/verdict.txt" ] && continue
  echo "$(date -u +%H:%M:%S) start s$s $r ${tb:-}" >> "$Q.log"
  GATE_TBATCH=${tb:-${GATE_TBATCH:-60000}} "$R/research/tools/ouredge/gls.sh" "$O/s$s/$r/hw" "$O/s$s/$r/gls" > "$O/s$s/$r/gls.out" 2>&1
  python3 "$R/research/tools/suite/vec_slope.py" "$O/s$s/$r/gls/meas/env/run.log" > "$O/s$s/$r/gls/slope.txt" 2>&1
  echo "$(date -u +%H:%M:%S) done  s$s $r: $(cat "$O/s$s/$r/gls/verdict.txt") | $(cut -d: -f2 "$O/s$s/$r/gls/slope.txt" | head -1)" >> "$Q.log"
done
