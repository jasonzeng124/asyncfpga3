#!/bin/bash
# run38m.sh: x38 vs x34 on more seeds of two fast kernels (xorshift s2-4, lfsrfind s1/s3/s4; start sizes from np_race_er_v20c),
# flow tree wt/tlr, 4 runs at a time; full stack on each final with the suite's period vector. Log scratch/dpen/log38m.txt
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; L=$S/dpen/log38m.txt; R=$P/wt/tlr
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
echo "start $(date -u)" > $L
vec() { case $1 in xorshift) echo $R/research/data/fifteen/vec_xorshift.hex;; *) echo $R/kernels/$1/vec.hex;; esac; }
one() {  # LANE KERNEL SEED TCNAME TAG
  local D=$S/tl/k/${2}_s$3 W
  W=$D/tlr$5
  TCV=$P/tc/$4 bash $S/tl/k/inplace_k.sh tlr $1 $2 $3 $D $5
  ( export RUNS=$W/runs TC=$P/tc/$4; cd $R && nice -n 10 research/tools/fifteen/lane2_run.sh k_$2_$3 $2 $(vec $2) ) > $W/gls.txt 2>&1
  echo "res $2 s$3 $4 $(grep -o 'period P = [0-9]*' $W/runs/r/k_$2_$3/eventgraph/check.txt 2>/dev/null) | $(grep 'inplace rc' $W/inplace.txt) $(date -u +%H:%M)" >> $L
}
pair() { one ${1}c $2 $3 x34 "" & one ${1}s $2 $3 x38 _d38 & wait; }
( pair m1 xorshift 2; pair m2 xorshift 3; pair m3 xorshift 4 ) &
( pair m4 lfsrfind 1; pair m5 lfsrfind 3; pair m6 lfsrfind 4 ) &
wait
echo "DONE $(date -u)" >> $L
