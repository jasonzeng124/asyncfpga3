#!/bin/bash
# job_edge.sh -- one edge_task.sh rung ladder, PATCHED path (the judges through the generator), on test_memory_12 s4 x2
# (validation spec; prelude as gen_suite's launch_v.sh: the fixture into build/frontend, in THIS worktree). Compared
# afterwards with gen_suite's ref of the farm's vvp task (val_edge_b2/45).
WD=$SHARED/helpers/gen_flow; cd $WD/wt
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_flow
K=test_memory_12; V=research/data/validation
FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" || exit 1
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > $WD/edge/toolchain.txt 2>&1 || { echo "toolchain.sh FAILED"; exit 1; }
O=$WD/edge/tm12_s4; rm -rf $O $WD/edge/bq_tmp; git worktree prune
/usr/bin/time -v -o $WD/edge/tm12_s4.time research/tools/ouredge/edge_task.sh $WD/wt/$V/specs/x2/test_memory_12_s4.spec $O > $WD/edge/tm12_s4.out 2>&1
echo DONE > $WD/edge/job.done
