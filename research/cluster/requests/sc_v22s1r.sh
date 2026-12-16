#!/bin/bash
#CLUSTER array=1-18 cores=2 mem=12G time=480
# sc_v22s1r (FILED 2026-12-07 by research): the resume of sc_v22s1 (the corner sanity check on flow v22's seed-1 routes plus
# the arbiter tree's 8). sc_v22s1 was submitted at c38f7a24c8, before bqfill_v22's md5s were in the specs, so 17 of its 70
# routes were refused at the rebuild ("trimmed fasm X, not 00000000": the placeholder) and got no run; sobel s1 (its task
# 63) carries the same placeholder. Every one of the 18 is filled now (53a1a8222d and before), and the 17 refusals each
# reported the same trimmed fasm as bqfill_v22's independent rebuild (17 / 17). List: research/data/suite/board/sc_v22s1r_list.txt
# (the tree's 7 not yet run, the 11 v22 kernels other than fir). The body is sc_v22s1's with the list changed; nothing else.
# Local check before filing (this file, a worktree at 53a1a8222d (+ this file and its list), 2026-12-07 05:4x-06:0x UTC): task 1 = the tree's matrix_power s1, slow
#   PASS 1/1 / fast PASS 1/1, EQUIVALENT, no runt; task 9 = v22's mul_example s1, slow PASS 3/3 / fast PASS 3/3, EQUIVALENT, no runt.
# PREDICTION (sc_v22s1's own, which these 18 complete): every route PASS at both points. sc_v22s1 so far: 52 / 52 PASS at
# slow and fast, EQUIVALENT, runts 0 / 0 / 0 on all 104 runs.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: a v22 spec bqfill_v22 has not filled yet rebuilds on its sdf alone
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_v22s1r_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
