#!/bin/bash
#CLUSTER array=1-38 cores=3 mem=16G time=300
# sm_v28s1 (2026-12-14 by research): the CONTROL for sm_v29s1 -- the same per-storage bundling monitor (gen_stage_mon.py
# via stagemon_routes.sh, max / min / worst, controls on) on flow v28's 38 seed-1 routes (BOARD-QUEUE item 73's specs,
# research/data/tripfuse/v28s1_list.txt). Why: whether v29's late region stages at worst (if any) are new with trip
# fusion, or already on the routes item 73 would put on the board. Body: sm_v29s1's, the list changed.
# Time 300: as sm_v29s1 (the start tests' tasks took ~15 min).
# LOCAL CHECK before filing (same worktree and tools as sm_v29s1, npnr_a18 8eb763d9512916cd): TASK 4's spec, v28
#   collatz s1: rebuilt at its spec's sdf 2327b33f, trimmed fasm cd53f613; first run found the half-line control's
#   abort on a 1-element line (uselect10), fixed in this commit; rerun: 55 stages (41 REGION), 81 controls, bench
#   PASS 17/17 at max / min / worst; clmin >= 5854 / 2044 / 2729, holdmin >= 2175 / 769 / 1154 ps; open 0 at all 3;
#   late on 2 / 2 / 6 REGION stages (to +603 / +271 / +413 ps); `either` LATE 38 / 41.
# PREDICTION (written before filing): 38 / 38 rebuilt to their spec's sdf and trimmed fasm; the bench PASS at all 3
#   corners on all 38; clmin > 0 and holdmin > 0 on every stage of every route at every corner; `either` LATE on >= 90 % of
#   REGION stages; worst: late > 0 on a REGION stage of at least 3 routes (fusion regions exist in v28 too: BDC_OP_FUSION),
#   i.e. not new with v29.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/tripfuse/v28s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/regionmon/stagemon_routes.sh "$L" $TASK "$RUNS/sm" > "$OUT/stagemon.log" 2>&1
cat "$RUNS/sm"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sm"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
for d in "$RUNS/sm"/run/*/; do
  for c in max min worst; do
    cp "$d/$c/sum_$c.txt" "$d/$c/gen_$c.txt" "$OUT/" 2>/dev/null
    grep -h '^STAGEMON \(LATE\|OPEN\)' "$d/$c/env/$c/run.log" 2>/dev/null | head -400 > "$OUT/lateopen_$c.txt"
    grep -h '// .*bits: ' "$d/$c/env/$c/mon_gen.v" 2>/dev/null > "$OUT/bits_$c.txt"
  done
done
exit 0
