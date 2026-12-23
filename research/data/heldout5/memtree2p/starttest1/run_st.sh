#!/bin/bash
# run the memtree2p_ab task 1 start-test as the farm runs a task (checkout root, TASK, OUT, RUNS), CPUs 53,117
cd /tmp/bot/tmp/m2pst || exit 2
export TASK=1 OUT=/tmp/bot/tmp/m2p_out RUNS=/tmp/bot/tmp/m2p_runs TMPDIR=/tmp/bot/tmp/m2p JOBS=2 T2P_LOCAL_JOBS=2 RQ=memtree2p_ab COLUMNS=1000
rm -rf "$OUT" "$RUNS"; mkdir -p "$OUT" "$RUNS"
date -u +%Y-%m-%dT%H:%M:%SZ > /tmp/bot/tmp/m2p/st_start.txt
/usr/bin/time -v taskset -c 53,117 bash research/data/heldout5/t2p_ab.sh > /tmp/bot/tmp/m2p/st_stdout.txt 2> /tmp/bot/tmp/m2p/st_time.txt
echo "rc=$?" >> /tmp/bot/tmp/m2p/st_time.txt
date -u +%Y-%m-%dT%H:%M:%SZ > /tmp/bot/tmp/m2p/st_end.txt
