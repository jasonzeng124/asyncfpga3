#!/usr/bin/env bash
# starttest.sh TASK [TREE] [OUTSUBDIR] -- run the drafted rj_v34_a request body (draft/research/cluster/requests/rj_v34_a.sh) for TASK in
# wt_l34g (parts 1-9) the way the farm does: cwd = the checkout, OUT / TASK / RUNS set, TC exported by the body.
set -uo pipefail
T=$1; W=${2:-/tmp/bot/tmp/wt_l34g}; SD=${3:-st}; export TASK=$T OUT=/tmp/bot/tmp/l34/$SD/$T RUNS=/tmp/bot/tmp/l34r_st TMPDIR=/tmp/bot/tmp/l34t PYTHONDONTWRITEBYTECODE=1
rm -rf $OUT; mkdir -p $OUT $RUNS
cd $W
/usr/bin/time -o $OUT/../time_$T.txt -f "%e s wall %U+%S cpu %M KB" taskset -c 19-21 bash /tmp/bot/tmp/l34/draft/research/cluster/requests/rj_v34_a.sh > $OUT/../body_$T.log 2>&1
echo "start-test task $T rc $? $(date -u +%T): $(cut -c1-400 $OUT/result.txt 2>/dev/null) | $(cat $OUT/../time_$T.txt)"
