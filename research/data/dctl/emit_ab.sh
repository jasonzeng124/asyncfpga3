#!/bin/bash
# emit_ab.sh OUTDIR -- emit varshift's kernel Verilog twice from the helper worktree, exactly as build_bench.sh does
# (bdc/auto.py when BDC_AUTO=1, then bdc/emit.py --no-top --host-mem) with the shipped spec's ENV
# (research/data/tripfuse/board_comp/varshift_s1.spec) and its MLIR (cloud/fixtures/frontend_u4), once as the flow
# (control) and once with BDC_DCTL_LINKS=ulink_n_trueResult_24 (dctl). Prints the diff.
set -euo pipefail
O=$1; mkdir -p $O; R=$SHARED/helpers/dctl/wt; cd $R/cells
SPEC=$R/research/data/tripfuse/board_comp/varshift_s1.spec
XE=$(sed -n 's/^ENV=//p' $SPEC); M=$R/$(sed -n 's/^MLIR=//p' $SPEC)
for arm in ctl dctl; do
  extra=""; [ $arm = dctl ] && extra="BDC_DCTL_LINKS=ulink_n_trueResult_24"
  env BDC_AUTO=1 BDC_AUTO_REWRITES=0 $XE $extra python3 ../bdc/auto.py "$M" $O/varshift_auto_$arm.mlir > $O/auto_$arm.log 2>&1
  env BDC_AUTO=1 BDC_AUTO_REWRITES=0 $XE $extra python3 ../bdc/emit.py $O/varshift_auto_$arm.mlir --no-top --host-mem \
      -o $O/varshift_kernel_bench_$arm.v > $O/emit_$arm.log 2>&1
done
cmp $O/varshift_auto_ctl.mlir $O/varshift_auto_dctl.mlir && echo "auto MLIR identical"
diff $O/varshift_kernel_bench_ctl.v $O/varshift_kernel_bench_dctl.v || true
