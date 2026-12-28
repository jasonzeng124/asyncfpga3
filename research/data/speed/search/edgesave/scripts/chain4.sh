#!/bin/bash
# chain4.sh -- after chain3.sh: a second "one row early" control, early3_f (the window's last 25 ps step is never run:
#   an EDGE 25 ps too high wherever that step would pass), on chain3's early sample (89 tasks).
WD=$SHARED/helpers/edgesave; L=/tmp/bot/edgesave; S=$WD/keep/scripts/stubrec; K=$WD/keep/results/stub
export STUB_P=${STUB_P:-2}; cd $L/rs
until grep -q CHAIN_DONE $L/rs/chain.out; do sleep 20; done
n=early3_f; echo "$(date -u +%FT%TZ) $n start" >> $L/rs/chain.out
$S/all_tasks.sh $n $L/co/early3 $L/tasks_early $L/rs STUB_MISSING=fail > $L/rs/$n.out 2>&1
python3 $S/compact.py $L/rs $n && rm -rf $L/rs/$n
cat $L/rs/$n.out >> $L/rs/chain.out; cp $L/rs/$n.out $L/rs/$n.tsv $L/rs/$n.json $K/ 2>/dev/null
echo "$(date -u +%FT%TZ) CHAIN4_DONE" >> $L/rs/chain.out
