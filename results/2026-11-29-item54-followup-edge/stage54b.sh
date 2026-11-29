#!/bin/bash
# Item 54 follow-up, the board agent's own (not a queue item): how solid is the edge between 4 and 3 elements, and
# which transactions hang. The bits are item 54's own steps (~/runs/mg_col_N, fasm md5 checked), run through the same
# harness with a different number of transactions per call (xsdb_bench_vec.tcl's third argument; the item used 2).
# The ring route ran at 23:13 UTC (item 54's ring-end, 0.9240); it runs once more after these.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1129h; mkdir -p $L
cp $S/common.sh $S/stage54b.sh $L/
LD=$W/cells/$L
echo "== item 54 follow-up start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
declare -A WANT=([9]=90341a4b [7]=3e3743a6 [5]=d9cf5439 [4]=84777eb8 [3]=7d8d47f0 [2]=d2fb5452 [1]=631fdbf0)
cd $W
run() {   # run LEN NRUNS: one harness run of step LEN's bits with NRUNS transactions per call
  local n=$1 nr=$2 tag=$1_n$2 H=$HOME/runs/mg_col_$1/hw/bq_collatz_1 got rcj
  got=$(md5sum < $H/collatz_bench_gen.fasm | cut -c1-8)
  [ "$got" = "${WANT[$n]}" ] || { echo "RUN UCMPI2=$n nruns=$nr NOT RUN: fasm $got, expected ${WANT[$n]}"; return 9; }
  echo "-- UCMPI2=$n nruns=$nr (fasm $got) $(date -u +%H:%M:%S)"
  ( cd cells && hw/board.sh $XSDB hw/xsdb_bench_vec.tcl $H/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex $nr ) > $LD/board_$tag.log 2>&1
  echo "xsdb exit $?"
  python3 research/tools/suite/board_vec_judge.py research/data/eventgraph/gate/col18.exp $LD/board_$tag.log > $LD/judge_$tag.txt 2>&1; rcj=$?
  cut -c1-200 $LD/judge_$tag.txt; echo "RUN UCMPI2=$n nruns=$nr exit $rcj"
  grep "^BENCHRES" $LD/board_$tag.log | sed -E 's/.*batch=([0-9]+) .*op0=([0-9a-f]+) .* n=([0-9]+) completed=([0-9]+) .*latmin=([0-9]+) latmax=([0-9]+) .*odata=([0-9a-f]+).*/\1:\4of\3:\5-\6:\7/' | tr '\n' ' '; echo
  md5sum $H/collatz_bench_gen.{bit,fasm} > $LD/md5_$tag.txt 2>&1
}
run 4 64
run 9 64
run 3 1
run 3 8
run 4 2
echo "== follow-up runs done $(date -u +%H:%M:%S)"
cd cells
ring end
echo "== item 54 follow-up done $(date -u +%H:%M:%S)"
