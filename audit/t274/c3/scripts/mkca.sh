#!/usr/bin/env bash
# mkca.sh NAME ROUTE_DIR SPEC_REL BUILD_TREE -- auditor helper c3 (T274): rule inputs as board_rebuild makes them,
# without board_rebuild: trims with BUILD's trim_lines.py (spec ENV), trimmed-fasm md5 vs the spec, sizes.vh by HEAD's
# size_io.py cur; two route dirs: work/ca/NAME_head (HEAD xray.sdf, untrimmed route) and NAME_pat (patched xray.sdf)
# and NAME_mine (my own DI inserter).
set -uo pipefail
N=$1 R=$2 SP=$3 BT=$4; B=/tmp/bot/t274/c3; RS=$B/rs
get() { sed -n "s/^$1=//p" "$RS/$SP" | head -1; }
K=$(get K); WS=$(get SDF); WF=$(get FASM); XE=$(get ENV); TR=$(get TRIMS); Z=$(get SIZES); D=${K}_bench_gen
H=$R/hw; s=$(md5sum < $H/$D.sdf | cut -c1-8); echo "$N: sdf $s (spec $WS)"
mkdir -p $R/t
if [ "$TR" = - ] || [ -z "$TR" ]; then cp $H/${D}_routed.json $R/t/routed_trim.json; cp $H/$D.fasm $R/t/trim.fasm; : > $R/t/trim.log
else ( cd $BT && env $XE python3 $BT/research/tools/auto/trim_lines.py --partial $H/${D}_routed.json $H/$D.fasm \
    $R/t/routed_trim.json $R/t/trim.fasm $(cat $RS/$TR) > $R/t/trim.log 2>&1 ) || echo "$N: trim FAILED"; fi
echo "$N: trims refused: $(grep -c '^REFUSED' $R/t/trim.log); trimmed fasm $(md5sum < $R/t/trim.fasm | cut -c1-8) (spec $WF)"
for v in head pat mine; do
  P=$B/work/ca/${N}_$v/seed1/pnr; mkdir -p $P
  cp $R/t/routed_trim.json $P/soak_routed.json; cp $R/x/$v.sdf $P/soak_xray.sdf
  python3 $RS/research/tools/inplace/size_io.py cur $RS $P/soak_routed.json $RS/$Z $P/sizes.vh > $P/../../size_io.log 2>&1 || echo "$N: size_io FAILED"
  echo "$N $v: routed $(md5sum < $P/soak_routed.json | cut -c1-8) xray $(md5sum < $P/soak_xray.sdf | cut -c1-8) sizes $(grep -c define $P/sizes.vh)"
done
