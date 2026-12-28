#!/usr/bin/env bash
# isqd.sh CPU CORNERS -- class D route (iterative_sqrt u8 s1, rcache o_iterative_sqrt_s1001_1a200f69_f278e57c_9bddef0a: npnr m13)
# base runs (cens_run.py, guards 0) with the LANDED tree L0 (wt_cov34L0, rule 349d36eebe26) and landed + cov34 v2 L1 (wt_cov34,
# 95857d0dd750), one at a time (x8: ~5 GB each), cens_cmp L0 vs L1.  Log keep/census/isqd.log, cmp files keep/census/isqd/.
S=/orcd/scratch/orcd/012/zjason/afpga/shared
export TMPDIR=/tmp/bot/tmp/cov34_t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_FAST=1
key=o_iterative_sqrt_s1001_1a200f69_f278e57c_9bddef0a_076c0b0e; x=/tmp/bot/tmp/cov34/isqd/$key; d=/tmp/bot/tmp/cov34/isqd/out
LOG=$S/helpers/cov34/keep/census/isqd.log; KR=$S/helpers/cov34/keep/census/isqd; mkdir -p $x $d $KR
[ -s $x/r/xray.sdf ] || ( cd $x && zstd -dc $S/rcache/$key.rc | tar xf - --wildcards 'hw/*_routed.json' r/xray.sdf )
j=$(ls $x/hw/*_routed.json | grep -v untrimmed | head -1)
for c in $2; do
  for t in L1:/tmp/bot/tmp/wt_cov34 L0:/tmp/bot/tmp/wt_cov34L0; do
    /usr/bin/time -f "%e s %M KB" timeout 3600 nice -n 5 taskset -c $1 python3 /tmp/bot/tmp/cov34/scripts/cens_run.py ${t#*:} $x/r/xray.sdf $j $c $d/${c}_${t%%:*} > $d/${c}_${t%%:*}.out 2> $d/${c}_${t%%:*}.err
    echo "rc=$?" >> $d/${c}_${t%%:*}.err; rm -f $d/${c}_${t%%:*}/*.sdf
    echo "$(date -u +%T) $c ${t%%:*} $(tail -2 $d/${c}_${t%%:*}.err | tr '\n' ' ')" >> $LOG
  done
  python3 /tmp/bot/tmp/cov34/scripts/cens_cmp.py $d/${c}_L0/result.json $d/${c}_L1/result.json > $d/$c.cmp.txt 2>&1
  echo "$(date -u +%T) $key $c L0->L1 $(head -1 $d/$c.cmp.txt)" >> $LOG; cp $d/$c.cmp.txt $d/${c}_L0.err $d/${c}_L1.err $KR/
done
echo "ALLDONE $(date -u +%T)" >> $LOG
