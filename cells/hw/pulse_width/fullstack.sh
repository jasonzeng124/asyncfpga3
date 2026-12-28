#!/usr/bin/env bash
# The full stack on one pulse_top build, before any board run (carry_ring/fullstack.sh's steps 1-3):
#   1. xray_delay.py: prjxray (FAST_MIN : SLOW_MIN : SLOW_MAX) SDF of the route
#   2. fasm2net.py --bit: the netlist the BOARD runs, decoded from the .bit, with that SDF re-keyed onto it
#   3. fasm_equiv.py: decoded netlist vs routed JSON (must be EQUIVALENT)
# (every cell's arms, generator, return chain, DUT and T-FF are then exercised on the decoded netlist by
#  pulse_gls.py: both rings of all 128 cells run, and the LONG group's pulses reach every kind's flop)
#
#   cells/hw/pulse_width/fullstack.sh BUILDDIR
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
CELLS=$(cd "$HERE/../.." && pwd)
H=$(cd "$1" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
export PYTHONPATH="$TC/openxc7-src/prjxray:$TC/openxc7/lib/python${PYTHONPATH:+:$PYTHONPATH}"
export XRAY_DB=${XRAY_DB:-$HOME/dev2/lib/xray/prjxray-db/zynq7}
T=pulse_top

echo "== xray_delay =="
set +e
python3 "$CELLS/gls/fid/xray_delay.py" --routed "$H/${T}_routed.json" --sdf "$H/$T.sdf" \
    --out "$H/xray.sdf" --arcs "$H/xray_arcs.tsv" > "$H/xray.log" 2>&1
rc=$?
set -e
tail -1 "$H/xray.log"
awk -F'\t' 'NR>1{print $11}' "$H/xray_arcs.tsv" | sort | uniq -c | tr '\n' ' '; echo
if [ $rc != 0 ]; then
    awk -F'\t' 'NR>1 && $11!="ok" && $11!="nosink"' "$H/xray_arcs.tsv" > "$H/xray_unresolved.tsv"
    echo "xray_delay rc $rc; unresolved arcs: $(grep -c . "$H/xray_unresolved.tsv" || true) (xray_unresolved.tsv)"
fi

echo "== fasm2net (from the .bit) =="
python3 "$CELLS/gls/fid/fasm2net.py" --bit "$H/$T.bit" --out "$H/fid" \
    --names "$H/${T}_routed.json" --sdf "$H/xray.sdf" > "$H/fasm2net.log" 2>&1
grep -E "^cells:" "$H/fasm2net.log"
echo "== fasm_equiv =="
python3 "$CELLS/gls/fid/fasm_equiv.py" "$H/${T}_routed.json" "$H/fid/fasm_routed.json" \
    "$H/fid/routes.tsv" "$H/fid/stubs.tsv" --out "$H/equiv.txt" --max 3 | grep -E "^[0-9]\.|VERDICT"
grep -q "VERDICT: EQUIVALENT" "$H/equiv.txt" || { echo "NOT EQUIVALENT"; exit 1; }
echo "fullstack.sh PASS"
