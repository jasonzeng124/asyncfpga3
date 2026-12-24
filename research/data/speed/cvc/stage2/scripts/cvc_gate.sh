#!/usr/bin/env bash
# cvc_gate.sh WORK VECFILE EXPFILE [OUT] -- run bench_gate.sh's simulation with OSS CVC instead of vvp, on a work dir
# bench_gate.sh / build_ps.sh left (WORK: netlist_split.v, fid/equiv.txt, and the monitors build_ps.sh generated:
# mon_gen.v (PS_MON_GEN), bundle_mon.v (PS_BUNDLE), runt_mon.v (PS_RUNTS), compiled in if present, in build_ps.sh's
# order). The same plusargs and verdict arguments as bench_gate.sh's vvp line: GATE_NRUNS, GATE_TBATCH, GATE_PLUSARGS,
# GATE_MEMEXP (+MEMDUMP=1, verdict arg 4), GATE_RUNTS / GATE_RUNTS_T / GATE_RUNTS_CLASSES (+RUNT_T1..3, verdict args
# 6/7; set GATE_RUNTS only if WORK has runt_mon.v -- checked). Writes OUT (default WORK/cvc): the rewritten sources
# (cvc_prep.py), cvcsim, run.log, runts.txt (GATE_RUNTS), and prints the verdict line computed by bench_gate.sh's own
# python (verdict.py, copied verbatim). CVC binary: $CVC.
set -euo pipefail
S=$(cd "$(dirname "$0")" && pwd); R=${R:-/tmp/bot/repo}; G=$R/cells/gls
W=$(cd "$1" && pwd); VEC=$(readlink -f "$2"); EXP=$(readlink -f "$3"); O=${4:-$W/cvc}; mkdir -p "$O"; O=$(cd "$O" && pwd)
CVC=${CVC:-${SHARED:?}/research_tc/cvc_940440a4/cvc64}   # cvc_check.sh it first
MON=""; for m in mon_gen.v bundle_mon.v runt_mon.v; do [ -f "$W/$m" ] && MON="$MON $W/$m"; done
if [ -n "${GATE_RUNTS:-}" ]; then
  [ -f "$W/runt_mon.v" ] || { echo "CVC GATE_RUNTS set but $W has no runt_mon.v"; exit 2; }
  IFS=, read -r RT1 RT2 RT3 <<< "${GATE_RUNTS_T:-150,500,1000}"
fi
mkdir -p "$O"; python3 -I "$S/cvc_prep.py" "$G" "$W/netlist_split.v" "$O" > "$O/prep.log"
cd "$O"
/usr/bin/time -v -o compile.time "$CVC" +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID \
    +define+CVC_NO_SDF +incdir+"$O"+ -o cvcsim tb_ps.v netlist_split.v prims.v ps7_bench.v $MON > compile.log 2>&1 || true
if grep -q 'ERROR' compile.log || [ ! -x cvcsim ]; then echo "CVC COMPILE FAILED ($O/compile.log)"; exit 1; fi
/usr/bin/time -v -o run.time ./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=${GATE_NRUNS:-2} +VECFILE="$VEC" ${GATE_MEMEXP:+"+MEMDUMP=1"} \
    +TBATCH=${GATE_TBATCH:-1200000} +TEND=2000000000 ${GATE_PLUSARGS:-} \
    ${GATE_RUNTS:+"+RUNT_T1=$RT1" "+RUNT_T2=$RT2" "+RUNT_T3=$RT3"} > run.log 2>&1 || true
python3 -I "$S/verdict.py" "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$W/fid/equiv.txt" | head -1)" "${GATE_MEMEXP:-}" "" \
    ${GATE_RUNTS:+"$GATE_RUNTS" "${GATE_RUNTS_CLASSES:-}"}
