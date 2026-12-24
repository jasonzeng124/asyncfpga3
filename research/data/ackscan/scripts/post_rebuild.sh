#!/bin/bash
# post_rebuild.sh K S FARMDIR -- after rebuild.sh K S: wait for it, check the hw sdf = spec SDF, take the sizer's LAST
# round, regenerate xray.sdf (cmp arcs.tsv with the round's), then run_rule.sh ctl (unpatched wt) and cut (wtcut,
# CA_ACKCUT_FORCE=1) at 0.31 then 0.20, two at a time; compare ctl with the farm's lines_0_<band>.txt.
set -uo pipefail
K=$1; S=$2; F=$3
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/ackscan
SP=$WD/specs/${K}_s${S}_cajobs1.spec; drv=$WD/rebuild_${K}_s$S.driver.txt
until grep -q "board_rebuild rc" $drv; do sleep 30; done
want=$(grep '^SDF=' $SP | sed 's/^SDF=//'); got=$(md5sum < /tmp/bot/runs/ackscan/hw/bq_${K}_$S/${K}_bench_gen.sdf | cut -c1-8)
echo "rebuild done $(date -u +%T): sdf $got spec $want"
[ "$got" = "$want" ] || { echo "SDF MISMATCH: stop"; exit 1; }
RD=$(ls -d /tmp/bot/runs/ackscan/sizer/bq_${K}_$S/r[0-9]* | sort -V | tail -1); echo "last round $RD"
D=/tmp/bot/tmp/ackscan/${K}_s${S}_final; mkdir -p $D/ca/seed1/pnr; cd $D
tc=$SHARED/research_tc/npnr_a18
PYTHONPATH=$tc/openxc7-src/prjxray python3 $WD/wtcut/cells/gls/fid/xray_delay.py --routed $RD/routed.json --sdf $RD/nextpnr.sdf \
  --out $D/xray.sdf --arcs $D/arcs.tsv > $D/xray.log 2>&1; echo "xray rc=$?"
cmp $D/arcs.tsv $RD/arcs.tsv && echo ARCS-IDENTICAL
ln -sf $D/xray.sdf ca/seed1/pnr/soak_xray.sdf; ln -sf $RD/routed.json ca/seed1/pnr/soak_routed.json; cp $RD/sizes.vh ca/seed1/pnr/sizes.vh
echo "round nextpnr.sdf md5 $(md5sum < $RD/nextpnr.sdf | cut -c1-8)"
for band in 0.31 0.20; do
  $WD/scripts/run_rule.sh $D/ca $WD/wt $band ctl $SP CA_X=0 & p1=$!
  $WD/scripts/run_rule.sh $D/ca $WD/wtcut $band cut $SP CA_ACKCUT_FORCE=1 & p2=$!
  wait $p1 $p2
  cmp $D/ca/rule_${band}_ctl/lines.tsv $RD/ca/rule_${band}/lines.tsv && echo "$band CTL=REBUILD-ROUND"
  cmp $D/ca/rule_${band}_ctl/lines.tsv $F/lines_0_${band}.txt && echo "$band CTL=FARM"
  echo "== $band ctl vs cut"; diff $D/ca/rule_${band}_ctl/lines.tsv $D/ca/rule_${band}_cut/lines.tsv | cut -c1-300
done
cat $D/ca/done.txt; echo "post done $(date -u +%T)"
