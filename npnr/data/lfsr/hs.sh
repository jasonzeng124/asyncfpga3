#!/usr/bin/env bash
# hs.sh RPID SEED... -- lfsr helper: the tie's dependence on CPython's string hash.  research's signoff_size.py at SLOW on
# the replayed round's route (rp/RPID/ref/route, as size_step.sh runs it) with PYTHONHASHSEED=SEED, and rulec_size's
# compat semantics with --hash-seed SEED (the C++ emulation of that set order); prints the tied link's two lines.
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/lfsr/res; O=$N/runs/lfsr/rp/$1; shift; d=$O/ref; B=$N/runs/m11/npnr/xilinx/rulec/rulec_size
. ~/.venvs/afpga/bin/activate
while IFS= read -r kv; do case $kv in NEXTPNR_*|TC=*|XRAY_DB=*|SZ_*|PYTHONPATH=*) ;; *=*) export "$kv";; esac; done < $N/runs/lfsr/keep/env_it1.txt
export PYTHONDONTWRITEBYTECODE=1
pick() { grep -E 'TRUERESULT_24_(UACK|SDELAY) ' $1 | awk '{print $2, $3}' | sed 's/BD_SZ_BRIDGE_I_UDUT_ULINK_N_TRUERESULT_24_//' | tr '\n' ' '; }
run() { local s=$1 X=$O/hs_py_$1; rm -rf $X
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=$s CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 \
    BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 nice -n 10 taskset -c ${CPUS:-6,7} python3 $R/research/tools/signoff_size.py $d/route --corner slow \
    --prefix bridge_i.udut. --out $X > $X.txt 2>&1
  Y=$O/hs_cx_$s; rm -rf $Y; mkdir -p $Y
  nice -n 10 taskset -c ${CPUS:-6,7} $B --signoff slow --xray $d/route/pnr/soak_xray.sdf --json $d/route/pnr/soak_routed.json --sizes $d/route/pnr/sizes.vh \
    --out $Y --netsplit $X/netsplit.json --py-round --line-order cpython --set-order cpython --hash-seed $s --route $d/route --prefix bridge_i.udut. --pad-stall 10 > $Y.err 2>&1
  echo "PYTHONHASHSEED=$s: python $(pick $X/sizes.vh)| compat --hash-seed $s $(pick $Y/sizes.vh)| lines.tsv $(cmp -s $X/lines.tsv $Y/lines.tsv && echo SAME || echo DIFFER) sizes $(diff -q <(grep define $X/sizes.vh) <(grep define $Y/sizes.vh) > /dev/null && echo SAME || echo DIFFER)"; }
for s in "$@"; do run $s & [ $(jobs -r | wc -l) -ge 2 ] && wait -n; done; wait
