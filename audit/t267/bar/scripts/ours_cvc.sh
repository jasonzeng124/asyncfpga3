#!/bin/bash
# ours_cvc.sh ENGINE RUNG META TBATCH_NS -- OSS CVC on our side's judged netlist ($OJ/RUNG_m0/meas/env/netlist_split.v):
#   cvch = research's committed prep (research/data/speed/cvc/scripts/cvc_prep.py, 29c8542ff9) on cells/gls;
#   cvcn = the CVC helper's uncommitted prep (snapshot /tmp/bot/t267/bar/snap_cvc/cvc_prep.py, localparams inlined).
# Compile once per (engine, rung) as cvc_gate.sh does; run with bench_gate.sh's plusargs; verdict by bench_gate.sh's own
# python (the committed verdict.py copy); compares the verdict line and the BENCHRES lines with the vvp judge's.
set -u
E=$1; r=$2; m=$3; tb=$4; K=${K:-lfsrfind}
OJ=${OJ:-/tmp/bot/t267/bar/ours/judge}; H=${H:-/tmp/bot/t267/bar/H}
CS=/tmp/bot/w/research/research/data/speed/cvc/scripts; CVC=$SHARED/research_tc/cvc_940440a4/cvc64
case $E in cvch) P=$CS/cvc_prep.py;; cvcn) P=/tmp/bot/t267/bar/snap_cvc/cvc_prep.py;; *) echo "ENGINE?"; exit 2;; esac
EV=$OJ/${r}_m0/meas/env; C=$OJ/${E}_$r
if [ ! -x "$C/cvcsim" ]; then
  mkdir -p "$C"; python3 -I "$P" "$H/cells/gls" "$EV/netlist_split.v" "$C" > "$C/prep.log" 2>&1 || { echo "prep failed"; exit 1; }
  ( cd "$C" && /usr/bin/time -f "%e wall %U user %S sys %M KB" -o compile.time "$CVC" +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC \
      +define+GLS_FID +define+CVC_NO_DSP_SPECIFY +define+CVC_NO_SDF +incdir+"$C"+ -o cvcsim tb_ps.v netlist_split.v prims.v ps7_bench.v \
      > compile.log 2>&1 )
  [ -x "$C/cvcsim" ] || { echo "CVC compile failed: $(tail -2 "$C/compile.log")"; exit 1; }
fi
pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"; ME=""
OO=${O:-/tmp/bot/t267/bar/ours/oe}; [ -s "$OO/memexp.txt" ] && { pa="+MEMDUMP=1 $pa"; ME=$OO/memexp.txt; }
O=$OJ/rerun/${E}_${r}_m$m; rm -rf "$O"; mkdir -p "$O"
( cd "$C" && /usr/bin/time -f "%e wall %U user %S sys %M KB" -o "$O/time.txt" ./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=2 \
    +VECFILE="$H/kernels/$K/vec.hex" +TBATCH=$tb +TEND=2000000000 $pa > "$O/run.log" 2>&1 )
( cd "$O" && python3 -I "$CS/verdict.py" "$OJ/../oe/exp.txt" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$EV/fid/equiv.txt" | head -1)" "$ME" "" > verdict.txt 2>&1 )
V=$OJ/${r}_m$m
ve=no; [ "$(head -1 "$O/verdict.txt")" = "$(head -1 "$V/verdict.txt")" ] && ve=yes
be=no; cmp -s <(grep '^BENCHRES' "$O/run.log") <(grep '^BENCHRES' "$V/meas/env/run.log") && be=yes
echo "$E $r m$m: $(head -1 "$O/verdict.txt" | cut -c1-70) | verdict = vvp: $ve, BENCHRES = vvp: $be | $(tail -1 "$O/time.txt")"
