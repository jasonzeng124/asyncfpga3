#!/bin/bash
# T269 ecount: corner_audit report-only on one rebuilt route, exactly as research/data/divack/corners/run2.sh runs it
# (the flow's rule knobs from auto_size.sh rule() + CA_BENCHCAP=1, every arc at one corner, --no-size), but with the
# UNPATCHED corner_audit of research 4c3a1e07df (a private copy of /tmp/bot/w/research: the checkout stays untouched)
# and several guards.
# usage: ca_run.sh NAME SIZES_VH "CORNERS" "GUARDS"   GUARDS e.g. "1.0,1.0 0.772,1.155"   (CAP runs at once, default 2)
# route from /tmp/bot/t269/ecount/out/NAME (xray.sdf from the untrimmed route, the TRIMMED routed json, as the flow's
# trim-step rule reads them); outputs /tmp/bot/t269/ecount/ca/NAME/<corner>_<glo>_<ghi>/{report.txt,...} + .txt stdout
NAME=$1; Z=$2; CORNERS=${3:-fastmin meas slowmax}; GUARDS=${4:-1.0,1.0}
E=/tmp/bot/t269/ecount; CT=${CT:-$E/catree}; O=$E/${CAROOT:-ca}/$NAME; R=$E/out/$NAME
K=$(sed -n 's/^T269 [^ ]* [^ ]*; spec [^ ]*; K=\([^ ]*\) .*/\1/p' $E/logs/$NAME.log)
X=$R/xray.sdf; J=$R/${K}_bench_gen_routed.json
[ -f "$X" ] && [ -f "$J" ] && [ -f "$Z" ] || { echo "missing $X or $J or $Z"; exit 1; }
mkdir -p $O/ca/seed1/pnr; ln -sf $X $O/ca/seed1/pnr/soak_xray.sdf; ln -sf $J $O/ca/seed1/pnr/soak_routed.json
cp $Z $O/ca/seed1/pnr/sizes.vh
mkdir -p $E/tmp; export TMPDIR=$E/tmp
cd $CT
run() {
  local c=$1 g=$2 A
  case $c in fastmin) A="--fast-min";; meas) A="--band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305";;
    slowmax) A="--band 1 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1";; esac
  local D=$O/${c}_${g/,/_}
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_JOBS=1 \
    timeout 3600 python3 research/tools/corner_audit.py $O/ca/seed1 --prefix bridge_i.udut. $A --guard-lo ${g%,*} --guard-hi ${g#*,} \
      --no-size --out $D > $D.txt 2>&1
  echo "$NAME $c $g rc=$? $(date -u +%H:%M:%S)" >> $O/runs.txt
}
n=0
for c in $CORNERS; do for g in $GUARDS; do
  run $c $g & n=$((n + 1)); [ $((n % ${CAP:-2})) = 0 ] && wait
done; done; wait
