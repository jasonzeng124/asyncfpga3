#!/bin/bash
# job_vbuild.sh -- the VALIDATION build body itself (research/data/validation/vbuild.sh, task 65 = test_memory_12 s4 x2 =
# the farm's val_build_s4m/65, a vvp build at flow v30 2282b7de9), in this worktree with the switched tools, every vvp /
# iverilog call logged by the PATH shims ($WD/shim/vbuild.log). Compared afterwards with the farm's result / draws /
# benchres files (cmp_vbuild.sh).
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gen_switch; cd $WD/wt
export PATH=$WD/shim:$PATH SHIM_LOG=$WD/shim/vbuild.log SHARED TMPDIR=/tmp/bot/tmp/gen_switch TASK=65 OUT=$WD/vbuild/out RUNS=$WD/vbuild/runs
rm -rf $OUT $RUNS; git worktree prune; mkdir -p $OUT $RUNS
/usr/bin/time -v -o $WD/vbuild/vbuild.time bash research/data/validation/vbuild.sh > $WD/vbuild/vbuild.out 2>&1
echo DONE > $WD/tmp/vbuild.done
