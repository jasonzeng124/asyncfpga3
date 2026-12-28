#!/usr/bin/env bash
# dyn_front.sh OUTROOT KERNEL... -- research/tools/dyn38/front.sh, COPIED for the predicated collatz sources of PROGRAM
# 2026-12-04 16:00 item 3 (collatz_x2 / collatz_x4: research/data/unroll_collatz/dyn/, reached as kernels/K by a local
# symlink in the worktree; build/frontend/K made by bdc/frontend.sh K, unchanged). Two changes, nothing else:
#   (a) the hw.mlir md5 RECORD CHECK IS SKIPPED: these kernels have no record in research/data/suite/dynamatic/routed/
#       (they were never part of the headline); the md5 is printed and written to OUTROOT/K/hw_mlir_md5.txt instead;
#   (b) the vectors: collatz_x2 / collatz_x4 take collatz's (research/data/eventgraph/gate/col18.hex); DYNU_VEC=PATH
#       (repo-relative) overrides the vector file for every kernel given (e.g. a second call set).
# The original header follows.
# front.sh OUTROOT KERNEL... -- the part of Dynamatic's circuit that needs Dynamatic's own tools (dynamatic-opt), made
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
R=$(cd "$(dirname "$0")/../../.." && pwd)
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
  local m; m=$(md5sum < "$W/hw.mlir" | cut -c1-32); echo "$m" > "$W/hw_mlir_md5.txt"   # (a): no record check
  python3 "$R/research/tools/suite/dyn_export.py" "$W/hw.mlir" "$W/v" > "$W/export.log" 2>&1 \
    || { echo "$K | export FAILED ($(tail -1 "$W/export.log" | cut -c1-140))"; return; }
  case $K in
    xorshift) V=research/data/eventgraph/gate/xor19.hex;; collatz) V=research/data/eventgraph/gate/col18.hex;;
    collatz64) V=research/data/eventgraph/gate/c6419.hex;; ipow) V=research/data/eventgraph/gate/ipow17.hex;;
    isprime) V=research/data/alltable/isp17.hex;; gcd) V=research/data/eventgraph/gate/gcd18.hex;;
    collatz_x2|collatz_x4) V=research/data/eventgraph/gate/col18.hex;;   # (b)
    *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex;;
  esac
  [ -n "${DYNU_VEC:-}" ] && V=$DYNU_VEC   # (b)
  echo "$V" > "$W/vec.src"; cp "$R/$V" "$W/vec.hex"
  ( cd "$R" && timeout 3600 python3 research/tools/suite/dynamatic_est.py "$K" "$V" ) > "$W/est.txt" 2>&1
  grep -q '^status: ok' "$W/est.txt" || { echo "$K | estimator: $(grep '^status' "$W/est.txt" | head -1)"; return; }
  timeout 3600 python3 "$R/research/tools/suite/dyn_vsim.py" "$W/v" "$K" "$W/est.txt" --buffered "$W/export.mlir" \
      --vectors "$R/$V" > "$W/vsim.txt" 2>&1 || { echo "$K | dyn_vsim FAILED: $(tail -1 "$W/vsim.txt" | cut -c1-120)"; return; }
  python3 "$R/research/tools/dyn38/shape.py" "$W" "$K" > "$W/shape.txt" 2>&1 || { echo "$K | shape.py FAILED: $(tail -1 "$W/shape.txt")"; return; }
  echo "$K | ok | hw.mlir md5 ${m:0:8} | $(tail -1 "$W/vsim.txt" | grep -oP '\d+ calls, \d+ differ') | $(cat "$W/shape.txt" | tr '\n' ' ')"
}
export -f one; export OR R DYN DOPT DYNU_VEC
printf '%s\n' "$@" | xargs -P "${DYN38_J:-4}" -I{} bash -c 'one {}'
