#!/usr/bin/env bash
# mkroute.sh NAME SPEC_REL -- auditor helper B2 (T273): a route dir /tmp/bot/t273/b2/routes/NAME/seed1/pnr from the spec
# WITHOUT board_rebuild (which would git-worktree/checkout the BUILD commit and may refuse/replace shared rcache entries):
#   1. rcache.py get (read-only) of the spec's entry into routes/NAME/{hw,r,sizer}
#   2. own md5 checks: hw/K_bench_gen.sdf first 8 == spec SDF
#   3. the trims, as board_rebuild's checks() applies them, with BUILD's trim_lines.py (git archive of the spec's BUILD
#      into trees/build), env = spec ENV; trimmed fasm md5 first 8 == spec FASM
#   4. xray SDF made fresh by HEAD's xray_delay.py from the UNTRIMMED route (as board_rebuild / lane2.sh make it)
#   5. sizes.vh by size_io.py cur (HEAD)
set -uo pipefail
N=$1; SP=$2; B=/tmp/bot/t273/b2; RS=$B/rs; BT=${BT:-$B/trees/build}; O=$B/routes/$N
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=$B/tmp; mkdir -p $TMPDIR
get() { sed -n "s/^$1=//p" "$RS/$SP" | head -1; }
K=$(get K); WS=$(get SDF); WF=$(get FASM); XE=$(get ENV); TR=$(get TRIMS); Z=$(get SIZES); D=${K}_bench_gen
rm -rf $O; mkdir -p $O/pnr_build
KEY=$(cd $RS && python3 -I research/tools/rcache/rcache.py key-ours "$RS/$SP") || { echo "$N: no key"; exit 1; }
python3 -I $RS/research/tools/rcache/rcache.py get "$KEY" "hw/=$O/hw/" "r/=$O/r/" "sizer/=$O/sizer/" > $O/rcache.txt 2>&1 || { echo "$N: rcache get failed"; cat $O/rcache.txt; exit 1; }
H=$O/hw; s=$(md5sum < $H/$D.sdf | cut -c1-8)
echo "$N: rcache $KEY: $(head -1 $O/rcache.txt | cut -c1-120)"
echo "$N: sdf $s (spec $WS) $([ "$s" = "$WS" ] && echo SDF-OK || echo SDF-MISMATCH)"
cp $H/${D}_routed.json $H/${D}_routed.untrimmed.json; cp $H/$D.fasm $H/$D.untrimmed.fasm
( cd $BT && env $XE python3 $BT/research/tools/auto/trim_lines.py --partial $H/${D}_routed.untrimmed.json $H/$D.untrimmed.fasm \
    $H/${D}_routed.json $H/$D.fasm $(cat $RS/$TR) > $H/trim.log 2>&1 ) || echo "$N: trim FAILED"
echo "$N: trims refused: $(grep -c '^REFUSED' $H/trim.log)"
f=$(md5sum < $H/$D.fasm | cut -c1-8); echo "$N: trimmed fasm $f (spec $WF) $([ "$f" = "$WF" ] && echo FASM-OK || echo FASM-MISMATCH)"
P=$O/seed1/pnr; mkdir -p $P
cp $H/${D}_routed.json $P/soak_routed.json
PYTHONPATH=$TC/openxc7-src/prjxray python3 $RS/cells/gls/fid/xray_delay.py --routed $H/${D}_routed.untrimmed.json --sdf $H/$D.sdf \
  --out $P/soak_xray.sdf --arcs $O/arcs.tsv > $O/xray.log 2>&1 || echo "$N: xray FAILED"
echo "$N: xray fresh $(md5sum < $P/soak_xray.sdf | cut -c1-8), cache r/xray.sdf $(md5sum < $O/r/xray.sdf 2>/dev/null | cut -c1-8), FAST_MAX comments $(grep -c 'FAST_MAX' $P/soak_xray.sdf)"
python3 $RS/research/tools/inplace/size_io.py cur $RS $P/soak_routed.json $RS/$Z $P/sizes.vh > $O/size_io.log 2>&1 || echo "$N: size_io FAILED"
echo "$N: routed(trimmed) $(md5sum < $P/soak_routed.json | cut -c1-8) untrimmed $(md5sum < $H/${D}_routed.untrimmed.json | cut -c1-8) sizes.vh $(grep -c define $P/sizes.vh) lines"
