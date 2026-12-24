#!/bin/bash
# run_task.sh TREE OUT RUNS CPUS -- one v34_build.sh task (row 87, if_loop_3 x2 s1) on a private tree, fake SHARED (own v34state)
TREE=$1; O=$2; R=$3; C=$4
mkdir -p "$O" "$R"
cd "$TREE" || exit 1
export SHARED=/tmp/bot/tmp/pf/sh TMPDIR=/tmp/bot/tmp/pf COLUMNS=1000 JOBS=4 TASK=87 ROWS= OUT=$O RUNS=$R RQ=polf
echo "start $(date -u +%FT%TZ) tree $TREE head $(git rev-parse --short HEAD) cpus $C" > "$O/../$(basename $O).st"
taskset -c "$C" bash research/data/v34/v34_build.sh
echo "end $(date -u +%FT%TZ) rc $?" >> "$O/../$(basename $O).st"
