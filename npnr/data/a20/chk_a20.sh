#!/bin/bash
# a20 check: countloop s1, estimate sizes, at v29 (DPATH_LOG=2: which cells a20 calls data) and v26 (byte-identical to
# a18's route a2749d0b expected: no LUT6_2 C nodes there).
P=$HOME/dev2/proj/afpga-npnr; L=$P/scratch/a18chk/log20.txt
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$P/tc/a20
echo "start $(date -u)" > $L
one() {  # TREE TAG ENV...
  local T=$1 G=$2; shift 2; local R=$P/wt/$T
  ( cd $R && RUNS=$P/runs/a18chk/${T}_$G LANE_NORUN=1 nice -n 10 research/tools/fifteen/lane2.sh c${T}$G cl_${T}$G countloop none 1 \
      $R/kernels/countloop/vec.hex BDC_AUTO=1 "$@" ) > $P/scratch/a18chk/lane_${T}_$G.txt 2>&1
  local pl=$P/runs/a18chk/${T}_$G/wt/c${T}$G/cells/build/hw/countloop_bench_gen/pnr.log
  echo "$T $G $(tail -1 $P/scratch/a18chk/lane_${T}_$G.txt | cut -c1-60) | ctl data cells $(grep 'async-dpath: data cell' $pl | grep -c '\.ctl\.')" >> $L
  grep -m1 "template-free: call 1" "$pl" | sed "s/^/$T $G /" >> $L
}
one v29 a20 NEXTPNR_ASYNC_DPATH_LOG=2 & one v26 a20 & wait
echo "DONE $(date -u)" >> $L
