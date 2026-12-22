#!/bin/bash
# run_farmlike.sh CLONE TASK JOBS NAME -- one task of requests_NOT_FILED/gensuite_x2t.sh as the farm runs it: a fresh clone
# at the filing head + the v2 files (uncommitted), build/frontend from cloud/fixtures/frontend, cwd its root,
# TASK / JOBS / OUT / RUNS / SHARED set, TMPDIR on /tmp
F=$1; T=$2; J=$3; N=$4
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gsx; O=$WD/local/$N; RU=/tmp/bot/tmp/gsx/runs_$N
mkdir -p $O; rm -rf $O/out $RU; mkdir -p $O/out $RU
cd $F || exit 1
S0=$(date +%s); echo "start $(date -u +%FT%TZ) head $(git rev-parse --short=10 HEAD) task $T jobs $J" > $O/wall.txt
env TASK=$T JOBS=$J OUT=$O/out RUNS=$RU SHARED=$SHARED TMPDIR=/tmp/bot/tmp/gsx \
  bash research/data/speed/gen/suite/requests_NOT_FILED/gensuite_x2t.sh > $O/task_stdout.txt 2>&1
echo "exit $? end $(date -u +%FT%TZ) wall $(( $(date +%s) - S0 )) s" >> $O/wall.txt
