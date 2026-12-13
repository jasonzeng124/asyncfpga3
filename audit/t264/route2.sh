#!/usr/bin/env bash
# T264: one task of a research request body (unmodified), run locally in its OWN clean worktree of research HEAD
# (the body rm -rf's research/data/eventgraph/graphs/su_* at start, so two tasks must not share a checkout):
# route2.sh TASK NAME REQUEST(e.g. x4all_a) [COMMIT] -> /tmp/bot/tc/NAME (OUT), RUNS=/tmp/bot/runs_NAME
TASK=$1; NAME=$2; RQ=$3; C=${4:-f44e968341}; WT=/tmp/bot/wt_$NAME
git -C /tmp/bot/repo worktree add -f --detach $WT $C -q 2>/dev/null || true
[ -e $WT/dynamatic ] || ln -s /home/afpga/dynamatic $WT/dynamatic
export TASK OUT=/tmp/bot/tc/$NAME RUNS=/tmp/bot/runs_$NAME; mkdir -p $OUT $RUNS
cd $WT && echo "head $(git rev-parse --short HEAD) clean=$(git status --porcelain | grep -v dynamatic | wc -l)" > $OUT/wt.txt
bash research/cluster/requests/$RQ.sh > $OUT/req.log 2>&1
echo "ROUTEDONE $NAME $RQ t$TASK $(grep -o 'status=[A-Z-]*.*' $OUT/result.txt | head -1 | cut -c1-400)" >> /tmp/bot/tc/done.txt
