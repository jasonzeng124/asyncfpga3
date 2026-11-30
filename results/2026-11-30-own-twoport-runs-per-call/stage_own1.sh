#!/bin/bash
# The board agent's own idle-time run (not a queue item), 2026-11-30: the two-port routes of items 56 and 57 at other
# transaction counts per call. The suite runs every call at 2 transactions (NRUNS=2) and the oracle follows
# (ORACLE_RUNS=2): a kernel that writes its arrays sees its own writes on the second pass. image_resize is
# a[i][j] = c - a[i][j], so after 2 passes the right array is the fill itself, and the array check at 2 cannot tell
# "both passes stored right" from "no store landed". An odd count checks c - a. So: each route at 1, 2, 3, 8 and 64
# transactions per call, the oracle at the same count (research/tools/suite/oracle_mem.sh, ORACLE_RUNS), the same
# harness (cells/hw/xsdb_bench_vec.tcl with memdump) and judge (board_vec_judge.py with the arrays).
# Bits: the two-port bits are the ones items 56 / 57 judged, still in the rebuild lane (bit and fasm md5 checked
# below). image_resize's flow v14 route is rebuilt from item 57's spec in a lane of its own.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130f; mkdir -p $L
cp $S/common.sh $S/stage_own1.sh $L/
LD=$W/cells/$L
echo "== own run 1 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
$A/tools/wait_load.sh 7.0 300; echo "host $(uptime | sed 's/.*load/load/')"

ring start retry

echo "== own run 1 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > $LD/toolchain.txt 2>&1; echo "toolchain exit $?"
BR=$HOME/runs/own_tp_irv14
BQ_RUNS=$BR research/tools/suite/board_rebuild.sh research/data/suite/board/v14_1b_r1/image_resize.spec > $LD/rebuild_irv14.txt 2>&1; rc=$?
tail -1 $LD/rebuild_irv14.txt; echo "rebuild image_resize v14 exit $rc"
cp $BR/bq_image_resize_1.build.txt $LD/irv14_build.txt 2>/dev/null; cp $BR/hw/bq_image_resize_1/build.log $LD/irv14_build.log 2>/dev/null
cp $BR/hw/bq_image_resize_1/trim.log $LD/irv14_trim.log 2>/dev/null

percall() {   # one line: batch:completed of n:latmin-latmax for every call of a board log
  grep "^BENCHRES" $1 | sed -E 's/.*batch=([0-9]+) .* n=([0-9]+) completed=([0-9]+) .*latmin=([0-9]+) latmax=([0-9]+) .*/\1:\3of\2:\4-\5/' | tr '\n' ' '; echo
}
route() {   # route TAG K HWDIR FASM8 [BIT8]: the route's bits at 1 2 3 8 64 transactions per call
  local tag=$1 K=$2 H=$3 wf=$4 wb=${5:-} gf gb n O rcx rcj V=research/data/suite/vec/$2.hex
  gf=$(md5sum < $H/${K}_bench_gen.fasm | cut -c1-8); gb=$(md5sum < $H/${K}_bench_gen.bit | cut -c1-8)
  echo "-- $tag: fasm $gf bit $gb $(date -u +%H:%M:%S)"
  if [ "$gf" != "$wf" ] || { [ -n "$wb" ] && [ "$gb" != "$wb" ]; }; then echo "$tag NOT RUN: fasm $gf bit $gb, expected $wf $wb"; return 9; fi
  for n in 1 2 3 8 64; do
    O=$LD/${tag}_n$n; mkdir -p $O
    md5sum $H/${K}_bench_gen.{bit,fasm,sdf} > $O/md5.txt 2>&1
    ORACLE_RUNS=$n ORACLE_MEMOUT=$O/memexp.txt research/tools/suite/oracle_mem.sh $K $V > $O/exp.txt 2> $O/oracle.err || { echo "$tag n=$n NOT RUN (oracle: $(head -1 $O/oracle.err))"; continue; }
    ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $H/${K}_bench_gen.bit ../$V $n 0x00100C00 1 0 ) > $O/board.log 2>&1; rcx=$?
    python3 research/tools/suite/board_vec_judge.py $O/exp.txt $O/board.log $O/memexp.txt > $O/judge.txt 2>&1; rcj=$?
    echo "$tag n=$n: $(head -1 $O/judge.txt | cut -c1-200) (xsdb exit $rcx, judge exit $rcj) memexp $(md5sum < $O/memexp.txt | cut -c1-8)"
    percall $O/board.log
  done
}
B=$HOME/runs/bq/hw
[ $rc = 0 ] && route ir_v14 image_resize $BR/hw/bq_image_resize_1 37e2d980
route ir_tp image_resize $B/bq_image_resize_1 bfe74bc9 7e5d3ff6
route ts_tp test_stdint $B/bq_test_stdint_1 afd16cff 1228999d
route me_tp mul_example $B/bq_mul_example_1 d25a8808 c088f496
echo "== own run 1 board runs done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells

ring end
echo "== own run 1 session done $(date -u +%H:%M:%S)"
