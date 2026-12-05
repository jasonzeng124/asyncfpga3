#!/bin/bash
# gls.sh RUNGHW WORK -- the board's measured-band GLS of one rung, as research/tools/corner/measband.sh runs it:
# research/tools/margin/margin_gate.sh at `meas` (LUT / routing / chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40,
# RAMB18 0.30, no scatter), collatz's vectors and oracle from research/tools/suite/suite_one.sh's case block (as
# board_suite.sh: col18.hex, the C through kernel_oracle.sh). GATE_TBATCH: measband's 1.2 ms unless set (a passing
# run's verdict and cycles do not depend on it; a hang is called after it). OE_VEC: another vector file (the oracle is
# still the C). Prints margin_gate's verdict line, also into WORK/verdict.txt.
set -uo pipefail
H=$(readlink -f "$1"); W=$2; K=${KE_K:-collatz}
R=$(cd "$(dirname "$0")/../../.." && pwd)
export TC=${OE_TC:-$SHARED/research_tc/npnr_a13}   # the a13 binary that routed flow v16 (not the shell TC)
mkdir -p "$W"; W=$(cd "$W" && pwd)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=""; OR=""; eval "$CASE"
V=${OE_VEC:-$V}   # another vector file (repo-relative), the oracle unchanged: the C gives its expected values
( cd "$R" && $OR < "$V" ) > "$W/exp.txt" 2> "$W/oracle.err" &&
  [ "$(grep -c . "$W/exp.txt")" = "$(grep -c . "$R/$V")" ] || { echo "NO-ORACLE" | tee "$W/verdict.txt"; exit 1; }
v=$(GATE_TBATCH=${GATE_TBATCH:-1200000} "$R/research/tools/margin/margin_gate.sh" "$H" "$K" "$R/$V" "$W/exp.txt" "$W/meas" meas < /dev/null 2>&1)
echo "$v" | tail -1 | tee "$W/verdict.txt"
