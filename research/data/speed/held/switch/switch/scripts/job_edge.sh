#!/bin/bash
# job_edge.sh -- the VALIDATION edge body itself (research/data/validation/vedge.sh, task 45 = x2 test_memory_12 4 =
# val_edge_b2/45), in this worktree with the switched tools: compared afterwards with gen_suite's reference of the farm's
# vvp task (research/data/speed/gen/suite/ref/val_test_memory_12_s4_x2.ref) by cmp_edge.py.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gen_switch; cd $WD/wt
export PATH=$WD/shim:$PATH SHIM_LOG=$WD/shim/edge.log SHARED TMPDIR=/tmp/bot/tmp/gen_switch TASK=45 OUT=$WD/edge/out RUNS=$WD/edge/runs JOBS=2
rm -rf $OUT $RUNS; git worktree prune; mkdir -p $OUT $RUNS
/usr/bin/time -v -o $WD/edge/vedge.time bash research/data/validation/vedge.sh > $WD/edge/vedge.out 2>&1
echo DONE > $WD/tmp/edge.done
