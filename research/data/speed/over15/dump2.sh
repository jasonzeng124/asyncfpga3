#!/bin/bash
# dump2.sh: SLOW_MAX full-stack dumps of the two shipped routes (fullstack_dump.sh, DUMP_FIELD=max), then eventgraph.py
set -uo pipefail
cd /tmp/bot/tmp/wt_over15
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/o15 COLUMNS=1000 DUMP_FIELD=max
run() { K=$1; H=$2; W=/tmp/bot/tmp/o15/dump_$K
  echo "$(date -u +%FT%TZ) start $K" 
  taskset -c 19-21 research/tools/eventgraph/fullstack_dump.sh $H ${K}_bench_gen $W kernels/$K/vec.hex > /tmp/bot/tmp/o15/dump_$K.out 2>&1
  echo "$(date -u +%FT%TZ) dump rc=$? $K"; grep -c BENCHRES $W/run.log
}
run quadrec /tmp/bot/tmp/o15/hw_q &
run varshift /tmp/bot/tmp/o15/hw_v &
wait
echo "$(date -u +%FT%TZ) both done"
