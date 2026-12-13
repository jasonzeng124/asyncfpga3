#!/bin/bash
# sweep.sh OUT -- every suite kernel, both forms, emitted under the arm (flow v28's knobs + BDC_TRIP_FUSE=1, after
# bdc/auto.py as the flow does) with and without BDC_FORK_DEDUP=1; per kernel-form the region inputs that repeat a fork
# (forkdup.py) and the knob's notes.
R=$(cd "$(dirname "$0")/../../../.." && pwd); O=$(mkdir -p "$1" && cd "$1" && pwd); cd "$R"
E="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_TRIP_FUSE=1"
KS="binary_search branchloop collatz collatz64 countloop digitdiv digitsum dot2 fill fir fold64 gather horner if_convert if_loop_1 if_loop_2 iir image_resize ipow iterative_division iterative_sqrt lfsrfind loop_path memsum mul_example nested_loop quadrec share_test_1 share_test_2 single_loop sqrtsub sumi3_mem twoloops varshift vector_rescale video_filter while_loop_3 xorshift"
for k in $KS; do for fx in frontend frontend_u4; do m=cloud/fixtures/$fx/$k/comp/handshake_transformed.mlir; [ -f $m ] || continue
  b=${k}_$fx; python3 bdc/auto.py $m $O/$b.mlir >/dev/null 2>&1 || cp $m $O/$b.mlir
  env $E python3 bdc/emit.py $O/$b.mlir --no-top --host-mem > $O/${b}_base.v 2>/dev/null || echo "$b base EMIT-FAILED"
  env $E BDC_FORK_DEDUP=1 python3 bdc/emit.py $O/$b.mlir --no-top --host-mem > $O/${b}_dd.v 2>$O/${b}_dd.err || echo "$b dd EMIT-FAILED"
  a=$(python3 "$R/research/data/tripfuse/forkdedup/forkdup.py" $O/${b}_base.v | awk '{print $NF}')
  d=$(python3 "$R/research/data/tripfuse/forkdedup/forkdup.py" $O/${b}_dd.v | awk '{print $NF}')
  cmp -s $O/${b}_base.v $O/${b}_dd.v && s=same || s=changed
  echo "$b $s repeat_inputs $a -> $d rewrites $(grep -c -- '-> one' $O/${b}_dd.err) undone $(grep -c 'not applied' $O/${b}_dd.err)"
done; done
