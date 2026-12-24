#!/usr/bin/env bash
# plant_sdf.sh A|B [py|cxx] -- rev2fix P1 / P4 on a planted SDF: ref341's tm_r1 xray SDF (research c2d4f478bc3) with ONE
# INTERCONNECT line (line 7936: an FF's Q -> a LUT input in umem_controller1_uport) made unreadable at FAST:
#   A: its FAST_MIN (both triples) and its FAST_MAX comment negative -> at FAST both signoff_min.sdf and the run's SDF
#      have the line unreadable (`\((\d+):` fails): P1's G-sdf row (2 lines), no twin miss (absent from both parses);
#   B: its FAST_MIN only -> unreadable at MIN only: G-sdf (1 line, signoff_min.sdf) and a twin miss (P4's X row).
# py: research's signoff_size.py at FAST through scratch/m5c/so_dump.py (ref341.sh's environment); cxx: rulec_size --signoff
# fast compat (BIN=..., TAG=...) with the Python's netsplit.json, then verdict.tsv / negative_sized / signoff.txt / every
# run's rows (cmp_runs.py) compared.  Out: runs/v341b/plant/P (P = A or B).
set -u
P=$1; what=${2:-both}
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/v341b/res; S=$N/scratch/m5c; O=$N/runs/v341b/plant/$P; REF=$N/runs/v341b/ref/tm_r1
B=${BIN:-$N/runs/v341b/npnr/xilinx/rulec/rulec_size}; tag=${TAG:-new}
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9 PYTHONDONTWRITEBYTECODE=1
if [ ! -s $O/route/pnr/soak_xray.sdf ]; then
  mkdir -p $O/route/pnr; ln -sfn $(readlink -f $REF/route/pnr/soak_routed.json) $O/route/pnr/soak_routed.json
  cp $REF/route/pnr/sizes.vh $O/route/pnr/sizes.vh
  if [ $P = A ]; then
    sed '7936s/(747:1274:1463) (747:1274:1463)) \/\* FAST_MAX 828 \*\//(-747:1274:1463) (-747:1274:1463)) \/* FAST_MAX -828 *\//' $REF/route/pnr/soak_xray.sdf > $O/route/pnr/soak_xray.sdf
  else
    sed '7936s/(747:1274:1463) (747:1274:1463)) \/\* FAST_MAX 828 \*\//(-747:1274:1463) (-747:1274:1463)) \/* FAST_MAX 828 *\//' $REF/route/pnr/soak_xray.sdf > $O/route/pnr/soak_xray.sdf
  fi
  echo "planted $P: $(diff $REF/route/pnr/soak_xray.sdf $O/route/pnr/soak_xray.sdf | grep '^>' | cut -c1-260)"
fi
if [ $what != cxx ]; then
  /usr/bin/time -f "py fast %e s wall %M KB" -o $O/time_py.txt env SO_R=$R SO_DUMP=$O/dump_fast CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 \
    BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 \
    BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 nice -n 10 taskset -c ${CPUS:-4,5} python3 $S/so_dump.py $O/route --corner fast \
    --prefix bridge_i.udut. --out $O/rule_fast > $O/ca_rule_fast.txt 2>&1; echo "python rc=$? $(cat $O/time_py.txt)"
fi
if [ $what != py ]; then
  X=$O/${tag}_fast; rm -rf $X; mkdir -p $X
  nice -n 10 taskset -c ${CPUS:-4,5} $B --signoff fast --xray $O/route/pnr/soak_xray.sdf --json $O/route/pnr/soak_routed.json \
    --sizes $O/route/pnr/sizes.vh --out $X --netsplit $O/rule_fast/netsplit.json --so-dump $X/dump --py-round --line-order cpython \
    --set-order cpython --route $O/route --prefix bridge_i.udut. --pad-stall 10 > $X.err 2>&1; echo "C++ ($tag) rc=$?"
  python3 $N/scratch/m5c2/cmp_runs.py $O/dump_fast $X/dump > $X.cmp; grep -E "^runs|RESULT" $X.cmp
  cmp -s $O/rule_fast/verdict.tsv $X/verdict.tsv && echo "verdict.tsv SAME" || { echo "verdict.tsv DIFFER:"; diff $O/rule_fast/verdict.tsv $X/verdict.tsv | cut -c1-240; }
  cmp -s $O/rule_fast/negative_sized.tsv $X/negative_sized.tsv && echo "negative_sized SAME" || { echo "negative_sized DIFFER:"; diff $O/rule_fast/negative_sized.tsv $X/negative_sized.tsv | cut -c1-240; }
  diff -q <(sed "s/ ([^)]*netsplit.json)//" $O/rule_fast/signoff.txt) <(sed "s/ ([^)]*netsplit.json)//" $X/signoff.txt) > /dev/null && echo "signoff.txt SAME (but the path)" || { echo "signoff.txt DIFFER"; cat $O/rule_fast/signoff.txt $X/signoff.txt | cut -c150-600; }
  echo "python's G / X rows: $(grep -E 'G-sdf|S-cut|X signoff twin' $O/rule_fast/verdict.tsv | cut -c1-200 | tr '\n' '|')"
fi
# the corner SDFs both sides wrote (regenerable; runs/v341b under ~2.5 GB), once compared
[ $what != py ] && rm -f $O/rule_fast/signoff_min.sdf $O/rule_fast/signoff_max.sdf $O/rule_fast/soak.sdf $O/${tag}_fast/signoff_min.sdf $O/${tag}_fast/signoff_max.sdf
exit 0
