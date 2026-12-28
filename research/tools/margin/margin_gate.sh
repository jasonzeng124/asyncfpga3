#!/usr/bin/env bash
# margin_gate.sh STEP_HWDIR KERNEL VECFILE EXPFILE WORK [CORNER] -- the GLS judge (research/tools/eventgraph/bench_gate.sh,
# the bits decoded from the step's bitstream, every answer against EXPFILE from the C, runts reported) of one margin step
# at CORNER. A batch not done within GATE_TBATCH ns is a HANG: default 60000 here (60 us) so a step that breaks the
# loop is reported in minutes, not after bench_gate.sh's 1.2 ms of simulated time. A batch is GATE_NRUNS (2) runs of
# one call: set GATE_TBATCH above twice the longest call plus margin (collatz: ~9 us a batch; collatz64: ~41 us --
# 1678 host cycles at 12 ns, twice -- so 60 us there), or a correct step is flagged HANG. CORNER: meas (default: the board's measured band of 2026-11-29 -- LUT / routing / chains 0.2305, CARRY4 0.365,
# F7 0.32, FF / RAMB at 0.30 / 0.40 as item 50 measured), smax (that path with every arc at SLOW_MAX) or min / worst / max. Prints bench_gate.sh's verdict line.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
HW=$(cd "$1" && pwd); K=$2; V=$(readlink -f "$3"); E=$(readlink -f "$4"); W=$5; C=${6:-meas}
mkdir -p "$W"
if [ "$C" = meas ] || [ "$C" = smax ]; then
  export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
  # smax: the same band path at prjxray's SLOW_MAX for every arc (band 1.0 = slow_max, cells/gls/gen.py), for the headline's
  # SLOW_MAX column (PROGRAM 2026-12-03 20:30); Dynamatic's side sets the same numbers (research/tools/dyn38 DYNSIL_BAND*)
  [ "$C" = smax ] && export GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0
  unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION
  GATE_TBATCH=${GATE_TBATCH:-60000} "$R/research/tools/eventgraph/bench_gate.sh" "$HW" "${K}_bench_gen" "$W" "$V" "$E" env 2>&1 | tail -1
else
  "$R/research/tools/eventgraph/bench_gate.sh" "$HW" "${K}_bench_gen" "$W" "$V" "$E" "$C" 2>&1 | tail -1
fi
