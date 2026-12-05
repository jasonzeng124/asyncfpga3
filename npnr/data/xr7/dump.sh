#!/bin/bash
# dump.sh ROUND: regenerate the round's xray.sdf (size_step deletes it) and dump the base run's read sets + forks' changed
# pins at 0.31 (wt/xr7, CA_DUMP_RS) -> xr7/ROUND.pkl; the round's parsed graph -> xr7/ROUND.edges.pkl
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch; D=$S/tl/sizer/$1; O=$S/xr7; . ~/.venvs/afpga/bin/activate
tc=$P/tc/x34; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
C=$O/in_$1/seed1/pnr; mkdir -p $C
PYTHONPATH=$tc/openxc7-src/prjxray python3 $P/wt/xr7/cells/gls/fid/xray_delay.py --routed $D/routed.json --sdf $D/nextpnr.sdf \
  --out $C/soak_xray.sdf --arcs $O/arcs_$1.tsv > $O/xray_$1.log 2>&1 || { echo "xray_delay FAILED $1"; exit 1; }
ln -sf $D/routed.json $C/soak_routed.json; cp $D/sizes.vh $C/sizes.vh
CA_DUMP_RS=$O/$1.pkl BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1 \
  nice -n 10 python3 $P/wt/xr7/research/tools/corner_audit.py $O/in_$1/seed1 --prefix bridge_i.udut. --band 0.31 \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/rule_$1 > $O/ca_$1.txt 2>&1
ls -la $O/$1.pkl
