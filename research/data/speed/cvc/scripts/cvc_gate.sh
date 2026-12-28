#!/usr/bin/env bash
# cvc_gate.sh WORK VECFILE EXPFILE [OUT] -- run bench_gate.sh's simulation with OSS CVC instead of vvp, on a work dir
# bench_gate.sh / build_ps.sh left (WORK/env: netlist_split.v, fid/equiv.txt). Same plusargs as bench_gate.sh's vvp
# line (GATE_NRUNS, GATE_TBATCH, GATE_PLUSARGS; not GATE_MEMEXP / GATE_RUNTS / PS_MON_GEN monitors: untested).
# Writes OUT (default WORK/cvc): the rewritten sources (cvc_prep.py), cvcsim, run.log, and prints the verdict line
# computed by bench_gate.sh's own python (verdict.py, copied verbatim). CVC binary: $CVC.
set -euo pipefail
S=$(cd "$(dirname "$0")" && pwd); R=${R:-/tmp/bot/repo}; G=$R/cells/gls
W=$(cd "$1" && pwd); VEC=$(readlink -f "$2"); EXP=$(readlink -f "$3"); O=${4:-$W/cvc}
CVC=${CVC:-/tmp/bot/speed/cvc/cvc_sr/build64/cvc64}
mkdir -p "$O"; python3 -I "$S/cvc_prep.py" "$G" "$W/netlist_split.v" "$O" > "$O/prep.log"
cd "$O"
/usr/bin/time -v -o compile.time "$CVC" +large +suppress_warns+531+ +define+GLS_TRANSPORT_IC +define+GLS_FID \
    +define+CVC_NO_DSP_SPECIFY +define+CVC_NO_SDF +incdir+"$O"+ -o cvcsim tb_ps.v netlist_split.v prims.v ps7_bench.v > compile.log 2>&1
if grep -q 'ERROR' compile.log || [ ! -x cvcsim ]; then echo "CVC COMPILE FAILED ($O/compile.log)"; exit 1; fi
/usr/bin/time -v -o run.time ./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=${GATE_NRUNS:-2} +VECFILE="$VEC" +TBATCH=${GATE_TBATCH:-1200000} \
    +TEND=2000000000 ${GATE_PLUSARGS:-} > run.log 2>&1 || true
python3 -I "$S/verdict.py" "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' "$W/fid/equiv.txt" | head -1)" "" ""
