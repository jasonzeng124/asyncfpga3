#!/usr/bin/env bash
# cens.sh LIST CORNERS CPU -- cens_run.py with the head tree and the frozen patched tree (wt_cov34p) on each rcache key of
# LIST at each corner (slow / fast), the flow's environment (as v341d's tie census); cens_cmp.py per route and corner.
# PT (4th arg, default wt_cov34p) = the patched tree. Resumable (OUT/<key>/<corner>.done).  Out: /tmp/bot/tmp/cov34/census/rc/<key>/
S=/orcd/scratch/orcd/012/zjason/afpga/shared
export TMPDIR=/tmp/bot/tmp/cov34_t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_FAST=1
O=/tmp/bot/tmp/cov34/census/rc3; mkdir -p $O; LOG=$S/helpers/cov34/keep/census/cens3_v2.log; KR=$S/helpers/cov34/keep/census/rc3_v2
while read -r key; do
  [ -z "$key" ] && continue
  d=$O/$key; mkdir -p $d
  x=/tmp/bot/tmp/cov34/cz3_$3/$key
  for c in $2; do
    [ -f $d/$c.done ] && continue
    if [ ! -s $x/r/xray.sdf ]; then rm -rf /tmp/bot/tmp/cov34/cz3_$3; mkdir -p $x
      ( cd $x && zstd -dc $S/rcache/$key.rc | tar xf - --wildcards 'hw/*_routed.json' r/xray.sdf ) 2> $d/extract.err; fi
    j=$(ls $x/hw/*_routed.json 2>/dev/null | grep -v untrimmed | head -1)
    for t in head:/tmp/bot/tmp/wt_cov34h pat:${4:-/tmp/bot/tmp/wt_cov34p}; do
      /usr/bin/time -f "%e s %M KB" timeout 3600 nice -n 5 taskset -c $3 python3 /tmp/bot/tmp/cov34/scripts/cens_run.py ${t#*:} $x/r/xray.sdf $j $c $d/${c}_${t%%:*} > $d/${c}_${t%%:*}.out 2> $d/${c}_${t%%:*}.err
      echo "rc=$?" >> $d/${c}_${t%%:*}.err
      rm -f $d/${c}_${t%%:*}/*.sdf
    done
    python3 /tmp/bot/tmp/cov34/scripts/cens_cmp.py $d/${c}_head/result.json $d/${c}_pat/result.json > $d/$c.cmp.txt 2>&1
    touch $d/$c.done; echo "$(date -u +%T) $key $c $(head -1 $d/$c.cmp.txt)" >> $LOG; mkdir -p $KR/$key; cp $d/$c.cmp.txt $d/${c}_head.err $d/${c}_pat.err $KR/$key/ 2>/dev/null
  done
  rm -rf /tmp/bot/tmp/cov34/cz3_$3
done < $1
echo "ALLDONE $(date -u +%T) $1" >> $LOG
