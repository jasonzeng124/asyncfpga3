#!/usr/bin/env bash
# s_neg_test.sh TREE ROUTE_DIR OUT FACTOR -- the NEGATIVE CONTROL on a real route: every wire from a RAM read pin into a
# latch (the load's word into its capture / L's latch) stretched x FACTOR in the prjxray SDF (stretch_do.py), nothing
# else.  The harness must FAIL the route: verdict NOT CLEAN with an S row below 0 (prints "NEG CAUGHT", exit 0);
# "NEG MISSED" (exit 1) if the route still reads CLEAN or no S row went negative.
set -uo pipefail
TREE=$1 RD=$2 OUT=$3 F=$4; H=$(cd "$(dirname "$0")" && pwd); . "$H/env.sh"; mkdir -p "$OUT.route/seed1/pnr"
cp "$RD"/seed1/pnr/{soak_routed.json,sizes.vh} "$OUT.route/seed1/pnr/"; cp "$RD/seed1/pnr/toolchain.txt" "$OUT.route/seed1/pnr/" 2>/dev/null
python3 "$H/stretch_do.py" "$RD/seed1/pnr/soak_xray.sdf" "$OUT.route/seed1/pnr/soak_xray.sdf" "$F" || { echo "NEG MISSED: nothing stretched"; exit 1; }
python3 "$TREE/research/tools/corner_audit.py" "$OUT.route/seed1" "${CA_ARGS[@]}" --out "$OUT" > "$OUT.txt" 2>&1 || { echo "NEG MISSED: corner_audit rc $?"; exit 1; }
v=$(head -1 "$OUT/verdict.tsv"); neg=$(grep -cP "^S\t-" "$OUT/negative_sized.tsv")
echo "  $v"; grep -P "^S\t" "$OUT/negative_sized.tsv" | cut -c1-140
rm -rf "$OUT.route"
case $v in *"NOT CLEAN"*) [ "$neg" -ge 1 ] && { echo "NEG CAUGHT"; exit 0; } ;; esac
echo "NEG MISSED"; exit 1
