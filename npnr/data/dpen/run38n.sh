#!/bin/bash
# run38n.sh: x38 (a18 + springs) on nest3 s1 (lane n3s, TAG _d38), then the full stack
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; L=$S/dpen/log38.txt; R=$P/wt/tlr
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
TCV=$P/tc/x38 bash $S/tl/k/inplace_k.sh tlr n3s nest3 1 $S/tl/k/nest3_s1 _d38
echo "inplace nest3 $(grep 'inplace rc' $S/tl/k/nest3_s1/tlr_d38/inplace.txt) | $(tail -2 $S/tl/k/nest3_s1/tlr_d38/inplace.txt | head -1) $(date -u +%H:%M)" >> $L
( export RUNS=$S/tl/k/nest3_s1/tlr_d38/runs TC=$P/tc/x38; cd $R && nice -n 10 research/tools/fifteen/lane2_run.sh k_nest3_1 nest3 $R/kernels/nest3/vec.hex ) > $S/dpen/run_v38_nest3.txt 2>&1
echo "gls v38_nest3 $(tail -1 $S/dpen/run_v38_nest3.txt) $(date -u +%H:%M)" >> $L
echo "NEST3 DONE $(date -u)" >> $L
