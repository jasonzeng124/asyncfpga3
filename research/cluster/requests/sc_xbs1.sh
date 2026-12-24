#!/bin/bash
#CLUSTER array=1-15 cores=2 mem=16G time=480
# sc_xbs1 (FILED 2026-12-08 by research): the corner sanity check (research/tools/corner/splitcorner.sh, slow x 1.0 / lines
# 0.854 and fast x 0.046 / lines 0.0) on the cross-block memory-order token's 15 seed-1 routes (BDC_MEM_XBLOCK, on by
# default since 2d1b88e2a7; research/data/suite/board/xblock, every spec's fasm filled by bqfill_xb), before their board
# item, as sc_v22s1 / sc_v24s1 before items 68 / 69. The body is sc_v24s1's with the list changed and 16 GB.
# Local check before filing: TASK=15 (wrap_if s1) in a worktree at 70516ba35d + this file and its list, 09:34 UTC:
#   board_rebuild OK -- sdf 0b26a8a8, trimmed fasm eb957566 (the spec's both); the two points run on here.
# PREDICTION: PASS at both points, EQUIVALENT, runts 0 / 0 / 0 on all 15 (every seed-1 route of v22 and v24 passed both).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: every spec's FASM is filled (bqfill_xb); this only reports it
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_xbs1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
