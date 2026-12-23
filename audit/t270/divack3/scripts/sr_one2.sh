#!/bin/bash
# sr_one2.sh NAME: one cached in-place sizer round (srcache/NAME: routed.json, nextpnr.sdf, sizes.vh, ca/ reference outputs):
# xray.sdf regenerated as size_step.sh does, then corner_audit old and CA_SCALE_EXACT=1, then ce_return/ceret_gate old/unset/set.
B=/tmp/bot/t270/divack3; N=$1; C=$B/srcache/$N; L=$B/runs/sr/$N
mkdir $B/runs/sr/$N.claim 2>/dev/null || { echo "$N skipped (claimed)"; exit 0; }
mkdir -p $L/in/seed1/pnr; TC=$SHARED/research_tc/npnr_a18
ln -sf $C/routed.json $L/in/seed1/pnr/soak_routed.json; cp $C/sizes.vh $L/in/seed1/pnr/sizes.vh; ln -sfn $C/ca $L/ref
[ -s $L/in/seed1/pnr/soak_xray.sdf ] || PYTHONPATH=$TC/openxc7-src/prjxray timeout 1200 python3 $B/trees/old/cells/gls/fid/xray_delay.py --routed $C/routed.json \
  --sdf $C/nextpnr.sdf --out $L/in/seed1/pnr/soak_xray.sdf --arcs $L/arcs.tsv > $L/xray.log 2>&1
rm -f $L/arcs.tsv
for v in old newset; do $B/scripts/ca_round.sh $v $L $L/$v; done
$B/scripts/ceret_one.sh sr_$N $L/in/seed1/pnr/soak_xray.sdf $C/routed.json
echo "$N done $(date -u +%T)"
