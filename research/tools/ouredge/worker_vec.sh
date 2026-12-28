#!/bin/bash
# worker_vec.sh QUEUE -- as worker.sh, for "SEED RUNG TAG VECFILE [TBATCH_NS]" lines: the same measured-band GLS of the
# rung on another vector file (repo-relative; OE_VEC in gls.sh; expected values from the C through kernel_oracle.sh),
# into $O/sS/RUNG/gls_TAG. A TAG mN or ending _mN also sets the fid flop's aperture-noise seed (GATE_PLUSARGS=+META_SEED=N,
# as worker_meta.sh). Used for col_wide.hex (item 64's 16 wide calls, n to 0x22e7c53c): item 64 found one of them
# alone set Dynamatic's seed-1 edge.
set -uo pipefail
Q=$(readlink -f "$1"); R=$(cd "$(dirname "$0")/../../.." && pwd); O=${OE_RUNS:-/tmp/bot/runs/ouredge}
while :; do
  j=$(flock "$Q.lock" bash -c 'l=$(head -1 "$0"); [ -n "$l" ] && sed -i 1d "$0"; echo "$l"' "$Q")
  [ -n "$j" ] || break
  read -r s r tag vec tb <<< "$j"
  m=""; [[ $tag =~ (^|_)m([0-9]+)$ ]] && m=${BASH_REMATCH[2]}
  W=$O/s$s/$r/gls_$tag
  [ -s "$W/verdict.txt" ] && continue
  echo "$(date -u +%H:%M:%S) start s$s $r $tag $vec ${tb:-}" >> "$Q.log"
  GATE_PLUSARGS=${m:++META_SEED=$m} OE_VEC=$vec GATE_TBATCH=${tb:-${GATE_TBATCH:-60000}} \
    "$R/research/tools/ouredge/gls.sh" "$O/s$s/$r/hw" "$W" > "$W.out" 2>&1
  python3 "$R/research/tools/suite/vec_slope.py" "$W/meas/env/run.log" > "$W/slope.txt" 2>&1
  echo "$(date -u +%H:%M:%S) done  s$s $r $tag: $(cat "$W/verdict.txt") | $(cut -d: -f2 "$W/slope.txt" | head -1)" >> "$Q.log"
done
