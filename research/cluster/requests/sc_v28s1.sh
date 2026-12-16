#!/bin/bash
#CLUSTER array=1-38 cores=2 mem=16G time=480
# sc_v28s1 (2026-12-11 by research): the corner sanity check (research/tools/corner/splitcorner.sh, slow x 1.0 / lines
# 0.854 and fast x 0.046 / lines 0.0; PROGRAM 12-01: once per flow version on its seed-1 routes) on the flow v28
# candidate's 38 seed-1 routes (research/data/suite/board/sc_v28s1_list.txt -> research/data/suite/board/v28:
# suite_v27's routes, fold_v28a's for its 7 kernels). Every one differs from
# v26's (bd_c2n_split in every link), and none has run at the corners. Body: sc_v26s1's, the list changed.
# Sizing (owner 12-10 18:05): cores 2; time 480: sc_v26s1's 22 tasks took a median 0.34 h, at most 3.4 h (image_resize,
# its slow point).
# BQ_FASM_REPORT=1: every v28 spec's FASM is the placeholder; each task's rebuild reports the trimmed fasm md5, which
# research writes into the spec (mk_board_specs.py --fill) after checking the sdf.
# LOCAL CHECK before filing (this body + list + specs on 1d7ed47af4, worktree /tmp/bot/wt_bq28, npnr_a18 8eb763d9512916cd,
#   2026-12-11 19:58-20:08 UTC): TASK 24 memsum s1 (fold_v28a's searched route): rebuilt at the spec's sdf 0fa3b640,
#   trimmed fasm 4e3719fc (filled); PASS 5/5 at slow and at fast, EQUIVALENT, runts 0/0/0.
# PREDICTION (written before filing): 38 / 38 rebuilt to their spec's sdf; PASS at both points, EQUIVALENT, on all 38;
#   runts 0 / 0 / 0 on all but at most 2 memory routes (sc_xbs1's fast-point runts were capture-latch data bits).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: every listed spec's FASM is filled (ouredge38_u4's rebuilds); this only reports it
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_v28s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
