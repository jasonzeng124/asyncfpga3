#!/usr/bin/env bash
# dyn_all.sh -- dyn_b2b.py over the census kernels (helper pipe)
export TMPDIR=/tmp/bot/tmp/pipe_tmp DYNAMATIC_DIR=/tmp/bot/repo/dynamatic
W=/tmp/bot/tmp/wt_pipe; M=/tmp/bot/repo; P=/tmp/bot/tmp/pipe
out=$P/dyn_b2b.txt; : > $out
while read k fx vec; do
  [ -z "$k" ] && continue
  d=$W/cloud/fixtures/$fx; [ -d $d/$k ] || d=$W/research/data/validation/fixtures/$fx
  v=""; [ "$vec" != "-" ] && { v=$W/$vec; [ -f $v ] || v=$M/$vec; }
  echo "== $k $fx $(date -u +%H:%M:%S)" >> $out
  timeout 1500 taskset -c 55 python3 $P/scripts/dyn_b2b.py $k $d $v 2>&1 | grep -v Warning | tail -2 >> $out
done <<'LIST'
straight frontend kernels/straight/vec.hex
cmpchain frontend kernels/cmpchain/vec.hex
test_loop_free frontend research/data/suite/vec/test_loop_free.hex
divmodu frontend kernels/divmodu/vec.hex
ipow frontend research/data/eventgraph/gate/ipow17.hex
fibcall frontend_u4 kernels/fibcall/vec.hex
crcu8 frontend_u4 kernels/crcu8/vec.hex
twoloops frontend_u4 kernels/twoloops/vec.hex
memsum frontend -
dot2 frontend -
LIST
echo "DONE $(date -u +%H:%M:%S)" >> $out
