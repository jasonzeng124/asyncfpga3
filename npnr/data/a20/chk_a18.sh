#!/bin/bash
# a18chk: does a18's data closure leak into the handshake on v27+ netlists (bd_c2n_split)? countloop s1 built with
# tc/x34 (a18) at flow v26 (74e947896a) and v29 (c42537904d), estimate sizes, no full stack; a18's own log lines.
P=$HOME/dev2/proj/afpga-npnr; L=$P/scratch/a18chk/log.txt
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$P/tc/x34
echo "start $(date -u)" > $L
one() {  # TREE
  local R=$P/wt/$1; rm -rf $R/build/frontend; mkdir -p $R/build; cp -r $R/cloud/fixtures/frontend $R/build/
  ( cd $R && RUNS=$P/runs/a18chk/$1 LANE_NORUN=1 nice -n 10 research/tools/fifteen/lane2.sh c$1 cl_$1 countloop none 1 \
      $R/kernels/countloop/vec.hex BDC_AUTO=1 ) > $P/scratch/a18chk/lane_$1.txt 2>&1
  local pl=$(ls -t $P/runs/a18chk/$1/wt/c$1/cells/build/*/pnr.log $P/runs/a18chk/$1/wt/c$1/cells/build/*/*/pnr.log 2>/dev/null | head -1)
  echo "$1 $(tail -1 $P/scratch/a18chk/lane_$1.txt | cut -c1-80) | pnr.log $pl" >> $L
  grep -m3 "template-free: call" "$pl" | sed "s/^/$1 /" >> $L
}
one v26 & one v29 & wait
echo "DONE $(date -u)" >> $L
