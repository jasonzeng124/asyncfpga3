#!/bin/bash
# job_gs.sh -- gs_task.sh v2 at HEAD d8b4c087c4 + the whole re-cut chain (tree b62e264d; helper genbar), gensuite_x2r task 36's
# route: mul_example s1 x2 (RAMB18 port B, DSP48E1), file reference ref2/mul_example_s1_x2.ref (gsx's x2t_mul1: SAME 5/5 at
# b685d00778, no chain); as x2_body.sh runs it (npnr_a18, BQ_FASM_REPORT=1, GS_J=JOBS), JOBS=2.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/genbar; cd /tmp/bot/tmp/genbar/wtc || exit 1
export SHARED TMPDIR=/tmp/bot/tmp/genbar TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 JOBS=1
unset NEXTPNR_ASYNC_GRAPH PS_MON_GEN PS_RUNTS PS_BUNDLE GLS_SCATTER GLS_SCATTER_REGION GLS_SDF_BAND_INST GATE_MEMEXP GATE_STOP_FIRST GS_LADDER
mkdir -p build/frontend && cp -r cloud/fixtures/frontend/. build/frontend/
O=/tmp/bot/tmp/genbar/gs/mul1; rm -rf $O; mkdir -p /tmp/bot/tmp/genbar/gs
echo "start $(date -u +%FT%TZ) tree $(git write-tree)" > $WD/keep/evidence/e2e/gs_mul1.time
/usr/bin/time -f "%e %U %S %M" -a -o $WD/keep/evidence/e2e/gs_mul1.time nice -n 5 env GS_J=1 research/data/speed/gen/suite/gs_task.sh \
  research/data/tripfuse/board_cutall/mul_example_s1.spec research/data/speed/gen/suite/ref2/mul_example_s1_x2.ref $O > $WD/keep/evidence/e2e/gs_mul1.out 2>&1
echo "rc $? end $(date -u +%FT%TZ)" >> $WD/keep/evidence/e2e/gs_mul1.time
