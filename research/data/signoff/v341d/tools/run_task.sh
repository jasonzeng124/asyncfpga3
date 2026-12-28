#!/bin/bash
# run_task.sh TREE OUT RUNS CPUS TASK BODY TMP -- one v34 task (BODY = research/data/v34 or research/data/v34sel) on a private
# tree with a fake SHARED (/tmp/bot/tmp/v341d/sh: npnr/tc/m13 and research_tc/npnr_a21 links, its own v34state).
TREE=$1; O=$2; R=$3; C=$4; T=$5; B=$6; TM=$7
mkdir -p "$O" "$R" "$TM"
cd "$TREE" || exit 1
export SHARED=/tmp/bot/tmp/v341d/sh TMPDIR=$TM COLUMNS=1000 JOBS=2 TASK=$T ROWS= OUT=$O RUNS=$R RQ=v341d
echo "start $(date -u +%FT%TZ) tree $TREE head $(git rev-parse --short HEAD) cpus $C task $T body $B" > "$O.st"
taskset -c "$C" bash $B/v34_build.sh
echo "end $(date -u +%FT%TZ) rc $?" >> "$O.st"
