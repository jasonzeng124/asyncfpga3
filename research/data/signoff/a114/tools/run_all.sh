#!/usr/bin/env bash
# run_all.sh "TREES" "ROUTES" -- signoff_audit (+ the tree's signoff_joindip, if it has one) per tree and route
for t in $1; do
  T=/tmp/bot/tmp/a114_trees/$t
  for n in $2; do
    o=/tmp/bot/tmp/a114_runs/$t/$n; mkdir -p $o
    echo "$t $n start $(date -u +%T)"
    /tmp/bot/tmp/a114_tmp/run_so.sh $T $n $o > /tmp/bot/tmp/a114_runs/${t}_$n.log 2>&1
    [ -f $T/research/tools/signoff_joindip.py ] && (cd /tmp/bot/tmp/a114_routes && python3 $T/research/tools/signoff_joindip.py $o > $o/joindip.txt 2>&1)
    echo "$t $n end $(date -u +%T) $(grep -c 'below 0' $o/summary.txt 2>/dev/null) $(tail -1 /tmp/bot/tmp/a114_runs/${t}_$n.log)"
  done
done
