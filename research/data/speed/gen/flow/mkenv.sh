#!/usr/bin/env bash
# mkenv.sh HWDIR DESIGN WORK COL -- bench_gate.sh's build half, verbatim in effect (xray SDF via gls_cache.sh, the COL
# case for draw:K / worst / max / min, PS_RUNTS under GATE_RUNTS, build_ps.sh ... bit), into WORK/<COL>, keeping
# run_baked.vvp; the vvp command bench_gate.sh would run is written to WORK/<COL>/vvp_cmd.txt (VEC/EXP/NRUNS/MEMEXP
# substituted by the caller).  R = the repo worktree to use (default /tmp/bot/speed/gen/wt2).  HWDIR must be writable
# (gls_cache.sh caches there): pass a copy.
set -euo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); COL=$4
R=${R:-/tmp/bot/speed/gen/wt2}; G=$R/cells/gls
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray
XS=$W/xray.sdf
. "$G/ps/gls_cache.sh"
[ -f "$XS" ] || gls_xray_sdf "$HW" "$D" "$XS" "$W/xray.log"
export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
case $COL in
  max) export GLS_SDF_FIELD=max;; min) export GLS_SDF_FIELD=min;;
  worst) python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' 0.21 "$W/chains.band" > /dev/null
         export GLS_SDF_FIELD=band GLS_SDF_BAND=0.288 GLS_SDF_BAND_CELL=CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1 \
                GLS_SDF_BAND_INST=@$W/chains.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=1;;
  draw:*) K=${COL#draw:}; DC=${DRAW_CARRY:-0.20,1.0}
         read XC XR XK <<< "$(python3 -c "import random; r=random.Random(7919*$K+17); a=r.uniform(.20,.31); b=r.uniform(.20,.31); u=r.random(); lo,hi=$DC; print(*['%.4f'%v for v in (a, b, lo+u*(hi-lo))])")"
         echo "draw $K chains $XC rest $XR carry/f7f8/ff $XK region 0.02 wire 0.126 seed $K${DRAW_CARRY:+ carry-range $DC}" > "$W/draw_$K.txt"
         python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' $XC "$W/chains_$K.band" > /dev/null
         export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$XK,SELMUX2_1=$XK,SLICE_FFX=$XK,RAMB18E1_RAMB18E1=$XK \
                GLS_SDF_BAND_INST=@$W/chains_$K.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K;;
  env) [ -n "${GLS_SDF_FIELD:-}" ] || { echo "COL env: export GLS_SDF_FIELD first"; exit 2; };;
  *) echo "COL?"; exit 2;;
esac
CD=${COL/:/_}
[ -n "${GATE_RUNTS:-}" ] && export PS_RUNTS=1
"$R/research/tools/compile_slot.sh" "$G/ps/build_ps.sh" "$HW" "$W/$CD" "" bit > "$W/$CD.build.log" 2>&1
echo "vvp run_baked.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=\${GATE_NRUNS:-2} +VECFILE=\$VEC \${GATE_MEMEXP:+\"+MEMDUMP=1\"} +TBATCH=\${GATE_TBATCH:-1200000} +TEND=2000000000 \${GATE_PLUSARGS:-} \${GATE_RUNTS:+\"+RUNT_T1=150\" \"+RUNT_T2=500\" \"+RUNT_T3=1000\"}" > "$W/$CD/vvp_cmd.txt"
echo "built $W/$CD"
