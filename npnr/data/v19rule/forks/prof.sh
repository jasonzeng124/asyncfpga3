#!/usr/bin/env bash
# py-spy profile of one band (0.31) of gcd s1 round 4's rule on flow v19's tree, CA_JOBS=1, to split base run / forks
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/v19t; R=$D/wt/v19
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
CA=$S/prof_r4; rm -rf "$CA"; mkdir -p "$CA/seed1/pnr"
ln -sf $S/st_r4/r4/routed.json "$CA/seed1/pnr/soak_routed.json"
cp $S/st_r4/r4/sizes.vh "$CA/seed1/pnr/sizes.vh"
tc=$D/tc/x34
PYTHONPATH=$tc/openxc7-src/prjxray python3 $R/cells/gls/fid/xray_delay.py --routed $S/st_r4/r4/routed.json \
  --sdf $S/st_r4/r4/nextpnr.sdf --out $CA/xray.sdf --arcs $CA/arcs.tsv > $CA/xray.log 2>&1 || exit 1
cmp $CA/arcs.tsv $S/st_r4/r4/arcs.tsv && echo ARCS-SAME > $CA/arcs_cmp.txt
ln -sf $CA/xray.sdf "$CA/seed1/pnr/soak_xray.sdf"
date +%s.%N > $CA/t0
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_JOBS=1 CA_PAD_STALL_PS=10 \
  nice -n 10 py-spy record -r 40 --subprocesses --format raw -o $CA/prof.raw -- \
  python3 $R/research/tools/corner_audit.py "$CA/seed1" --prefix bridge_i.udut. --band 0.31 \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$CA/rule_0.31" > $CA/ca.txt 2>&1
echo "exit $?" >> $CA/ca.txt; date +%s.%N > $CA/t1
cmp $CA/rule_0.31/sizes.vh $S/st_r4/r4/ca/rule_0.31/sizes.vh && cmp $CA/rule_0.31/negative_sized.tsv $S/st_r4/r4/ca/rule_0.31/negative_sized.tsv && echo SAME-AS-R4 >> $CA/ca.txt
