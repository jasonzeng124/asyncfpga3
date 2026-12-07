#!/bin/bash
# run.sh: DPEN screen.  Variant: inplace_k.sh tlr with tc/x36 (TAG _d36) on fold64 s2, lfsrfind s2, nest3 s1, twoloops s1;
# then lane2_run.sh (full stack: P, event graph) on each variant final and on each control final (x34, tlr, existing).
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; L=$S/dpen/log.txt; R=$P/wt/tlr
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
echo "start $(date -u)" > $L
vec() { [ -f $R/kernels/$1/vec.hex ] && echo $R/kernels/$1/vec.hex || echo $R/research/data/suite/vec/$1.hex; }
grun() {  # RUNS NAME KERNEL TCDIR TAG
  ( export RUNS=$1 TC=$4; cd $R && nice -n 10 research/tools/fifteen/lane2_run.sh $2 $3 $(vec $3) ) > $S/dpen/run_$5.txt 2>&1
  echo "gls $5 $(tail -1 $S/dpen/run_$5.txt) $(date -u +%H:%M)" >> $L
}
var() {   # LANE KERNEL SEED DIR TAG
  TCV=$P/tc/x36 bash $S/tl/k/inplace_k.sh tlr $1 $2 $3 $4 _d36
  echo "inplace $5 $(grep 'inplace rc' $4/tlr_d36/inplace.txt) | $(tail -2 $4/tlr_d36/inplace.txt | head -1) $(date -u +%H:%M)" >> $L
  grun $4/tlr_d36/runs k_$2_$3 $2 $P/tc/x36 var_$5
}
var f64d fold64 2 $S/tl/k/fold64_s2 fold64 &
var lfd lfsrfind 2 $S/tl/k/lfsrfind_s2 lfsrfind &
var n3d nest3 1 $S/tl/k/nest3_s1 nest3 &
var tld twoloops 1 $S/tl twoloops &
grun $S/tl/k/fold64_s2/tlr/runs k_fold64_2 fold64 $P/tc/x34 ctl_fold64
grun $S/tl/k/lfsrfind_s2/tlr/runs k_lfsrfind_2 lfsrfind $P/tc/x34 ctl_lfsrfind
grun $S/tl/k/nest3_s1/tlr/runs k_nest3_1 nest3 $P/tc/x34 ctl_nest3
grun $S/tl/runs_ipr tl_twoloops_1 twoloops $P/tc/x34 ctl_twoloops
wait
echo "DONE $(date -u)" >> $L
