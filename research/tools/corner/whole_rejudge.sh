#!/usr/bin/env bash
# whole_rejudge.sh POINT_DIR VECFILE [FCLK_PS] -- re-judge one splitcorner.sh / bpcheck.sh point on the WHOLE netlist.
#
# Why: bench_gate.sh runs gen_bench.py benches through gsplit (cells/gls/ps/build_ps.sh: the clocked harness at the cycle
# level), which is faithful only where the harness meets its own 12 ns clock. At splitcorner's slow point (x 1.0, every
# arc at SLOW_MAX) it does not, and gsplit's verdict can differ from the whole netlist's: ipow s1 (research/tools/bp/
# README.md) and image_resize s1 under flow v26 (sc_v26s1: gsplit FAIL 0/2, a call "completed" at 258 cycles with
# hold_fallback; the whole netlist PASS 2/2 at 1730 cycles per call, arrays = the C's, at 12 and at 24 ns). A slow-point
# FAIL is a result only once this says so.
#
# POINT_DIR: a point's directory (OUTROOT/run/K_S/NAME, with env/ from bench_gate.sh and ../exp.txt, ../memexp.txt).
# VECFILE: the vectors splitcorner.sh gave bench_gate.sh (suite_one.sh's case block for K). Not env/ps_vec.hex: bench_gate.sh
# builds with no vector file, so that is gen_vectors.py's default set, not the kernel's.
# Compiles env/netlist_baked.v (not netlist_split.v) with env's monitors, runs it with bench_gate.sh's plusargs at
# FCLK_PS, and judges run.log with bench_gate.sh's own verdict code. Writes POINT_DIR/whole_FCLK/; prints the verdict
# line. Hours on a large kernel (the whole netlist is ~4x gsplit's wall).
# FCLK_PS (benchclk3, audit T273 B3-4): default the period bench_gate.sh ran this point's bench at (env/bench_sta.txt's
# BENCHSTA period_ps: cells/gls/ps/bench_sta.py at the point's corner; 12 ns only where every bench path meets it); a
# given FCLK_PS must be at least that (a longer bench clock only costs time; a shorter one mis-times the bench, which can
# flip a verdict: audit T273 B3-9). No bench_sta.txt in env/ (a point from before benchclk): refused, exit 2.
set -uo pipefail
P=$(cd "$1" && pwd); VEC=$(readlink -f "$2"); R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls
E=$P/env
[ -f "$E/netlist_baked.v" ] || { echo "whole_rejudge: no $E/netlist_baked.v"; exit 2; }
BP=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' "$E/bench_sta.txt" 2>/dev/null | tail -1)
[ -n "$BP" ] || { echo "whole_rejudge: no BENCHSTA period in $E/bench_sta.txt (the bench period of this point is not known)"; exit 2; }
F=${3:-$BP}
[ "$F" -ge "$BP" ] 2>/dev/null || { echo "whole_rejudge: FCLK_PS $F is shorter than the bench period $BP ps this point needs ($E/bench_sta.txt)"; exit 2; }
W=$P/whole_$F; mkdir -p "$W"; cd "$W"
[ -f "$VEC" ] || { echo "whole_rejudge: no vector file $2"; exit 2; }
MON=""; for f in mon_gen.v runt_mon.v; do [ -f "$E/$f" ] && MON="$MON $E/$f"; done
RT=""; [ -f "$E/runt_mon.v" ] && RT="+RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000"
ME=""; [ -f "$P/../memexp.txt" ] && ME=$P/../memexp.txt
# shellcheck disable=SC2086
"$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I"$E" -o run_whole.vvp \
    "$G/ps/tb_ps.v" "$E/netlist_baked.v" "$G/prims.v" "$G/ps/ps7_bench.v" $MON > build.log 2>&1 || { echo "whole_rejudge: compile failed ($W/build.log)"; exit 2; }
# shellcheck disable=SC2086
vvp run_whole.vvp +FCLK_PS=$F +MODE=1 +NRUNS=${GATE_NRUNS:-2} +VECFILE="$VEC" ${ME:+"+MEMDUMP=1"} +TBATCH=${GATE_TBATCH:-1200000} \
    +TEND=2000000000 ${GATE_PLUSARGS:-} $RT > run.log 2>&1
rm -f run_whole.vvp
# a run at another period (a +FCLK_PS in GATE_PLUSARGS loses: the first match wins) is a tool failure, as in bench_gate.sh
BADP=$(grep '^BENCHRES ' run.log | grep -vc " fclk_ps=$F " || true)
[ "${BADP:-0}" = 0 ] || { echo "whole_rejudge: $BADP BENCHRES line(s) not at FCLK_PS $F" | tee verdict.txt; exit 2; }
# bench_gate.sh's verdict, taken from its source (the heredoc after `python3 - "$EXP" run.log`)
sed -n '/^python3 - "\$EXP" run.log/,/^PY$/p' "$R/research/tools/eventgraph/bench_gate.sh" | sed '1,2d;$d' > verdict.py
python3 verdict.py "$P/../exp.txt" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$E/fid/equiv.txt" 2>/dev/null | head -1)" "$ME" "" \
    ${RT:+1 ""} | tail -n 1 | tee verdict.txt
