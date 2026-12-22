#!/bin/bash
# ours_vvp.sh ENGINE RUNG META TBATCH_NS [FROM TO] -- our side (lfsrfind s1), on the netlist a kept judge simulated
# (ours_judge.sh, $OJ/RUNG_m0/meas/env):
#   ENGINE vvp: a vvp image of build_ps.sh's compile line + scripts/zz_tdump.v (built once per rung, dump.vvp);
#   ENGINE gen / genF: ours_gen.sh's binary (merged / -faithful).
# Without FROM/TO: the plain run (timed) -> $OJ/rerun/E_RUNG_mMETA/run.log, compared with the judge's run.log.
# With FROM TO (ps): the net trace of tb_ps.dut (depth 1) over [FROM, TO] -> $OJ/traces/E_RUNG_mMETA_FROM_TO/.
set -u
E=$1; r=$2; m=$3; tb=$4; A=${5:-}; Z=${6:-}; K=${K:-lfsrfind}
OJ=${OJ:-/tmp/bot/t267/bar/ours/judge}; H=${H:-/tmp/bot/t267/bar/H}; GLS=$H/cells/gls; PS=$GLS/ps
SD=$(cd "$(dirname "$0")" && pwd)
EV=$OJ/${r}_m0/meas/env
if [ "$E" = vvp ] && [ ! -f "$EV/dump.vvp" ]; then
  ( cd "$EV" && /usr/bin/time -f "%e wall %U user %M KB" -o dump.build.time iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$GLS" -I. \
      -o dump.vvp "$PS/tb_ps.v" netlist_split.v "$GLS/prims.v" "$PS/ps7_bench.v" "$SD/zz_tdump.v" 2>&1 | grep -v 'procedural continuous' )
fi
pa=""; [ "$m" = 0 ] || pa="+META_SEED=$m"
O=${O:-/tmp/bot/t267/bar/ours/oe}; [ -s "$O/memexp.txt" ] && pa="+MEMDUMP=1 $pa"
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$H/kernels/$K/vec.hex +TBATCH=$tb +TEND=2000000000 $pa"
if [ -n "$A" ]; then O=$OJ/traces/${E}_${r}_m${m}_${A}_${Z}; else O=$OJ/rerun/${E}_${r}_m$m; fi
rm -rf "$O"; mkdir -p "$O"; cd "$O"
TF="%e wall %U user %S sys %M KB"
case $E in
  vvp) if [ -n "$A" ]; then /usr/bin/time -f "$TF" -o time.txt vvp -n "$EV/dump.vvp" $PA +TD_FROM=$A +TD_TO=$Z > run.log 2>&1
       else /usr/bin/time -f "$TF" -o time.txt vvp -n "$EV/dump.vvp" $PA > run.log 2>&1; fi;;
  gen|genF) X=""; [ "$E" = genF ] && X=-faithful; BN=$OJ/bin_$r
       if [ -n "$A" ]; then
         GENSIM_BENCH_SRC=$PS/ps7_bench.v GENSIM_TB_SRC=$PS/tb_ps.v /usr/bin/time -f "$TF" -o time.txt "$BN/gensim" -d "$BN/delays.bin" $X \
           $(echo "$PA" | sed "s/+TEND=[0-9]*/+TEND=$(( Z / 1000 + 2 ))/") -trace gen.trace -trace-from "$A" -trace-end "$Z" > run.log 2>&1
       else
         GENSIM_BENCH_SRC=$PS/ps7_bench.v GENSIM_TB_SRC=$PS/tb_ps.v /usr/bin/time -f "$TF" -o time.txt "$BN/gensim" -d "$BN/delays.bin" $X $PA > run.log 2>&1
       fi;;
esac
eq=""
if [ -z "$A" ]; then
  if cmp -s <(grep -v '^gensim: ' run.log) <(grep -v '^gensim: ' "$OJ/${r}_m$m/meas/env/run.log"); then eq="run.log = judge's"; else eq="run.log DIFFERS from judge's"; fi
fi
echo "$E $r m$m ${A:+[$A,$Z]}: $(tail -1 time.txt) $eq -> $O"
