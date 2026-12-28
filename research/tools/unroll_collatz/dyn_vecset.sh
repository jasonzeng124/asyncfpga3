#!/usr/bin/env bash
# dyn_vecset.sh BUILD_DIR FRONT_K_DIR KERNEL OUT -- research/tools/dynsil/vecset.sh's idea for research/tools/dyn38/
# build38.sh routes: another call set on the SAME route and GLS image as BUILD_DIR, so research/tools/dyn38/edge38.sh
# OUT OUT/edge finds the edge on those calls without rebuilding anything.
#   FRONT_K_DIR: research/tools/unroll_collatz/dyn_front.sh's output for KERNEL on the new vectors (DYNU_VEC=...):
#     est.txt (the estimator on them; the C checks every result), vsim.txt (dyn_vsim clean), vec.hex. Its hw.mlir md5
#     must equal BUILD_DIR's front (the same circuit), else refused.
#   OUT gets exp38.py's files (vec.hex, vec.exp from the C, tcall.hex, nwords, memgeo, mem/), est.txt / vsim.txt /
#     vec.src from FRONT_K_DIR, and links to BUILD_DIR's route/, gls/, host/, v/, export.mlir; then a zero-delay RTL run
#     of BUILD_DIR's rtl/sim on the new calls judged by judge38.py (must PASS).
set -euo pipefail
B=$(cd "$1" && pwd); FK=$(cd "$2" && pwd); K=$3; mkdir -p "$4"; W=$(cd "$4" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/tools/dyn38
cmp -s <(cat "$B"/v/*.v) <(cat "$FK"/v/*.v) || { echo "$K: FRONT_K_DIR's export differs from BUILD_DIR's: not the same circuit"; exit 1; }
for f in est.txt vsim.txt vec.src; do cp "$FK/$f" "$W/$f"; done
grep -q '^status: ok' "$W/est.txt" || { echo "$K: estimator not ok"; exit 1; }
python3 "$D/exp38.py" "$FK" "$K" "$W" > "$W/exp.log" 2>&1 || { echo "$K: exp38 FAILED: $(tail -1 "$W/exp.log")"; exit 1; }
for l in route gls host v export.mlir toolchain.txt; do ln -sfn "$B/$l" "$W/$l"; done
mkdir -p "$W/rtl/memout"
NW=$(cat "$W/nwords"); TCMAX=$(python3 -c "print(max(int(x, 16) for x in open('$W/tcall.hex').read().split()))")
vvp -n "$B/rtl/sim" +FCLK_PS=10000 +NWORDS="$NW" +VECFILE="$W/vec.hex" +TCFILE="$W/tcall.hex" +TCALL="$TCMAX" \
    +MEMDIR="$W/mem" +MEMOUT="$W/rtl/memout" > "$W/rtl/rtl.log" 2>&1 || true
python3 "$D/judge38.py" "$W/rtl/rtl.log" "$W" "$W/est.txt" --memout "$W/rtl/memout" > "$W/rtl/judge.txt" \
    || { echo "$K: RTL check FAILED"; head -5 "$W/rtl/judge.txt"; exit 1; }
rm -rf "$W/rtl/memout"
echo "$K $(basename "$B") on $(cat "$W/vec.src"): $(head -1 "$W/exp.log") | rtl: $(head -1 "$W/rtl/judge.txt")"
