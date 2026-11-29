#!/usr/bin/env bash
# margin_gate.sh STEP_HWDIR KERNEL VECFILE EXPFILE WORK [CORNER] -- the GLS judge (research/tools/eventgraph/bench_gate.sh,
# the bits decoded from the step's bitstream, every answer against EXPFILE from the C, runts reported) of one margin step
# at CORNER: meas (default: the board's measured band of 2026-11-29 -- LUT / routing / chains 0.2305, CARRY4 0.365,
# F7 0.32, FF / RAMB at 0.30 / 0.40 as item 50 measured) or min / worst / max. Prints bench_gate.sh's verdict line.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
HW=$(cd "$1" && pwd); K=$2; V=$(readlink -f "$3"); E=$(readlink -f "$4"); W=$5; C=${6:-meas}
mkdir -p "$W"
if [ "$C" = meas ]; then
  export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
  unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION
  "$R/research/tools/eventgraph/bench_gate.sh" "$HW" "${K}_bench_gen" "$W" "$V" "$E" env 2>&1 | tail -1
else
  "$R/research/tools/eventgraph/bench_gate.sh" "$HW" "${K}_bench_gen" "$W" "$V" "$E" "$C" 2>&1 | tail -1
fi
