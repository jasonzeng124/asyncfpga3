#!/usr/bin/env bash
# auto_rewrites.sh IN.mlir OUT.mlir [--bdc BDCDIR]
# Every loop-test rewrite formal has as a PASS, applied to any kernel, each kept only when Lean proves it:
#   1. plain_pass.py  (pre_dec, plain form: `i + 1 < n` -> `i < n - 1`; PlainPass certificate, Lean)
#   2. plain_route_pass.py (2026-11-29: the same move when the bound reaches the test through routing -- the guard's
#      cond_br, the header's mux, if / else branches; PlainRoutePass certificate, Lean; one loop test per run,
#      repeated while it proves, at most 4 runs)
#   3. plain_const_pass.py (2026-11-29: the same move against a constant bound, `ult(i + 1, c)` -> `ult(i, c - 1)`, the
#      counter narrower than the test so it never wraps; ConstPass certificate, Lean)
#   4. eq2_pass.py    (the test on the update -> the test on the value; scripts of proved local steps, Lean)
# Structure only: no kernel names, no file hashes. OUT = IN where nothing is proved. Exit 0 always on a clean run;
# the log line per pass says PROVED / refused / no match. Needs formal/setup.sh (Lean; the checked modules import
# no Mathlib).
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
IN=$1; OUT=$2; shift 2
MID=$(mktemp --suffix=.mlir); MID2=$(mktemp --suffix=.mlir)
python3 "$HERE/plain_pass.py" "$IN" "$MID" "$@" | tail -1
for i in 1 2 3 4; do
  python3 "$HERE/plain_route_pass.py" "$MID" "$MID2" "$@" | tail -1; rc=${PIPESTATUS[0]}
  [ "$rc" = 0 ] || break
  cp "$MID2" "$MID"
done
python3 "$HERE/plain_const_pass.py" "$MID" "$MID2" "$@" | tail -1; [ "${PIPESTATUS[0]}" = 0 ] && cp "$MID2" "$MID"
python3 "$HERE/eq2_pass.py" "$MID" "$OUT" "$@" | tail -1
rm -f "$MID" "$MID2"
