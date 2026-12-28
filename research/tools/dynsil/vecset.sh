#!/usr/bin/env bash
# vecset.sh BUILD_DIR KERNEL VECFILE OUT -- another vector set on the SAME route and GLS image as BUILD_DIR (build.sh +
# gls_build.sh): OUT gets vec.hex, est.txt (research/tools/suite/dynamatic_est.py on VECFILE: the C checks every
# result, and its cycle counts are what judge.py compares), vsim.txt (research/tools/suite/dyn_vsim.py: the exported
# Verilog, zero-delay, on the same calls; must be clean), vec.exp (research/tools/dynsil/oracle.sh: the C), nwords, a
# zero-delay RTL run of the wrapper judged (rtl/judge.txt), and links to BUILD_DIR's gls/ and route/, so
# `sweep.sh OUT SWEEPDIR PERIOD...` runs the new calls on the routed GLS without rebuilding anything.
# DYNSIL_CYCLES_LAW=A (vectors outside the estimator's input domain: it applies gen_bench.py's masks, collatz's n to 16
# bits): no estimator / dyn_vsim run; OUT/est.txt is replaced by OUT/est_law containing "law:A" (judge.py: expected
# cycles = the C's result + A; collatz: A = 2, the estimator's own fit on the suite vectors).
set -euo pipefail
B=$(cd "$1" && pwd); K=$2; V=$(readlink -f "$3"); mkdir -p "$4"; W=$(cd "$4" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/tools/dynsil
cp "$V" "$W/vec.hex"; cp "$B/nwords" "$W/nwords"
ln -sfn "$B/gls" "$W/gls"; ln -sfn "$B/route" "$W/route"
if [ -n "${DYNSIL_CYCLES_LAW:-}" ]; then
  echo "law:$DYNSIL_CYCLES_LAW" > "$W/est_law"; EST="law:$DYNSIL_CYCLES_LAW"
  echo "no estimator run: expected cycles = C result + $DYNSIL_CYCLES_LAW" > "$W/vsim.txt"
else
  ( cd "$R" && python3 research/tools/suite/dynamatic_est.py "$K" "$V" ) > "$W/est.txt" 2>&1
  grep -q "^status: ok" "$W/est.txt" || { echo "estimator not ok: $(grep '^status' "$W/est.txt")"; exit 1; }
  python3 "$R/research/tools/suite/dyn_vsim.py" "$B/v" "$K" "$W/est.txt" --buffered "$B/export.mlir" --vectors "$V" \
      > "$W/vsim.txt" 2>&1 || { echo "dyn_vsim: $(tail -1 "$W/vsim.txt")"; exit 1; }
  EST=$W/est.txt
fi
"$D/oracle.sh" "$K" < "$W/vec.hex" > "$W/vec.exp"
mkdir -p "$W/rtl"
vvp -n "$B/rtl/sim" +FCLK_PS=10000 +NWORDS="$(cat "$W/nwords")" +VECFILE="$W/vec.hex" +TCALL=20000 > "$W/rtl/rtl.log" 2>&1 || true
python3 "$D/judge.py" "$W/rtl/rtl.log" "$W/vec.exp" "$EST" > "$W/rtl/judge.txt" || { cat "$W/rtl/judge.txt"; exit 1; }
echo "$(tail -1 "$W/vsim.txt" | cut -c1-80) | rtl: $(head -1 "$W/rtl/judge.txt")"
