#!/bin/bash
# run_farmlike2.sh CLONE REQUEST TASK JOBS NAME [ENV...] -- one task of a drafted request (requests_NOT_FILED/REQUEST.sh) as the
# farm runs it: cwd the clone's root, TASK / JOBS / OUT / RUNS / SHARED set, TMPDIR on /tmp, extra ENV (e.g. GS_NEG=1)
F=$1; Q=$2; T=$3; J=$4; N=$5; shift 5
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gsx; O=$WD/local/$N; RU=/tmp/bot/tmp/gsx/runs_$N
mkdir -p $O; rm -rf $O/out $RU; mkdir -p $O/out $RU
cd $F || exit 1
S0=$(date +%s); echo "start $(date -u +%FT%TZ) head $(git rev-parse --short=10 HEAD) request $Q task $T jobs $J env $*" > $O/wall.txt
env TASK=$T JOBS=$J OUT=$O/out RUNS=$RU SHARED=$SHARED TMPDIR=/tmp/bot/tmp/gsx "$@" \
  bash research/data/speed/gen/suite/requests_NOT_FILED/$Q.sh > $O/task_stdout.txt 2>&1
echo "exit $? end $(date -u +%FT%TZ) wall $(( $(date +%s) - S0 )) s" >> $O/wall.txt
