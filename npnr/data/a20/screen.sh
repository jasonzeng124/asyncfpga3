#!/bin/bash
# screen: on flow v29's x2 fixtures, how many link C-node q halves ($LUT6) does a18's data closure take (tc/x34,
# DPATH_LOG=2), and a18's handshake / data counts. Estimate sizes, seed 1, no full stack. 3 at a time.
P=$HOME/dev2/proj/afpga-npnr; L=$P/scratch/a18chk/screen.txt; R=$P/wt/v29
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$P/tc/x34
echo "start $(date -u)" > $L
one() {
  local K=$1 v=$R/kernels/$1/vec.hex; [ -f $v ] || v=$R/research/data/suite/vec/$1.hex; [ -f $v ] || v=$R/kernels/countloop/vec.hex
  ( cd $R && RUNS=$P/runs/a18chk/scr LANE_NORUN=1 nice -n 10 research/tools/fifteen/lane2.sh s$K sc_$K $K none 1 $v \
      BDC_AUTO=1 NEXTPNR_ASYNC_DPATH_LOG=2 ALLOW_SLOW=1 ) > $P/runs/a18chk/scr_$K.txt 2>&1
  local pl=$P/runs/a18chk/scr/wt/s$K/cells/build/hw/${K}_bench_gen/pnr.log
  echo "$K | $(grep -c 'ctl\.u\.u\$LUT6' $P/runs/a18chk/scr/hw/sc_$K/${K}_bench_gen_routed.json 2>/dev/null) C halves (json mentions) | in data closure: $(grep 'async-dpath: data cell' $pl | grep -c '\.ctl\.') ctl, $(grep 'async-dpath: data cell' $pl | grep -c 'uarb') arb | $(grep -m1 'template-free: call 1' $pl | sed 's/.*call 1: //')" >> $L
}
KS=(collatz collatz64 fold64 horner iterative_division lfsrfind quadrec sqrtsub twoloops varshift xorshift iterative_sqrt)
for ((i=0; i<${#KS[@]}; i+=3)); do one ${KS[$i]} & one ${KS[$((i+1))]} & one ${KS[$((i+2))]} & wait; done
echo "DONE $(date -u)" >> $L
