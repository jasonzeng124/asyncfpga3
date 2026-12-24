#!/usr/bin/env bash
# ovl_all.sh -- overlap_sim.py on every scalar kernel of the census (helper pipe)
W=/tmp/bot/tmp/wt_pipe; M=/tmp/bot/repo; P=/tmp/bot/tmp/pipe
out=$P/ovl/ovl_all.txt; : > $out
while read k fx vec; do
  [ -z "$k" ] && continue
  case $k in \#*) continue;; esac
  f=$W/cloud/fixtures/$fx/$k/comp/handshake_transformed.mlir
  [ -f $f ] || f=$W/research/data/validation/fixtures/$fx/$k/comp/handshake_transformed.mlir
  v=$W/$vec; [ -f $v ] || v=$M/$vec
  echo "== $k $fx $(date -u +%H:%M:%S)" >> $out
  timeout 1200 taskset -c 55 python3 $P/scripts/overlap_sim.py $f $v $P/ovl/$k --timeout-us 600 2>&1 | grep -v '^emit:' | tail -3 >> $out
done <<'LIST'
straight frontend kernels/straight/vec.hex
cmpchain frontend kernels/cmpchain/vec.hex
divmodu frontend kernels/divmodu/vec.hex
divmods frontend kernels/divmods/vec.hex
test_loop_free frontend research/data/suite/vec/test_loop_free.hex
countloop frontend_u4 kernels/countloop/vec.hex
ipow frontend research/data/eventgraph/gate/ipow17.hex
fibcall frontend_u4 kernels/fibcall/vec.hex
crcu8 frontend_u4 kernels/crcu8/vec.hex
usqrt frontend_u4 kernels/usqrt/vec.hex
bit_count frontend_p8 kernels/bit_count/vec.hex
modul64 frontend kernels/modul64/vec.hex
digitdiv frontend kernels/digitdiv/vec.hex
quadrec frontend_u4 kernels/quadrec/vec.hex
varshift frontend_u4 kernels/varshift/vec.hex
fold64 frontend_u4 kernels/fold64/vec.hex
horner frontend_u4 kernels/horner/vec.hex
twoloops frontend_u4 kernels/twoloops/vec.hex
lfsrfind frontend_u4 kernels/lfsrfind/vec.hex
sqrtsub frontend_p8 kernels/sqrtsub/vec.hex
branchloop frontend_p8 kernels/branchloop/vec.hex
prime frontend kernels/prime/vec.hex
xbingcd frontend kernels/xbingcd/vec.hex
expint frontend kernels/expint/vec.hex
LIST
echo "DONE $(date -u +%H:%M:%S)" >> $out
