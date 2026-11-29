#!/bin/bash
#CLUSTER array=1-20 cores=2 mem=16G time=240
# corner_v10b (2026-11-29): the corner restatement of flow v10's headline, our side, on the farm (owner, PROGRAM.md "Resumed",
# item 1: "restate the headline with both sides at the same corner"; method and corners in
# research/data/corner/README.md). Task = one kernel: every judged rule-CLEAN route of it in research/data/corner/specs_v10
# (one board_rebuild.sh spec per route), rebuilt byte for byte (the sdf must equal the spec's; where the spec has no judged
# fasm md5 it is reported, BQ_FASM_REPORT=1, and the route counts only if P at the flow column equals the P the flow
# recorded), then P -- the timed event graph's period, as lane2_run.sh measures it -- at worst (the flow's column), slowmax
# (every arc at SLOW_MAX) and meas (the board's measured band of 2026-11-29), by research/tools/corner/corner_routes.sh,
# the same script as the local run (/tmp/bot/cr, which covers seed 1 of every kernel first: overlapping routes must agree
# to the ps). branchloop / brhash, whose headline figure is a fit of call latency on trip count, again with VEC=all.
# Why the farm: locally ~13 min per route per worker at 4 workers, 6-8 h for the 122 routes. Text back in OUT:
# rows.tsv (corner_routes.sh rows: K seed recorded-P worst= slowmax= meas=), pc/*.out, rebuild/*.rebuild.txt, fit/...,
# and rs.cmp (amended 07:1x, before submission): rule_static_route.sh's four sizing-rule variants on the first route.
set -uo pipefail
KS=(isprime iterative_sqrt lfsrfind loop_path memsum mul_example nested_loop quadrec share_test_1 share_test_2 single_loop sqrtsub sumi3_mem test_stdint twoloops varshift vector_rescale video_filter while_loop_3 xorshift)
K=${KS[$(( TASK - 1 ))]}
echo "corner_v10b kernel $K" > "$OUT/task.txt"
mkdir -p "$OUT/pc" "$OUT/rebuild" "$RUNS/cr"
run() {  # run SPEC ROOT OUTSUB [VEC=all]: one route through corner_routes.sh, its text results copied to OUT/OUTSUB
  local spec=$1 root=$2 sub=$3; mkdir -p "$root" "$OUT/$sub/pc" "$OUT/$sub/rebuild"
  echo "$spec" > "$root/list.txt"
  BQ_FASM_REPORT=1 RB_SLOTS=1 RB_LOCKDIR=$RUNS/rbl ${4:+env $4} research/tools/corner/corner_routes.sh "$root/list.txt" 0 \
    "$root" worst slowmax meas >> "$root/worker.log" 2>&1 < /dev/null
  cp "$root/rows_0.tsv" "$OUT/$sub/rows.tsv" 2>/dev/null; cp "$root"/pc/*.out "$OUT/$sub/pc/" 2>/dev/null
  cp "$root"/bq/*.rebuild.txt "$OUT/$sub/rebuild/" 2>/dev/null
  grep -hE 'Killed|Unable to open input file' "$root"/pc/*.run.log >> "$OUT/$sub/kills.txt" 2>/dev/null
  # (amended 07:1x, before submission) on the kernel's first route, the four sizing-rule variants against its critical
  # cycle at the flow column (research/tools/corner/rule_static_route.sh): the suite-wide static estimate for flow v14
  if [ -z "${4:-}" ] && [ ! -s "$OUT/rs.cmp" ]; then
    local k s; k=$(sed -n 's/^K=//p' "$spec" | head -1); s=$(sed -n 's/^SEED=//p' "$spec" | head -1)
    [ -d "$root/pc/${k}_${s}_worst/eventgraph" ] && research/tools/corner/rule_static_route.sh "$spec" "$root/bq/hw/bq_${k}_$s" \
      "$root/pc/${k}_${s}_worst/xray.sdf" "$root/pc/${k}_${s}_worst/eventgraph" "$OUT/rs.cmp" > "$RUNS/rs.log" 2>&1
    cp "$OUT/rs.cmp.work/"*.log "$OUT/" 2>/dev/null; rm -rf "$OUT/rs.cmp.work"
  fi
  rm -rf "$root"/bq/hw/* "$root"/pc/*/ 2>/dev/null
}
for spec in research/data/corner/specs_v10/${K}_s*.spec; do
  [ "$(sed -n 's/^K=//p' "$spec" | head -1)" = "$K" ] || continue
  run "$spec" "$RUNS/cr" .
  case $K in branchloop|brhash) run "$spec" "$RUNS/fit" fit VEC=all;; esac
done
echo "done $(grep -c . "$OUT/rows.tsv" 2>/dev/null) routes" >> "$OUT/task.txt"
exit 0
