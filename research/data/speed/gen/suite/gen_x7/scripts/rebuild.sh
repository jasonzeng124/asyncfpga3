#!/bin/bash
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/gen_x7
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 CA_JOBS=2 OE_J=2
unset NEXTPNR_ASYNC_GRAPH
cd $SHARED/helpers/gen_x7/wt
X=/tmp/bot/runs/gen_x7
echo "start $(date -u +%FT%TZ) head $(git rev-parse --short=10 HEAD)" > $X/rebuild.wall
BQ_RUNS=$X/bq BQ_LANE=gx7 research/tools/suite/board_rebuild.sh research/data/tripfuse/board_comp/fold64_s1.spec > $X/rebuild.txt 2>&1 < /dev/null
echo "exit $? end $(date -u +%FT%TZ)" >> $X/rebuild.wall
