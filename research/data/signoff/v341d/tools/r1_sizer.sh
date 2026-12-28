#!/bin/bash
# r1_sizer.sh NAME TREE... -- the if_loop_3 s3 arm's round-1 sizer step at SLOW (signoff_size.py, size_step.sh's env +
# v34_build.sh's CA_* exports; CA_JOBS=1) on the arm's round-1 route (r1seed: routed.json f2a50ced, xray.sdf regenerated:
# 14060295 bytes as the stamp, arcs.tsv c7141c40 as the flow's) with each TREE; output r1seed/out_<name>.
cd /tmp/bot/tmp/v341d
S=/tmp/bot/tmp/v341d/r1seed
mkdir -p $S/seed1/pnr; ln -sf $S/src/xray.sdf $S/seed1/pnr/soak_xray.sdf; ln -sf $S/src/routed.json $S/seed1/pnr/soak_routed.json
cp $S/src/sizes.vh $S/seed1/pnr/sizes.vh
while [ $# -ge 2 ]; do
  n=$1; tr=$2; shift 2
  [ -f $S/out_$n/sizes.vh ] && continue
  rm -rf $S/out_$n
  ( export TMPDIR=/tmp/bot/tmp/v341d/t COLUMNS=1000 PYTHONDONTWRITEBYTECODE=1 CA_JOBS=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10
    BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 \
    BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 /usr/bin/time -f "%e s %M KB" nice -n 3 taskset -c 30,31 \
    python3 $tr/research/tools/signoff_size.py $S/seed1 --corner slow --prefix bridge_i.udut. --out $S/out_$n ) > $S/ca_$n.txt 2>&1
  echo "$(date -u +%T) $n rc=$? $(tail -1 $S/ca_$n.txt) sizes $(md5sum < $S/out_$n/sizes.vh 2>/dev/null | cut -c1-8) (arm $(md5sum < $S/src/arm_rule_slow_sizes.vh | cut -c1-8))"
done
echo ALLDONE $(date -u +%T)
