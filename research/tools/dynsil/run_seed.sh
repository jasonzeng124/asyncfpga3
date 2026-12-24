#!/usr/bin/env bash
# run_seed.sh KERNEL SEED ROOT [WIDE_VECFILE CYCLES_LAW] -- one placer seed end to end: build.sh (export, wrapper, RTL
# check, route with --seed SEED --freq 250, bitstream), gls_build.sh (netlist from the bits, prjxray delays at the
# measured band, ANNOTATE gate), edge.sh on the kernel's suite vectors; with WIDE_VECFILE, also vecset.sh
# (DYNSIL_CYCLES_LAW=CYCLES_LAW) and edge.sh on that set. Everything under ROOT/KERNEL_sSEED/. Prints the edge rows.
set -euo pipefail
K=$1; S=$2; RT=$3; WV=${4:-}; LAW=${5:-}
D=$(cd "$(dirname "$0")" && pwd)
W=$RT/${K}_s$S
"$D/build.sh" "$K" "$W" "$S" > "$RT/${K}_s$S.build.log" 2>&1 || { echo "$K s$S: build FAILED"; tail -3 "$RT/${K}_s$S.build.log"; exit 1; }
"$D/gls_build.sh" "$W" "$W/gls" > "$RT/${K}_s$S.gls.log" 2>&1 || { echo "$K s$S: gls_build FAILED"; tail -3 "$RT/${K}_s$S.gls.log"; exit 1; }
"$D/edge.sh" "$W" "$W/edge_suite" "$W" > /dev/null 2>&1 || true
tail -1 "$W/edge_suite/edge.txt"
if [ -n "$WV" ]; then
  DYNSIL_CYCLES_LAW=$LAW "$D/vecset.sh" "$W" "$K" "$WV" "$W/wide" > "$W/wide.log" 2>&1 || { echo "$K s$S: vecset FAILED"; cat "$W/wide.log"; exit 1; }
  "$D/edge.sh" "$W" "$W/edge_wide" "$W/wide" > /dev/null 2>&1 || true
  tail -1 "$W/edge_wide/edge.txt"
fi
