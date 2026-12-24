#!/usr/bin/env bash
# ackdec.sh -- check 3's ack_cut decisions: research's sign-off at c2d4f478bc3 on the divui lane's round 1 (its xray SDF
# regenerated with xray_delay.py, as size_step.sh does), with CA_DEBUG_FOREIGN so install_ackcut logs every ack_cut()
# decision ("ACKCUT-<walk> at <launch>: <why>").  The run's verdict / negative_sized are compared with the lane's, so the
# decisions are the lane's.  Out: runs/v341b/x3/{ackcut_<corner>.log, rule_<corner>/, ackdec.txt}; the SDF is deleted after.
set -u
N=$HOME/dev2/proj/afpga-npnr; V=$N/runs/v341b; R=$V/res; X=$V/x3
RD=$V/divui/lane/sizer/bq_test_divui_1/r1
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1; TC=$N/tc/m9
rm -rf $X/seed1 $X/rule_* $X/ackcut_*.log; mkdir -p $X/seed1/pnr
ln -s $RD/routed.json $X/seed1/pnr/soak_routed.json; cp $RD/ca/seed1/pnr/sizes.vh $X/seed1/pnr/sizes.vh
PYTHONPATH=$TC/openxc7-src/prjxray nice -n 10 taskset -c 4,5 python3 $R/cells/gls/fid/xray_delay.py --routed $RD/routed.json \
  --sdf $RD/nextpnr.sdf --out $X/seed1/pnr/soak_xray.sdf --arcs $X/arcs.tsv > $X/xray.log 2>&1 || { echo "xray FAILED"; exit 1; }
echo "arcs.tsv vs the lane's: $(cmp -s $X/arcs.tsv $RD/arcs.tsv && echo SAME || echo DIFFER)" > $X/ackdec.txt
for c in slow fast; do
  ( env CA_DEBUG_FOREIGN=$X/ackcut_$c.log CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= \
      BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
      nice -n 10 taskset -c 4,5 python3 $R/research/tools/signoff_size.py $X/seed1 --corner $c --prefix bridge_i.udut. \
      --out $X/rule_$c > $X/ca_$c.txt 2>&1; echo "$c rc=$?" >> $X/ackdec.txt ) &
done; wait
for c in slow fast; do
  for f in verdict.tsv negative_sized.tsv; do
    echo "$c $f vs the lane's: $(cmp -s $X/rule_$c/$f $RD/ca/rule_$c/$f && echo SAME || echo DIFFER)" >> $X/ackdec.txt; done
  echo "$c ACKCUT lines $(grep -c ^ACKCUT $X/ackcut_$c.log 2>/dev/null); distinct (launch, decision):" >> $X/ackdec.txt
  sed -E 's/^ACKCUT-[a-z]+ //' $X/ackcut_$c.log 2>/dev/null | sort | uniq -c | sort -rn | head -20 >> $X/ackdec.txt
done
rm -f $X/seed1/pnr/soak_xray.sdf $X/arcs.tsv; find $X -name '*.sdf' -delete
cat $X/ackdec.txt
