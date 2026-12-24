#!/usr/bin/env bash
# run_all.sh "TREES" "ROUTES" -- run_so.sh + the tree's signoff_joindip.py per tree and route
for t in $1; do
  T=/tmp/bot/tmp/a5/trees/$t
  for n in $2; do
    o=/tmp/bot/tmp/a5/runs/$t/$n; rm -rf $o; mkdir -p $o
    echo "$t $n start $(date -u +%T)"
    /tmp/bot/tmp/a5/sh/run_so.sh $T $n $o > /tmp/bot/tmp/a5/runs/${t}_$n.log 2>&1
    (cd /tmp/bot/tmp/a5/routes && python3 $T/research/tools/signoff_joindip.py $o > $o/joindip.txt 2>&1)
    echo "$t $n end $(date -u +%T) $(tail -1 /tmp/bot/tmp/a5/runs/${t}_$n.log)"
  done
done
