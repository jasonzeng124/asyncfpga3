#!/bin/bash
# run.sh SIZERDIR_ROUND TREE OUT [prof|plain]: the rule at band 0.31 as size_step.sh runs it (CA_JOBS=2), on a copy of a round dir
P=$HOME/dev2/proj/afpga-npnr; D=$1; R=$2; O=$3; MODE=${4:-prof}
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
mkdir -p $O/ca/seed1/pnr
[ -f $O/xray.sdf ] || PYTHONPATH=$P/tc/x34/openxc7-src/prjxray python3 $R/cells/gls/fid/xray_delay.py --routed $D/routed.json --sdf $D/nextpnr.sdf --out $O/xray.sdf --arcs $O/arcs.tsv > $O/xray.log 2>&1
ln -sf $O/xray.sdf $O/ca/seed1/pnr/soak_xray.sdf; ln -sf $D/routed.json $O/ca/seed1/pnr/soak_routed.json; cp $D/sizes.vh $O/ca/seed1/pnr/sizes.vh
W=""; [ $MODE = prof ] && W="$P/scratch/mprof/fprof.py $O/prof"
rm -rf $O/prof $O/rule_0.31
env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=2 \
  /usr/bin/time -f "%e s wall %U user %S sys" -o $O/time.txt nice -n 10 python3 $W $R/research/tools/corner_audit.py $O/ca/seed1 --prefix bridge_i.udut. \
  --band 0.31 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $O/rule_0.31 > $O/ca.txt 2>&1
echo "rc=$? $(cat $O/time.txt)"
