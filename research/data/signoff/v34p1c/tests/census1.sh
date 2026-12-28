#!/bin/bash
# census1.sh LIST OUTROOT TREE -- rejudge_static.sh (TREE's rule, --no-size) on every route of LIST (routes_hit.txt
# format), 4 at a time, each on its own CPU pair of 20-27; resumable (a route with result.txt is skipped)
L=$1; O=$2; TREE=$3
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/c COLUMNS=1000 JOBS=2 CA_JOBS=2 PYTHONDONTWRITEBYTECODE=1
one() {
  slot=$1; n=$2; k=$3; s=$4; f=$5; spec=$6
  d=$O/${n}_${k}_s${s}_$f
  [ -s $d/result.txt ] && return 0
  cpus=$((20 + 2*slot)),$((21 + 2*slot))
  RUNS=/tmp/bot/tmp/c/runs$slot BQ_LANE=c$slot timeout 3000 taskset -c $cpus $TREE/research/tools/static/rejudge_static.sh $TREE/$spec $d > $d.out 2>&1
  rm -rf /tmp/bot/tmp/c/runs$slot/bq /tmp/bot/tmp/c/runs$slot/hw /tmp/bot/tmp/c/runs$slot/r /tmp/bot/tmp/c/runs$slot/ca /tmp/bot/tmp/c/runs$slot/auto
  echo "$(date -u +%T) $n $k s$s $f $(cut -c1-80 $d/result.txt 2>/dev/null)"
}
export -f one; export O TREE
mkdir -p $O
# 4 slots: route i goes to slot i % 4, each slot sequential
for slot in 0 1 2 3; do
  ( awk -F'\t' -v s=$slot 'NR % 4 == s' $L | while IFS=$'\t' read n p k s f spec key; do one $slot $n $k $s $f $spec; done ) &
done
wait
echo ALLDONE $(date -u +%T)
