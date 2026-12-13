#!/bin/bash
# run_mon.sh ENV_DIR OUT [VEC] -- audit T262 Q3: one GLS run of an env built by bench_gate.sh (its netlist_split.v and
# runt_mon.v if present), compiled as build_ps.sh compiles it, plus the audit's steer_mon.v; plusargs as bench_gate.sh.
# TBATCH (env, ns per batch before HANG, default bench_gate.sh's 1200000): shorter for a control that hangs.
E=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); VEC=${3:-/tmp/bot/t262q3/gls/short.hex}; cd "$E" || exit 1
T=$(dirname $(readlink -f $0)); G=${RSB:-/tmp/bot/rsb}/cells/gls
MON=""; for f in mon_gen.v runt_mon.v; do [ -f "$E/$f" ] && MON="$MON $E/$f"; done
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I"$E" -o $O/run.vvp $G/ps/tb_ps.v "$E/netlist_split.v" $G/prims.v $G/ps/ps7_bench.v $MON $T/steer_mon.v > $O/build.log 2>&1 || { echo COMPILE-FAIL; tail -3 $O/build.log; exit 2; }
vvp $O/run.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=${TBATCH:-1200000} +TEND=2000000000 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 > $O/run.log 2>&1
rm -f $O/run.vvp
python3 $T/sm_sum.py $O/run.log
