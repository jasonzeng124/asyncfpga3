#!/bin/bash
# gs.sh NAME REF [GS env...]: gs_task.sh from the held tree (HEAD + held patches [+ gen_x7]) on fold64 s1 x4, the route
# from this helper's rebuild (GS_BQ), without GS_LADDER (the rungs' trims are in REF; mkrung fasm md5 = rows.tsv's)
N=$1; REF=$2; shift 2
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/gen_x7
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1
unset NEXTPNR_ASYNC_GRAPH PS_MON_GEN PS_RUNTS PS_BUNDLE GLS_SCATTER GLS_SCATTER_REGION GLS_SDF_BAND_INST GATE_MEMEXP
X=/tmp/bot/runs/gen_x7; T=${GS_TREE:-$X/wth}
cd $T
echo "start $(date -u +%FT%TZ) tree $T head $(git rev-parse --short=10 HEAD) gen_md5 $(cat research/data/speed/gen/gen_sim.py research/data/speed/gen/rt.c research/data/speed/gen/*.c | md5sum | cut -c1-8) $*" > $X/gs_$N.wall
env "$@" GS_BQ=$X/bq OE_J=${J:-2} CA_JOBS=${J:-2} GS_J=${J:-2} research/data/speed/gen/suite/gs_task.sh research/data/tripfuse/board_comp/fold64_s1.spec "$REF" $X/gs_$N > $X/gs_$N.log 2>&1
echo "exit $? end $(date -u +%FT%TZ)" >> $X/gs_$N.wall
