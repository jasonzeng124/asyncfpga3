#!/usr/bin/env bash
# per-fork CPU (CA_FORKLOG) and per-line sensitivities (CA_SENSDUMP) of gcd s1 rounds 3 and 4, band 0.31, CA_JOBS=1,
# on wt/xr (= flow v19 0b57fd3642 + the two experiment-only dumps); the rounds' inputs from runs/sz/sizer_gcd_s1_sz
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/xr; R=$D/wt/xr; tc=$D/tc/x34
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
one() {
  r=$1; IN=$D/runs/sz/sizer_gcd_s1_sz/$r; CA=$S/$r; rm -rf "$CA"; mkdir -p "$CA/seed1/pnr"
  PYTHONPATH=$tc/openxc7-src/prjxray python3 $R/cells/gls/fid/xray_delay.py --routed $IN/routed.json \
    --sdf $IN/nextpnr.sdf --out $CA/xray.sdf --arcs $CA/arcs.tsv > $CA/xray.log 2>&1 || { echo "$r xray FAILED"; return 1; }
  cmp -s $CA/arcs.tsv $IN/arcs.tsv && echo ARCS-SAME > $CA/arcs_cmp.txt
  ln -sf $CA/xray.sdf "$CA/seed1/pnr/soak_xray.sdf"; ln -sf $IN/routed.json "$CA/seed1/pnr/soak_routed.json"
  cp $IN/sizes.vh "$CA/seed1/pnr/sizes.vh"
  date +%s.%N > $CA/t0
  CA_FORKLOG=$CA/forks.tsv CA_SENSDUMP=$CA/sens.json \
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_JOBS=1 \
  CA_PAD_STALL_PS=10 nice -n 10 python3 $R/research/tools/corner_audit.py "$CA/seed1" --prefix bridge_i.udut. \
    --band 0.31 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$CA/rule_0.31" \
    > $CA/ca.txt 2>&1
  echo "exit $?" >> $CA/ca.txt; date +%s.%N > $CA/t1
  diff <(grep -v '^//' $CA/rule_0.31/sizes.vh) <(grep -v '^//' $IN/ca/rule_0.31/sizes.vh) > /dev/null && echo SIZES-SAME-AS-ROUND >> $CA/ca.txt
}
one r3 & one r4 & wait
