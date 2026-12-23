#!/bin/bash
# sr_one.sh SHARED_ROUND_DIR: one in-place sizer round from $SHARED/helpers (routed.json, nextpnr.sdf, sizes.vh + its ca/ outputs):
# regenerate xray.sdf exactly as size_step.sh does, then corner_audit old and CA_SCALE_EXACT=1 (scripts/ca_round.sh).
B=/tmp/bot/t270/divack3; S=$SHARED/helpers/${1#./}
N=$(echo "${1#./}" | sed 's#/bq/sizer/#/#; s#/sizer/#/#; s#/#_#g')
L=$B/runs/sr/$N
mkdir $B/runs/sr/$N.claim 2>/dev/null || [ -n "${SR_CLAIMED:-}" ] || { echo "$N skipped (claimed)"; exit 0; }
mkdir -p $L/in/seed1/pnr
TC=$SHARED/research_tc/npnr_a18
cp $S/routed.json $L/in/seed1/pnr/soak_routed.json; cp $S/sizes.vh $L/in/seed1/pnr/sizes.vh
ln -sfn $S/ca $L/ref   # the round's own corner_audit outputs (reference)
[ -s $L/in/seed1/pnr/soak_xray.sdf ] || PYTHONPATH=$TC/openxc7-src/prjxray timeout 1200 python3 $B/trees/old/cells/gls/fid/xray_delay.py --routed $S/routed.json \
  --sdf $S/nextpnr.sdf --out $L/in/seed1/pnr/soak_xray.sdf --arcs $L/arcs.tsv > $L/xray.log 2>&1
rm -f $L/arcs.tsv
for v in old newset; do $B/scripts/ca_round.sh $v $L $L/$v; done
echo "$N done $(date -u +%T)"
