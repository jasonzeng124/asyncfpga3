#!/bin/bash
# rcpack.sh SPEC BQDIR -- put a route that board_rebuild.sh built (BQDIR = its BQ_RUNS) into $RCACHE_DIR under the spec's
# key, with the members board_rebuild.sh's fill step packs (lines 238-251 at 5d295773a7), so the v2 arm reads the SAME
# route (md5-checked on get; board_rebuild then checks the spec's SDF and trimmed fasm as for any hit).  Run from a tree.
set -uo pipefail
SPEC=$1 BQ=$2 R=$(pwd) RC=$(pwd)/research/tools/rcache/rcache.py
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K) S=$(get SEED) IP=$(get INPLACE)
N=bq_${K}_$S D=${K}_bench_gen H=$BQ/hw/$N RD=$BQ/r/$N SDZ=$BQ/sizer/$N
RCN=$(python3 "$RC" key-ours "$SPEC" | tail -1) || exit 3
PA=("hw/$D.sdf=$H/$D.sdf" "hw/$D.fasm=$H/$D.untrimmed.fasm" "hw/${D}_routed.json=$H/${D}_routed.untrimmed.json" "r/=$RD/")
for f in "$D.untrimmed.bit:$D.bit" "${K}_kernel_bench.v" build.log ffmux.txt; do
  [ -f "$H/${f%%:*}" ] && PA+=("hw/${f##*:}=$H/${f%%:*}")
done
if [ "$IP" = 1 ]; then
  for f in "$SDZ"/*; do [ -f "$f" ] && PA+=("sizer/$(basename "$f")=$f"); done
  ZL=$(ls -d "$SDZ"/r[0-9]* 2>/dev/null | sort -V | tail -1)
  for f in sizes.vh status.txt sizer.log chains.tsv race.txt race_pad.txt racek.txt xray.log "$ZL"/ca_*.txt; do
    f=$(basename "$f"); [ -n "$ZL" ] && [ -f "$ZL/$f" ] && PA+=("sizer/$(basename "$ZL")/$f=$ZL/$f")
  done
fi
python3 "$RC" put "$RCN" --kind ours --meta "spec=${SPEC#$R/}" --meta "sdf=$(md5sum < $H/$D.sdf | cut -c1-8)" --meta "fasm=00000000" --meta "note=ixrow v2: packed from a built_at rebuild" "${PA[@]}"
