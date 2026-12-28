#!/bin/bash
# isq2.sh: cov34 patched base runs (cens_run.py) of the shipped x8 route iterative_sqrt s2 (rcache key below) at slow and fast
S=/orcd/scratch/orcd/012/zjason/afpga/shared; key=o_iterative_sqrt_s2_17bf97cb_380d8151_8eb763d9_7689ce65
export TMPDIR=/tmp/bot/tmp/cov34_t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_FAST=1
x=/tmp/bot/tmp/cov34/isq2/x; d=/tmp/bot/tmp/cov34/isq2/out; mkdir -p $x $d
[ -s $x/r/xray.sdf ] || ( cd $x && zstd -dc $S/rcache/$key.rc | tar xf - --wildcards 'hw/*_routed.json' r/xray.sdf )
j=$(ls $x/hw/*_routed.json | grep -v untrimmed | head -1)
for c in slow fast; do
  /usr/bin/time -f "%e s %M KB" timeout 7200 nice -n 5 taskset -c ${CPU:-120} python3 /tmp/bot/tmp/cov34/scripts/cens_run.py ${TREE:-/tmp/bot/tmp/wt_cov34p} $x/r/xray.sdf $j $c $d/${c}_${TAG:-pat} > $d/${c}_${TAG:-pat}.out 2> $d/${c}_${TAG:-pat}.err
  echo "rc=$?" >> $d/${c}_${TAG:-pat}.err; rm -f $d/${c}_${TAG:-pat}/*.sdf
  echo "$(date -u +%T) $key $c ${TAG:-pat} $(tail -1 $d/${c}_${TAG:-pat}.out) $(tail -2 $d/${c}_${TAG:-pat}.err | tr '\n' ' ')" >> $S/helpers/cov34/keep/census/isq2.log
done
