#!/bin/bash
# rtl_n16.sh -- memtree's M3 negative control at N = 16 (test_memory_5's fixture with memref<16xi32> / i4 addresses by
# sed, its C at N = 16 in the worktree's kernels/test_memory_5, vec rtl/n16/vec.hex: 4 calls, n = 16, 16, 12, 16):
# keep = deps kept (refused: no latch; must PASS), strip = deps stripped (latch + oplinks), slowed variants.
# PREDICTION (before the run): keep PASS; strip at least one variant FAILS with a wrong array (14 trips per call: the
# entry tap holds only trip 1 -> 2).
W=/tmp/bot/runs/memtree/wt_mt; N16=/tmp/bot/runs/memtree/rtl/n16; cd $W
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 RTL_OPTIN=1"
run() { local tag=$1 ps=$2 m=$3 defs=$4; local line
  line=$(env $FLOWENV RTL_MLIR=$m GATE_NRUNS=1 RTL_ROUTE_PS=$ps ${defs:+RTL_DEFS="$defs"} research/tools/suite/rtl_bench.sh test_memory_5 $N16/vec.hex $N16/exp $N16/w/$tag $N16/exp.mem 2>$N16/w/$tag.err | tail -1)
  echo "$tag ps=$ps toklink=$(grep -c toklink $N16/w/$tag/build/gen/test_memory_5_kernel_bench.v 2>/dev/null) :: $line"; }
mkdir -p $N16/w
SL="-DBD_SZ_BRIDGE_I_UDUT_ULINK_N13=400 -DBD_SZ_BRIDGE_I_UDUT_ULINK_N28=400"
TL="-DBD_SZ_BRIDGE_I_UDUT_ULINK_ULOAD1_TOKLINK=400"
{ run keep_0 0 $N16/tm5_n16_deps.mlir "" &
  run strip_0 0 $N16/tm5_n16_nodeps.mlir "" &
  run strip_500 500 $N16/tm5_n16_nodeps.mlir "" & wait
  run stripslowop_0 0 $N16/tm5_n16_nodeps.mlir "$SL" &
  run stripslowtok_0 0 $N16/tm5_n16_nodeps.mlir "$TL" &
  run stripslowtok_500 500 $N16/tm5_n16_nodeps.mlir "$TL" & wait
  run keepslowtok_0 0 $N16/tm5_n16_deps.mlir "$TL" & wait; } > $N16/results.txt 2>&1
echo DONE >> $N16/results.txt
