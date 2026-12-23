#!/usr/bin/env bash
# ref_hold.sh ROUTED_JSON SDF OUTDIR -- research's hold measurement on one route, as holdcensus2/tools/run_ours.sh runs it:
# xray_delay.py (ec1908c88c + the 9 dynsta patches, XRAY_DB_ORDER=1) -> clock_crpr.py -> hold_fast.py --crpr, U = 0.
# Calculator tree: runs/hold/ref (git archive ec1908c88c + research/data/static/patches/dynsta/*.patch).
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; A=$D/runs/hold/ref; J=$(readlink -f "$1"); S=$(readlink -f "$2"); O=$3; mkdir -p "$O"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONPATH=$D/tc/a21/openxc7-src/prjxray XRAY_DB_ORDER=1
md5sum "$J" "$S" > "$O/inputs.md5"
nice -n 10 python3 $A/cells/gls/fid/xray_delay.py --routed "$J" --sdf "$S" --out "$O/xray.sdf" --arcs "$O/arcs.tsv" > "$O/xray.log" 2>&1 || { echo "xray_delay FAILED: $(tail -1 $O/xray.log)"; exit 1; }
nice -n 10 python3 $A/research/tools/static/clock_crpr.py "$J" --out "$O/crpr.json" --arcs "$O/arcs.tsv" > "$O/crpr.log" 2>&1 || echo "clock_crpr FAILED: $(tail -1 $O/crpr.log)"
C=(); [ -s "$O/crpr.json" ] && C=(--crpr "$O/crpr.json")
nice -n 10 python3 $A/research/tools/static/hold_fast.py "$O/xray.sdf" --arcs "$O/arcs.tsv" "${C[@]}" --uncertainty 0 --json "$O/hold.json" --worst 10 > "$O/hold.txt" 2>&1 || echo "hold_fast FAILED: $(tail -1 $O/hold.txt)"
grep -E "exact|verdict" "$O/hold.txt" | head -3
