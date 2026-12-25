#!/usr/bin/env bash
# neg_unsorted.sh -- check 2, research's NEG 'unsorted' (HEAD's find_chains and stop_order = the set's order) at the row level:
# npnr-m15's rulec_size with CPython 3.12's line / set orders (ORD=cpython) against research's Python at 6b2bd388111 (name
# order) on the two tie rounds cl_r1 and lf_r1, and rulec_round_compat --order cpython; it must DIFFER where name order is SAME.
D=$HOME/dev2/proj/afpga-npnr; L=$D/runs/m15/land/6b2bd388111; O=$D/runs/m15/v2/neg_unsorted; mkdir -p $O
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m14 PYTHONDONTWRITEBYTECODE=1
for id in cl_r1 lf_r1; do
  ORD=cpython CPUS=2,3 REFD=$L/ref CXD=$O/cx RES=$D/runs/m15/res2 BIN=$D/runs/m15/npnr/xilinx/rulec/rulec_size HOW="--how --fam E,A,B,J,C,Ch,S,W,F,F'" \
    bash $D/scratch/m15pre/cmp15.sh $id "slow fast" cpy > $O/cmp_$id.txt 2>&1
  echo "$id ORD=cpython: $(grep -c 'RESULT SAME' $O/cmp_$id.txt)/2 RESULT SAME; $(grep -E 'RESULT|sizes.vh|merged' $O/cmp_$id.txt | tr '\n' ';' | cut -c1-400)"
  find $O/cx -name 'signoff_m*.sdf' -delete
done
