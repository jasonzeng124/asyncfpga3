#!/usr/bin/env bash
# front_same.sh OUTROOT KERNEL... -- research/tools/dyn38/front.sh for Dynamatic built from the SAME input as ours when our frontend changed it (flow v19 / v20: unrolling and the predicated form, PROGRAM 2026-12-04 16:00 item 3, 2026-12-03 20:30 "the input is the same"): identical except that hw.mlir is NOT checked against the v16 headline record (it cannot match: the input changed); its md5 goes to OUTROOT/K/hw_mlir_md5.txt instead. The rest of the header is front.sh's:
# the part of Dynamatic's circuit that needs Dynamatic's own tools (dynamatic-opt), made
# exactly as research/tools/suite/dyn_all.sh makes it, for every kernel given, so a farm task (which may have no
# $HOME/dynamatic) can start from OUTROOT/K/:
#   1. dynamatic-opt: on-merges buffers, canonicalize / hoist, unit impl attrs, lower-handshake-to-hw (dyn_all.sh's
#      four calls); hw.mlir's md5 must equal research/data/suite/dynamatic/routed/K/hw_mlir_md5.txt (the circuit the
#      headline routed), else the kernel is refused;
#   2. research/tools/suite/dyn_export.py -> OUTROOT/K/v/;
#   3. the kernel's suite vectors (dyn_all.sh's choice: kernels/K/vec.hex, else research/data/suite/vec/K.hex; the
#      six original kernels' gate files) -> vec.src; dynamatic_est.py on them (it checks every result against the C)
#      -> est.txt; dyn_vsim.py (the exported Verilog zero-delay, results / arrays / cycles against the estimator) ->
#      vsim.txt, must be clean;
#   4. shape.txt: research/tools/dyn38/shape.py (channels, widths, memrefs, calls, longest call).
# Prints one line per kernel. Runs DYN38_J kernels at a time (default 4).
set -uo pipefail
OR=$1; shift; mkdir -p "$OR"; OR=$(cd "$OR" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd)   # tools and build/frontend of THIS tree
DYN=${DYN:-$HOME/dynamatic}; DOPT=$DYN/build/bin/dynamatic-opt
one() {
  local K=$1 W=$OR/$1 V
  rm -rf "$W"; mkdir -p "$W"
  local FX=$R/build/frontend/$K/comp/handshake_transformed.mlir
  [ -f "$FX" ] || { echo "$K | no fixture $FX"; return; }
  "$DOPT" "$FX" --handshake-set-buffering-properties=version=fpga20 \
      "--handshake-place-buffers=algorithm=on-merges timing-models=$DYN/data/components.json" > "$W/buffered.mlir" 2> "$W/dopt.err" \
    && "$DOPT" "$W/buffered.mlir" --handshake-canonicalize --handshake-hoist-ext-instances > "$W/export.mlir" 2>> "$W/dopt.err" \
    && "$DOPT" "$W/export.mlir" "--handshake-set-unit-impl-attr=timing-models=$DYN/data/components.json impl=flopoco" \
         > "$W/export_impl.mlir" 2>> "$W/dopt.err" \
    && "$DOPT" "$W/export_impl.mlir" --lower-handshake-to-hw > "$W/hw.mlir" 2>> "$W/dopt.err" \
    || { echo "$K | dynamatic-opt FAILED ($(tail -1 "$W/dopt.err" | cut -c1-100))"; return; }
  md5sum < "$W/hw.mlir" | cut -c1-32 > "$W/hw_mlir_md5.txt"   # front_same.sh: recorded, not checked (the input changed)
  python3 "$R/research/tools/suite/dyn_export.py" "$W/hw.mlir" "$W/v" > "$W/export.log" 2>&1 \
    || { echo "$K | export FAILED ($(tail -1 "$W/export.log" | cut -c1-140))"; return; }
  case $K in
    xorshift) V=research/data/eventgraph/gate/xor19.hex;; collatz) V=research/data/eventgraph/gate/col18.hex;;
    collatz64) V=research/data/eventgraph/gate/c6419.hex;; ipow) V=research/data/eventgraph/gate/ipow17.hex;;
    isprime) V=research/data/alltable/isp17.hex;; gcd) V=research/data/eventgraph/gate/gcd18.hex;;
    *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex;;
  esac
  echo "$V" > "$W/vec.src"; cp "$R/$V" "$W/vec.hex"
  ( cd "$R" && timeout 3600 python3 research/tools/suite/dynamatic_est.py "$K" "$V" ) > "$W/est.txt" 2>&1
  grep -q '^status: ok' "$W/est.txt" || { echo "$K | estimator: $(grep '^status' "$W/est.txt" | head -1)"; return; }
  timeout 3600 python3 "$R/research/tools/suite/dyn_vsim.py" "$W/v" "$K" "$W/est.txt" --buffered "$W/export.mlir" \
      --vectors "$R/$V" > "$W/vsim.txt" 2>&1 || { echo "$K | dyn_vsim FAILED: $(tail -1 "$W/vsim.txt" | cut -c1-120)"; return; }
  python3 "$R/research/tools/dyn38/shape.py" "$W" "$K" > "$W/shape.txt" 2>&1 || { echo "$K | shape.py FAILED: $(tail -1 "$W/shape.txt")"; return; }
  echo "$K | ok | $(tail -1 "$W/vsim.txt" | grep -oP '\d+ calls, \d+ differ') | $(cat "$W/shape.txt" | tr '\n' ' ')"
}
export -f one; export OR R DYN DOPT
printf '%s\n' "$@" | xargs -P "${DYN38_J:-4}" -I{} bash -c 'one {}'
