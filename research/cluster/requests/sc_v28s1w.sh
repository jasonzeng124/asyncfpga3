#!/bin/bash
#CLUSTER array=1-38 cores=2 mem=16G time=720
# sc_v28s1w (2026-12-12 by research): flow v28's 38 seed-1 routes (BOARD-QUEUE item 73's) at the SLOW point only, judged
# on the WHOLE netlist at a 24 ns bench clock (research/tools/corner/splitcorner.sh since 30210adbe8: a point at
# x >= 0.5 takes whole_rejudge.sh's verdict, gsplit's kept beside it). Why: audit T261 Q5 -- at x 1.0 gsplit's harness
# misses its own 12 ns setup; its three slow FAILs were the harness's (share_test_1 s1 traced), so its slow PASSes in
# sc_v28s1 are unverified as whole-netlist results (the audit re-judged memsum s1 and dot2 s1: PASS). This is the only
# slow-corner evidence item 73 has beyond gsplit. Body: sc_v28s1's, SC_POINTS = the slow point; specs now carry FASM.
# Sizing: cores 2; time 720 (the cap): sc_v28s1's tasks took a median 0.32 h, at most 2.9 h (video_filter, both points);
# the whole netlist is ~4x gsplit's wall (local share_test_1: 25 vs 10 min), so video_filter's slow point alone may take
# 6-8 h.
# LOCAL CHECK before filing (this body, list and specs at 30210adbe8, worktree /tmp/bot/wt_bq28, npnr_a18 8eb763d9512916cd):
#   TASK 25 (mul_example s1): rebuilt at sdf 58c1510d, trimmed fasm 6c42bae6 checked against the spec; slow = whole netlist
#   PASS 3/3, 564 cycles, EQUIVALENT, runts 0 (gsplit beside it: PASS 3/3, 1080 cycles); 11 min.
#   Before it (splitcorner.sh alone, research/data/corner/sc_wholeslow): share_test_1 s1 slow = whole PASS 1/1, gsplit FAIL 0/1.
# PREDICTION (written before filing):
#  (1) 38 / 38 rebuilt at their spec's sdf and trimmed fasm (no REBUILD-FAILED row).
#  (2) the slow point PASSES on the whole netlist, EQUIVALENT, on 38 / 38 (share_test_1 s1 included).
#  (3) runts 0 / 0 / 0 on all 38 (as gsplit's at the same point in sc_v28s1).
#  (4) gsplit's verdict beside it = sc_v28s1's slow verdict on every route (37 PASS, share_test_1 FAIL hold_fallback).
#  (5) every task inside 720 min, except perhaps video_filter s1 (its slow point on the whole netlist: not timed before).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 SC_POINTS="slow:1.0:0.854"; unset NEXTPNR_ASYNC_GRAPH   # every spec names its trimmed fasm: board_rebuild.sh checks it
grep -q "whole_rejudge.sh" research/tools/corner/splitcorner.sh || { echo "splitcorner.sh lacks the whole-netlist slow point" > "$OUT/rows.tsv"; exit 0; }
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_v28s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
for f in "$RUNS/sc"/run/*/slow/whole.out "$RUNS/sc"/run/*/slow/gate.out; do [ -f "$f" ] && cp "$f" "$OUT/slow_$(basename "$f")"; done
exit 0
