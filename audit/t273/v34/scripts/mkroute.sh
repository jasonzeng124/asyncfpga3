#!/usr/bin/env bash
# mkroute.sh NAME SPEC_REL -- (v34 audit helper) a shipped route from the shared rcache, read-only, WITHOUT board_rebuild:
#  rcache.py get of the spec's entry -> routes/NAME/{hw,r,sizer}; own checks: sdf md5 == spec SDF; trims applied with the
#  spec BUILD's own trim_lines.py (git archive of BUILD's cells/verify + research/tools); trimmed fasm md5 == spec FASM;
#  layout for rejudge_rule.sh: hw/K_bench_gen_routed.json (TRIMMED), hw/K_bench_gen_routed.untrimmed.json, hw/K.sdf,
#  r/xray.sdf (fresh, post tree's xray_delay.py from the UNTRIMMED route); seed1/pnr/{soak_routed.json (trimmed),
#  soak_xray.sdf, sizes.vh (size_io cur on the untrimmed route + trims = rejudge_rule's effective sizes)}
set -uo pipefail
N=$1; SP=$2; V=/tmp/bot/t273/v34; RS=$V/post; O=$V/routes/$N
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=$V/tmp
get() { sed -n "s/^$1=//p" "$RS/$SP" | head -1; }
K=$(get K); WS=$(get SDF); WF=$(get FASM); XE=$(get ENV); TR=$(get TRIMS); Z=$(get SIZES); BU=$(get BUILD); D=${K}_bench_gen
BT=$V/trees/build_${BU:0:10}
if [ ! -d $BT ]; then mkdir -p $BT; git -C /tmp/bot/repo archive $BU -- cells/verify research/tools | tar -x -C $BT; fi
rm -rf $O; mkdir -p $O
KEY=$(cd $RS && python3 -I research/tools/rcache/rcache.py key-ours "$RS/$SP") || { echo "$N: no key"; exit 1; }
python3 -I $RS/research/tools/rcache/rcache.py get "$KEY" "hw/=$O/hw/" "r/=$O/r/" "sizer/=$O/sizer/" > $O/rcache.txt 2>&1 || { echo "$N: rcache get failed"; cat $O/rcache.txt; exit 1; }
H=$O/hw; s=$(md5sum < $H/$D.sdf | cut -c1-8)
echo "$N: rcache $KEY: $(head -1 $O/rcache.txt | cut -c1-100)"
echo "$N: sdf $s (spec $WS) $([ "$s" = "$WS" ] && echo SDF-OK || echo SDF-MISMATCH)"
cp $H/${D}_routed.json $H/${D}_routed.untrimmed.json; cp $H/$D.fasm $H/$D.untrimmed.fasm
if [ -n "$TR" ] && [ "$TR" != - ]; then
  ( cd $BT && env $XE python3 $BT/research/tools/auto/trim_lines.py --partial $H/${D}_routed.untrimmed.json $H/$D.untrimmed.fasm \
    $H/${D}_routed.json $H/$D.fasm $(cat $RS/$TR) > $H/trim.log 2>&1 ) || echo "$N: trim FAILED"
  echo "$N: trims $(wc -w < $RS/$TR) refused $(grep -c '^REFUSED' $H/trim.log)"
else echo "$N: no trims"; fi
f=$(md5sum < $H/$D.fasm | cut -c1-8); echo "$N: trimmed fasm $f (spec $WF) $([ "$f" = "$WF" ] && echo FASM-OK || echo "FASM-MISMATCH(spec placeholder? $WF)")"
mkdir -p $O/rx; PYTHONPATH=$TC/openxc7-src/prjxray python3 $RS/cells/gls/fid/xray_delay.py --routed $H/${D}_routed.untrimmed.json --sdf $H/$D.sdf \
  --out $O/rx/xray.sdf --arcs $O/arcs.tsv > $O/xray.log 2>&1 || echo "$N: xray FAILED"
echo "$N: xray fresh $(md5sum < $O/rx/xray.sdf | cut -c1-8), cache r/xray.sdf $(md5sum < $O/r/xray.sdf 2>/dev/null | cut -c1-8), FAST_MAX $(grep -c 'FAST_MAX' $O/rx/xray.sdf)"
cp $O/rx/xray.sdf $O/r/xray.sdf
P=$O/seed1/pnr; mkdir -p $P; cp $H/${D}_routed.json $P/soak_routed.json; cp $O/rx/xray.sdf $P/soak_xray.sdf
echo "$N: routed(trimmed) $(md5sum < $P/soak_routed.json | cut -c1-8) untrimmed $(md5sum < $H/${D}_routed.untrimmed.json | cut -c1-8)"
