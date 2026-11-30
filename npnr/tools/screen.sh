#!/usr/bin/env bash
# screen.sh VARIANT KERNEL SEED NAME [VAR=VALUE ...] -- a quick screen: nextpnr (tc/VARIANT) alone on a saved
# pre-placement netlist (runs/pnrin/<K>_s<SEED>/, the flow's own RLOC-stamped json and xdc), with the flow's command
# line and the given environment, then the cycle-time model's period of the route (npnr/tools/model_p.py: the
# template's graph with nextpnr's routed delays in the judge's units; +1.9 % on binary_search s1's own route).
# SCREEN_SEED=n places with placer seed n instead of SEED (same netlist).  NOT a result: no trims, no GLS.  Work files: runs/screen/NAME.  Prints: NAME model-P nextpnr's own estimates.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr
V=$1; K=$2; S=$3; NAME=$4; shift 4
IN=$D/runs/pnrin/${K}_s$S; O=$D/runs/screen/$NAME; mkdir -p "$O"
TPL=$D/runs/tmpl/${K}_s$S.tsv; NODES=$D/runs/base/pc/${K}_s${S}_worst/eventgraph/nodes.tsv
[ -f "$NODES" ] || NODES=$D/runs/base/pc/${K}_worst/eventgraph/nodes.tsv
for kv in "$@"; do export "$kv"; done
T=$D/tc/$V/openxc7
nice -n 10 timeout 1800 "$T/bin/nextpnr-xilinx" --chipdb "$T/xc7z010clg400.bin" --xdc "$IN/${K}_bench_gen.xdc" \
  --ignore-loops --seed "${SCREEN_SEED:-$S}" --freq 83 --timing-allow-fail --json "$IN/${K}_bench_gen.json" \
  --write "$O/routed.json" --sdf "$O/route.sdf" > "$O/pnr.log" 2>&1 || { echo "$NAME: nextpnr FAILED"; exit 1; }
M=$(python3 $D/repo/npnr/tools/model_p.py "$TPL" "$O/route.sdf" 0.645 128 "$NODES")
echo "$NAME $M | $(grep -a 'after placement\|after routing\|async-refine: done' "$O/pnr.log" | sed 's/.*async-[a-z]*: //' | cut -c1-60 | tr '\n' '|')"
