#!/usr/bin/env bash
# T263: one tripcut_a task run locally (research's request body, unmodified) in a clean worktree of research HEAD:
# route1.sh TASK NAME -> /tmp/bot/tc/NAME (OUT), RUNS=/tmp/bot/runs_rc
export TASK=$1 OUT=/tmp/bot/tc/$2 RUNS=/tmp/bot/runs_rc; mkdir -p $OUT $RUNS
cd /tmp/bot/rc && bash research/cluster/requests/tripcut_a.sh > $OUT/req.log 2>&1
echo "ROUTEDONE $2 $(grep -o 'status=[A-Z-]*.*' $OUT/result.txt | cut -c1-300)" >> /tmp/bot/tc/done.txt
