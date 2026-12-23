#!/bin/bash
# job_dg.sh -- dg_task.sh v2 at HEAD d8b4c087c4 + the whole re-cut chain (tree b62e264d; helper genbar), part a 136 =
# lfsrfind s1 x2 (ref dynedge38_v20s_c/5); the same route as the switch helper's dg_a136 (SAME at the old switch tree).
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/genbar; cd /tmp/bot/tmp/genbar/wtc || exit 1
export SHARED TMPDIR=/tmp/bot/tmp/genbar TC=$HOME/dev2/lib/fpgatoolchain JOBS=1
O=/tmp/bot/tmp/genbar/dg/a136; rm -rf $O; mkdir -p /tmp/bot/tmp/genbar/dg
echo "start $(date -u +%FT%TZ) tree $(git write-tree)" > $WD/keep/evidence/e2e/dg_a136.time
/usr/bin/time -f "%e %U %S %M" -a -o $WD/keep/evidence/e2e/dg_a136.time nice -n 5 research/data/speed/gen/suite/dyn/dg_task.sh a 136 $O > $WD/keep/evidence/e2e/dg_a136.out 2>&1
echo "rc $? end $(date -u +%FT%TZ)" >> $WD/keep/evidence/e2e/dg_a136.time
