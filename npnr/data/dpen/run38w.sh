#!/bin/bash
# run38w.sh: x38 vs x34 (control) on 4 more kernels at seed 1 (start sizes: np_race_er_v20c's start_0.vh), flow tree wt/tlr,
# two kernels at a time; then the full stack on each final. Log scratch/dpen/log38w.txt
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; L=$S/dpen/log38w.txt; R=$P/wt/tlr
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
echo "start $(date -u)" > $L
vec() { [ -f $R/kernels/$1/vec.hex ] && echo $R/kernels/$1/vec.hex || echo $R/research/data/suite/vec/$1.hex; }
one() {  # LANE KERNEL TCNAME TAG
  local D=$S/tl/k/${2}_s1 W
  W=$D/tlr$4
  TCV=$P/tc/$3 bash $S/tl/k/inplace_k.sh tlr $1 $2 1 $D $4
  echo "inplace $2 $3 $(grep 'inplace rc' $W/inplace.txt) | $(tail -2 $W/inplace.txt | head -1 | cut -c1-90) $(date -u +%H:%M)" >> $L
  ( export RUNS=$W/runs TC=$P/tc/$3; cd $R && nice -n 10 research/tools/fifteen/lane2_run.sh k_$2_1 $2 $(vec $2) ) > $W/gls.txt 2>&1
  echo "gls $2 $3 $(grep -o 'period P = [0-9]*' $W/runs/r/k_$2_1/eventgraph/check.txt 2>/dev/null) | $(tail -1 $W/gls.txt | cut -c1-60) $(date -u +%H:%M)" >> $L
}
pair() { one ${1}c $2 x34 "" & one ${1}s $2 x38 _d38 & wait; }
( pair hc horner; pair xc xorshift ) &
( pair vc varshift; pair qc quadrec ) &
wait
echo "DONE $(date -u)" >> $L
