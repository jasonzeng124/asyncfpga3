#!/bin/bash
#CLUSTER array=1-21 cores=2 mem=16G time=240
# sc_v26s1 (2026-12-10 by research): the corner sanity check (research/tools/corner/splitcorner.sh, slow x 1.0 / lines
# 0.854 and fast x 0.046 / lines 0.0; PROGRAM 12-01: once per flow version on its seed-1 routes) on flow v26's 21 seed-1
# routes whose sdf differs from v25's (research/data/suite/board/sc_v26s1_list.txt, from ouredge38_v26a's list). The
# other seed-1 routes are v25's byte for byte (checked by sc_v22s1 / sc_v24s1 / sc_xbs1). Body: sc_u4s5's, the list changed.
# Sizing (owner 12-10 18:05): cores 2, time 240: sc_v22s1's 70 tasks took a median 0.26 h, p90 0.93 h, max 2.55 h.
# BQ_FASM_REPORT=1: most of these specs' FASM is still the placeholder (ouredge38_v26a reports it); the sdf check stands.
# LOCAL CHECK before filing (this body at deefbc06df + the list, worktree /tmp/bot/wt_oe26, npnr_a18 8eb763d9512916cd,
#   2026-12-10 19:24-19:40 UTC): TASK 5 fold64 s1 (seed 2001, the gate's re-place) PASS 10/10 at both points, EQUIVALENT,
#   runts 0/0/0; TASK 11 ipow s1 PASS 17/17 at both points, EQUIVALENT, runts 0/0/0.
# PREDICTION: PASS at both points, EQUIVALENT, on all 21; runts 0/0/0 on all but at most 2 memory routes (sc_xbs1's
#   test_memory_7 fast-point runts were on capture-latch data bits).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: every listed spec's FASM is filled (ouredge38_u4's rebuilds); this only reports it
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_v26s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
