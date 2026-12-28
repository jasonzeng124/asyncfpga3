#!/bin/bash
# run_task2.sh TREE OUT RUNS CPUS TASK -- one v34_build.sh task (TASK = tasks_v34.txt row n; 174 = if_loop_3 x2 s3) on a
# private tree, fake SHARED (own v34state); run_task.sh with the row as an argument (run_task.sh kept unchanged: in use)
TREE=$1; O=$2; R=$3; C=$4; T=$5
mkdir -p "$O" "$R"
cd "$TREE" || exit 1
export SHARED=/tmp/bot/tmp/pf/sh TMPDIR=/tmp/bot/tmp/pf COLUMNS=1000 JOBS=4 TASK=$T ROWS= OUT=$O RUNS=$R RQ=polf
echo "start $(date -u +%FT%TZ) tree $TREE head $(git rev-parse --short HEAD) cpus $C task $T" > "$O/../$(basename $O).st"
taskset -c "$C" bash research/data/v34/v34_build.sh
echo "end $(date -u +%FT%TZ) rc $?" >> "$O/../$(basename $O).st"
