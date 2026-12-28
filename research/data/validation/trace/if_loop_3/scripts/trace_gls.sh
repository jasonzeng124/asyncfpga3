#!/usr/bin/env bash
# trace_gls.sh HWDIR WORK VEC... -- the GLS judge's run of one bench route at the `meas` corner, exactly as
# research/tools/margin/margin_gate.sh + research/tools/eventgraph/bench_gate.sh set it up (bits-decoded netlist, prjxray
# SDF at the measured band: LUT/routing/chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40, RAMB 0.30; fid model;
# ps7_bench.v FIXED mode, +FCLK_PS=12000, 2 runs per call), plus gen_trace_mon.py's edge logger (PS_MON_GEN), and the
# annotate check (gate.vvp must print ANNOTATE_DONE, no SDF warning / error) as bench_gate.sh GATE_ANNOTATE=1 runs it.
# Then one vvp per VEC (in parallel, at most TRACE_J at once): WORK/run_<name>/{run.log,trace.txt}.
set -euo pipefail
HW=$(cd "$1" && pwd); mkdir -p "$2"; W=$(cd "$2" && pwd); shift 2
VECS=(); for v in "$@"; do VECS+=("$(readlink -f "$v")"); done   # resolved before any cd
R=${VT_REPO:-/tmp/bot/vtrace/wt}; G=$R/cells/gls; S=$(cd "$(dirname "$0")" && pwd)   # VT_REPO: a worktree of the repo
D=${TRACE_D:-if_loop_3_bench_gen}   # the bench design (K_bench_gen)
TC=${TC:?}; PX=$TC/openxc7-src/prjxray
XS=$W/xray.sdf
. "$G/ps/gls_cache.sh"
[ -f "$XS" ] || gls_xray_sdf "$HW" "$D" "$XS" "$W/xray.log"
export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION
export PS_MON_GEN=$S/gen_trace_mon.py
C=$W/env
if [ ! -f "$C/run_baked.vvp" ]; then
  "$R/research/tools/compile_slot.sh" "$G/ps/build_ps.sh" "$HW" "$C" "" bit > "$W/env.build.log" 2>&1
fi
cd "$C"
if [ ! -f annotate.log ]; then
  J=$HW/${D}_routed.json
  GSPLIT_NETLIST=netlist.v python3 "$G/ps/gsplit.py" . "$J" netlist_split_annot.v $(ls runt_mon.v mon_gen.v bundle_mon.v 2>/dev/null) > /dev/null 2>&1 \
    && python3 "$G/ps/gsplit_sdf.py" annot.sdf netlist_split_annot.v annot_split.sdf > /dev/null && mv annot.sdf annot_full.sdf && cp annot_split.sdf annot.sdf
  "$R/research/tools/compile_slot.sh" iverilog -gspecify -I. -o gate.vvp "$G/tb_gate.v" netlist_split_annot.v "$G/prims.v" "$G/ps/$PS_HOST" > gate_build.log 2>&1 || true
  vvp gate.vvp > annotate.log 2>&1 || true
  [ -f annot_full.sdf ] && mv annot_full.sdf annot.sdf
  rm -f gate.vvp
fi
echo "annotate $(grep -q ANNOTATE_DONE annotate.log && echo DONE || echo MISSING) sdf-warn/err $(grep -ciE 'SDF (WARNING|ERROR)' annotate.log || true)" | tee "$W/annotate.txt"
echo "equiv: $(grep -o 'VERDICT: [A-Z_ ]*' fid/equiv.txt | head -1)" | tee -a "$W/annotate.txt"
run() {   # run VEC
  local v=$1 n; n=$(basename "$v" .hex); mkdir -p "$W/run_$n"
  ( cd "$C" && vvp run_baked.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=${GATE_NRUNS:-2} +VECFILE="$v" +TBATCH=${GATE_TBATCH:-200000} \
      +TEND=2000000000 +TRACEFILE="$W/run_$n/trace.txt" ${TRACE_MEMDUMP:+"+MEMDUMP=1"} ${TRACE_PLUS:-} > "$W/run_$n/run.log" 2>&1 ) || true
  echo "$n: $(grep -c '^BENCHRES' "$W/run_$n/run.log") BENCHRES line(s), $(wc -l < "$W/run_$n/trace.txt") trace lines"
}
P=()
for v in "${VECS[@]}"; do
  while [ "$(jobs -rp | wc -l)" -ge "${TRACE_J:-4}" ]; do sleep 5; done
  run "$v" & P+=($!)
done
wait
