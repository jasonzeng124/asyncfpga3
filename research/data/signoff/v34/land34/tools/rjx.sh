#!/usr/bin/env bash
# rjx.sh ARM TREE TASK... -- the static re-judge of rj_ship_a's routes TASK... with TREE's rule, exactly as the request body
# runs it (toolchain.sh with npnr_a18, then research/tools/static/rj_task.sh research/data/reaudit/routes_rj_a.tsv N OUT),
# one task after another (rj_task.sh wipes RUNS/{bq,hw,r,ca,auto}: one RUNS per arm). OUT = /tmp/bot/tmp/l34/rj/ARM/N.
set -uo pipefail
ARM=$1 W=$(cd "$2" && pwd); shift 2
export TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000 TMPDIR=/tmp/bot/tmp/l34t RUNS=/tmp/bot/tmp/l34r_$ARM PYTHONDONTWRITEBYTECODE=1
unset NEXTPNR_ASYNC_GRAPH
mkdir -p $RUNS /tmp/bot/tmp/l34/rj/$ARM
cd $W
for N in "$@"; do O=/tmp/bot/tmp/l34/rj/$ARM/$N; rm -rf $O; mkdir -p $O
  TC=$TC BD_TOOLCHAIN_LOG=/dev/null taskset -c 19-21 cells/verify/toolchain.sh > $O/toolchain.txt 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED" > $O/result.txt; continue; }
  /usr/bin/time -o $O/time.txt -f "%e s wall %U+%S cpu %M KB" taskset -c 19-21 research/tools/static/rj_task.sh research/data/reaudit/routes_rj_a.tsv $N $O > $O/rj.log 2>&1
  echo "$ARM $N $(date -u +%T): $(cut -c1-300 $O/result.txt) | $(cat $O/time.txt)"
done
echo "$ARM done $(date -u +%T)"
