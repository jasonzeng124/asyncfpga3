#!/bin/bash
# run_env.sh DIR NETLIST [extra .v ...] -- compile DIR/NETLIST as cells/gls/ps/build_ps.sh does (fid models, transport
# ICBUFs, the bench host, the extra files: runt_mon.v, ...) and run bench_gate.sh's vvp line with vvp -v (event counts)
# under /usr/bin/time -v.  Env: VEC (vector file, relative to the repo; default collatz's col18.hex), MEMEXP=1 (adds
# +MEMDUMP=1), PLUS (more plusargs).  Writes DIR/run.log, DIR/time.log, DIR/wall.txt (compile_s, vvp_s).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
D=$1; N=$2; shift 2
G=$R/cells/gls; PS=$G/ps
VEC=$R/${VEC:-research/data/eventgraph/gate/col18.hex}
cd "$D"
# bench_gate.sh's vvp line runs the bench at bench_sta.py's period (bench_sta.txt in its env), not a fixed 12 ns
# (benchclk3, audit T273 B3-4): a DIR without one is refused, as its bench period is not known
BP=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' bench_sta.txt 2>/dev/null | tail -1)
[ -n "$BP" ] || { echo "run_env: no BENCHSTA period in $D/bench_sta.txt (the bench period of this env is not known)"; exit 2; }
t0=$(date +%s.%N)
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o run_baked.vvp "$PS/tb_ps.v" "$N" "$G/prims.v" "$PS/ps7_bench.v" "$@" 2>&1 | grep -v 'procedural continuous' > compile.log
t1=$(date +%s.%N)
/usr/bin/time -v vvp -v run_baked.vvp +FCLK_PS=$BP +MODE=1 +NRUNS=2 +VECFILE="$VEC" ${MEMEXP:+"+MEMDUMP=1"} ${PLUS:-} +TBATCH=1200000 +TEND=2000000000 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 > run.log 2> time.log
t2=$(date +%s.%N)
echo "compile_s $(echo "$t1 - $t0" | bc) vvp_s $(echo "$t2 - $t1" | bc)" > wall.txt
rm -f run_baked.vvp
