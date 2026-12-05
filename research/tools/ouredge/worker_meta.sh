#!/bin/bash
# worker_meta.sh QUEUE -- as worker.sh, for "SEED RUNG META [TBATCH_NS]" lines: the same measured-band GLS of the rung
# with the fid flop model's aperture-noise seed set (GATE_PLUSARGS=+META_SEED=META; cells/gls/prims.v), into
# $O/sS/RUNG/gls_mMETA -- item 64 called Dynamatic's edge only where META seeds 0, 1 and 2 all passed.
set -uo pipefail
Q=$(readlink -f "$1"); R=$(cd "$(dirname "$0")/../../.." && pwd); O=${OE_RUNS:-/tmp/bot/runs/ouredge}
while :; do
  j=$(flock "$Q.lock" bash -c 'l=$(head -1 "$0"); [ -n "$l" ] && sed -i 1d "$0"; echo "$l"' "$Q")
  [ -n "$j" ] || break
  read -r s r m tb <<< "$j"
  W=$O/s$s/$r/gls_m$m
  [ -s "$W/verdict.txt" ] && continue
  echo "$(date -u +%H:%M:%S) start s$s $r META $m ${tb:-}" >> "$Q.log"
  GATE_PLUSARGS="+META_SEED=$m" GATE_TBATCH=${tb:-${GATE_TBATCH:-60000}} "$R/research/tools/ouredge/gls.sh" "$O/s$s/$r/hw" "$W" > "$W.out" 2>&1
  python3 "$R/research/tools/suite/vec_slope.py" "$W/meas/env/run.log" > "$W/slope.txt" 2>&1
  echo "$(date -u +%H:%M:%S) done  s$s $r META $m: $(cat "$W/verdict.txt") | $(cut -d: -f2 "$W/slope.txt" | head -1)" >> "$Q.log"
done
