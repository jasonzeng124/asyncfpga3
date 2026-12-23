#!/bin/bash
set -uo pipefail
cd /tmp/bot/tmp/wt_over15
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/o15 COLUMNS=1000 DUMP_FIELD=max
W=/tmp/bot/tmp/o15/dump_quadrec8; H=/tmp/bot/tmp/o15/hw_q8
echo "$(date -u +%FT%TZ) start"
taskset -c 19-21 research/tools/eventgraph/fullstack_dump.sh $H quadrec_bench_gen $W kernels/quadrec/vec.hex > /tmp/bot/tmp/o15/dump_quadrec8.out 2>&1
echo "$(date -u +%FT%TZ) dump rc=$? $(grep -c BENCHRES $W/run.log)"
M=$(awk '$2=="bridge_i.udut.uaddi16.joined"{print $1}' $W/nets.map | head -1)
taskset -c 19 python3 research/tools/eventgraph/eventgraph.py $W $M --rj $H/quadrec_bench_gen_routed.json --kv $H/quadrec_kernel_bench.v --out /tmp/bot/tmp/o15/eg_smax_quadrec8 > /tmp/bot/tmp/o15/eg_smax_quadrec8.log 2>&1
echo "$(date -u +%FT%TZ) eventgraph rc=$? marker $M"
taskset -c 19 python3 research/tools/eventgraph/whatif.py /tmp/bot/tmp/o15/eg_smax_quadrec8 report > /tmp/bot/tmp/o15/eg_smax_quadrec8/report.txt 2>&1
echo "$(date -u +%FT%TZ) done"
