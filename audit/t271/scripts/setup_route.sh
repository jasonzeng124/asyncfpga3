#!/bin/bash
# setup_route.sh TAG KERNEL SPEC_REL [NAME] -- after rebuild.sh TAG: a signoff_audit / corner_audit route dir
# /tmp/bot/t271/routes/TAG/seed1/pnr (soak_routed.json, sizes.vh from size_io.py cur, soak_xray.sdf by HEAD's
# xray_delay.py, soak_xray4.sdf by the FAST_MAX-patched one in /tmp/bot/t271/rsx), and the identity check
# (patched SDF with comments stripped == HEAD SDF; arcs4.tsv == arcs.tsv). Touches routes/TAG/READY at the end.
set -uo pipefail
T=$1; K=$2; SP=$3; O=/tmp/bot/t271; R=$O/rs; RX=$O/rsx; TC=$SHARED/research_tc/npnr_a18
grep -q "^board_rebuild: .* OK -- sdf" $O/logs/rebuild_$1.log || { echo "rebuild_$1.log has no OK line: not the route"; exit 1; }
J=$(ls $O/bq_$T/hw/bq_${K}_*/${K}_bench_gen_routed.json | head -1); S=${J%_routed.json}.sdf  # the TRIMMED json board_rebuild writes (not the lane build output)
[ -f "$J" ] && [ -f "$S" ] || { echo "no routed json / sdf under $O/bq_$T"; exit 1; }
N=${4:-$T}; D=$O/routes/$N/seed1/pnr; mkdir -p $D; export TMPDIR=$O/tmp_$T
echo "routed $J md5 $(md5sum < $J | cut -c1-8); sdf $S md5 $(md5sum < $S | cut -c1-8) (spec SDF=$(sed -n 's/^SDF=//p' $R/$SP))"
cp "$J" $D/soak_routed.json; cp "$S" $D/soak.sdf
start=$R/$(sed -n 's/^SIZES=//p' $R/$SP)
python3 $R/research/tools/inplace/size_io.py cur $R $D/soak_routed.json $start $D/sizes.vh > $O/routes/$N/size_io.log 2>&1 || echo "size_io FAILED"
PYTHONPATH=$TC/openxc7-src/prjxray python3 $R/cells/gls/fid/xray_delay.py --routed $D/soak_routed.json --sdf $D/soak.sdf \
  --out $D/soak_xray.sdf --arcs $O/routes/$N/arcs.tsv > $O/routes/$N/xray.log 2>&1 || echo "xray FAILED"
PYTHONPATH=$TC/openxc7-src/prjxray python3 $RX/cells/gls/fid/xray_delay.py --routed $D/soak_routed.json --sdf $D/soak.sdf \
  --out $D/soak_xray4.sdf --arcs $O/routes/$N/arcs4.tsv > $O/routes/$N/xray4.log 2>&1 || echo "xray4 FAILED"
sed -e 's| /\* FAST_MAX -*[0-9]* \*/||' -e 's|; FAST_MAX in a comment)")|)")|' $D/soak_xray4.sdf > $TMPDIR/strip.sdf
if cmp -s $TMPDIR/strip.sdf $D/soak_xray.sdf && cmp -s $O/routes/$N/arcs4.tsv $O/routes/$N/arcs.tsv; then r=IDENTICAL; else r=DIFFERS; fi
echo "$T $(grep -c 'FAST_MAX [0-9-]* \*/' $D/soak_xray4.sdf) FAST_MAX comments; stripped vs HEAD sdf + arcs.tsv: $r"
rm -f $TMPDIR/strip.sdf; touch $O/routes/$N/READY
