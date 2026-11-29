#!/bin/bash
#CLUSTER array=1-20 cores=2 mem=16G time=120
# corner_v10c (2026-11-29): the suite-wide static estimate of flow v14's sizing-rule change for corner_v10a's kernels
# (corner_v10b runs it for its own: research/tools/corner/rule_static_route.sh -- the flow's sizing rule, flow v13's
# environment, base / CA_CELL_BAND=m36 / CA_CHAIN_BAND_REL=0.02 / both, compared on the route's critical cycle at the
# flow column). Task = one kernel: its first judged route (lowest seed) in research/data/corner/specs_v10 rebuilt byte for
# byte and run at the flow column only (corner_routes.sh, as corner_v10a: P there must equal the flow's recorded P), then
# the four variants. corner_v10a measured these routes already and does not keep them (the farm sends no routes back).
# Text back in OUT: rows.tsv, pc/*.out, rebuild/*.rebuild.txt, rs.cmp and the variants' logs.
set -uo pipefail
KS=(binary_search branchloop brhash collatz collatz64 countloop digitdiv digitsum dot2 fill fir fold64 gather horner if_convert if_loop_1 if_loop_2 iir image_resize ipow)
K=${KS[$(( TASK - 1 ))]}
echo "corner_v10c kernel $K" > "$OUT/task.txt"
spec=$(ls research/data/corner/specs_v10/${K}_s*.spec | while read -r f; do [ "$(sed -n 's/^K=//p' "$f" | head -1)" = "$K" ] && echo "$f"; done | sed 's/.*_s\([0-9]*\)\.spec$/\1 &/' | sort -n | head -1 | cut -d' ' -f2)
[ -n "$spec" ] || { echo "no spec for $K" >> "$OUT/task.txt"; exit 0; }
root=$RUNS/cr; mkdir -p "$root" "$OUT/pc" "$OUT/rebuild"
echo "$spec" > "$root/list.txt"
BQ_FASM_REPORT=1 RB_SLOTS=1 RB_LOCKDIR=$RUNS/rbl research/tools/corner/corner_routes.sh "$root/list.txt" 0 "$root" worst \
  > "$root/worker.log" 2>&1 < /dev/null
cp "$root/rows_0.tsv" "$OUT/rows.tsv" 2>/dev/null; cp "$root"/pc/*.out "$OUT/pc/" 2>/dev/null; cp "$root"/bq/*.rebuild.txt "$OUT/rebuild/" 2>/dev/null
k=$(sed -n 's/^K=//p' "$spec" | head -1); s=$(sed -n 's/^SEED=//p' "$spec" | head -1)
[ -d "$root/pc/${k}_${s}_worst/eventgraph" ] && research/tools/corner/rule_static_route.sh "$spec" "$root/bq/hw/bq_${k}_$s" \
  "$root/pc/${k}_${s}_worst/xray.sdf" "$root/pc/${k}_${s}_worst/eventgraph" "$OUT/rs.cmp" > "$RUNS/rs.log" 2>&1
cp "$OUT/rs.cmp.work/"*.log "$OUT/" 2>/dev/null; rm -rf "$OUT/rs.cmp.work"
echo "done $spec" >> "$OUT/task.txt"
exit 0
