#!/bin/bash
#CLUSTER array=1-35 cores=3 mem=16G time=300
# sm_v29s1 (2026-12-14 by research): the per-storage bundling monitor (research/tools/regionmon/gen_stage_mon.py via
# stagemon_routes.sh: the first stage of every bd_link / bd_pipe, request / data / enable at the pins where they land)
# on the flow v29 candidate composition's 35 seed-1 routes (research/data/tripfuse/v29s1_all_list.txt), at bench_gate.sh's
# max / min / worst, with the monitor's controls (the region's request before its line and halfway along it).
# Why: audit T264 Q2 -- a board item on =3 routes needs a bundling check at every storage stage; regionmon saw 224 of 422
# region-fed stages, and a half-length region line passes every results check.
# Time 300: the start test's task took ~15 min (image_resize s1: rebuild ~6, the 3 corners side by side ~8); sc_v29s1's
# tasks (rebuild + 2 corners + a 4x whole-netlist rejudge) took at most ~3600 s so far, sc_v28s1's 10341 s.
# LOCAL CHECK before filing (worktree /tmp/bot/bq/wt/sm at 6dd32053e0 + this commit's research/tools/regionmon and the
#   filled spec, npnr_a18 8eb763d9512916cd, 2026-12-14 03:12-03:37 UTC): TASK 14's spec, image_resize s1 (=3, memory
#   oracle): rebuilt at sdf 06665ac9 / trimmed fasm 0ad235ea (= bp_v29s1's); 44 stages (10 REGION), 20 controls; bench
#   PASS 2/2 at max / min / worst; least clmin 7422 / 2906 / 3873, holdmin 2092 / 772 / 1106 ps; late / open stages
#   0 / 0, 0 / 0, 4 / 1 (latest +469 / +7 ps); `either` LATE 10/10 at each corner (research/data/tripfuse/stagemon/).
# PREDICTION (written before filing): 35 / 35 rebuilt to their spec's sdf and trimmed fasm; the bench PASS at all 3
#   corners on all 35; `either` LATE on >= 90 % of REGION stages (a region whose data settles before its own join cannot
#   show it: v28 collatz s1 38 / 41); the latch's own conditions hold everywhere: clmin > 0 and holdmin > 0 on every stage of every route at every corner; open (a bit changing after its
#   latch's enable rose) 0 at max and min on every stage of at least 33 of 35 routes, <= 50 ps wherever > 0; late
#   (against the controller's request pin, the strictest view) > 0 on some REGION stage even at max (v28 collatz s1
#   already has it: n91__0 / n91__1 to +603 ps at max, open 0).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18; unset NEXTPNR_ASYNC_GRAPH
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/tripfuse/v29s1_all_list.txt)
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
