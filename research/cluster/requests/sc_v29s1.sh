#!/bin/bash
#CLUSTER array=1-32 cores=2 mem=16G time=520
# sc_v29s1 (2026-12-14 by research): the corner sanity check (research/tools/corner/splitcorner.sh, slow x 1.0 / lines
# 0.854 and fast x 0.046 / lines 0.0; PROGRAM 12-01: once per flow version on its seed-1 routes) on the flow v29
# candidate composition's 32 seed-1 routes not yet checked (research/data/tripfuse/v29s1_list.txt: board_comp's 8 own
# routes, board_cutall's 24 arm + cut routes; item 74's collatz / collatz64 / sqrtsub s1 are the same sdfs, checked).
# Body: sc_v28s1's, the list changed.  Time 520: sc_v28s1's 38 tasks took at most 10341 s.
# BQ_FASM_REPORT=1: the specs' FASM is the placeholder; each rebuild reports the trimmed fasm md5 (filled after the sdf check).
# LOCAL CHECK before filing (this body + list + specs at b35df0a155, worktree /tmp/bot/bq/wt/sc29, npnr_a18
#   8eb763d9512916cd, JOBS=2, 2026-12-14 01:18-01:35 UTC): TASK 3 countloop s1 (x4, =3, search-phase BDC_FORK_OUT_LINK):
#   rebuilt at the spec's sdf 254909f6, trimmed fasm e4aa7797 (tfedge_comp3's start test rebuilt the same fasm); the two
#   points' GLS running at filing.
# PREDICTION (written before filing): 32 / 32 rebuilt to their spec's sdf; PASS at both points, EQUIVALENT, on all 32;
#   runts 0 / 0 / 0 on all but at most 2 memory routes (as sc_v28s1).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: every listed spec's FASM is filled (ouredge38_u4's rebuilds); this only reports it
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/tripfuse/v29s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
