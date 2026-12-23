#!/bin/bash
# v34_task.sh N -- auditor: selab's own body (research/data/selab/sel_ab.sh) for tasks.txt task N, run farm-like in a
# PRIVATE clone (/tmp/bot/t274/c5/clone, git clone --shared of the repo, checked out at research HEAD 9fe13b205c = v34
# landed, rule code 8775aff33888), RUNS / OUT under /tmp/bot/t274/c5/v34/, 1 job per task (SEL_LOCAL_JOBS=1).
N=$1; B=/tmp/bot/t274/c5/v34
export TASK=$N RQ=c5_v34 RUNS=$B/r$N OUT=$B/t$N TMPDIR=$B/tmp$N COLUMNS=1000 SEL_LOCAL_JOBS=1
mkdir -p $RUNS $OUT $TMPDIR
cd /tmp/bot/t274/c5/clone && /usr/bin/time -v bash research/data/selab/sel_ab.sh > $OUT/body.log 2> $OUT/time.log
echo "task $N done rc=$? $(date -u +%H:%M:%SZ): $(head -c 300 $OUT/result.txt)"
