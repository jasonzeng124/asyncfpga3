#!/bin/bash
# rebuild.sh -- if_loop_3 s1 x2 rebuilt as research/data/validation/vedge.sh / edge_task.sh step 1 do it
# (board_rebuild.sh on the spec, the x2 fixture as build/frontend/K/comp, the vec file copied in), in /tmp/bot/vtrace/wt.
set -uo pipefail
W=${VT_REPO:-/tmp/bot/vtrace/wt}; O=/tmp/bot/vtrace/runs/oe
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 TMPDIR=/tmp/bot/tmp
unset NEXTPNR_ASYNC_GRAPH
cd $W
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "not npnr_a18"; exit 1; }
cells/verify/toolchain.sh > $O.toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
mkdir -p $O
SPEC=research/data/validation/specs/x2/if_loop_3_s1.spec
BQ_RUNS=$O/bq BQ_LANE=vtr research/tools/suite/board_rebuild.sh "$SPEC" > $O/rebuild.txt 2>&1 < /dev/null
tail -3 $O/rebuild.txt
md5sum < $O/bq/hw/bq_if_loop_3_1/if_loop_3_bench_gen.sdf | cut -c1-8
