#!/bin/bash
#CLUSTER array=1-70 cores=2 mem=12G time=480
# sc_v22s1 (FILED 2026-12-07 by research): the owner's corner sanity check (PROGRAM.md 2026-12-01, "once per flow version,
# on its seed-1 routes"; not a gate) on flow v22's 62 seed-1 suite routes plus the arbiter tree's 8 (tree_cov's seed 1),
# one route per task, list research/data/suite/board/sc_v22s1_list.txt: v20's spec for the 49 kernels v22 leaves alone,
# research/data/suite/board/v22 for the 13 it changes, research/data/suite/board/tree for the tree. Last run on flow v16
# (sc_v16s1, 57 / 57 PASS at both points); since then the sizing moved inside nextpnr (v18), counted loops unroll (v19),
# data-dependent loops predicate (v20), memory loops unroll and bank (v22), and N-way ports take an arbiter tree -- none
# of which this check has seen. Body: sc_v16s1's, except TC = npnr_a18 (the binary every one of these routes was sized
# with, 8eb763d9512916cd), no task patches (landed in v19), PNR_TIMEOUT=21600 (in-place sizing of the long kernels).
# research/tools/corner/splitcorner.sh: board_rebuild.sh to the spec's sdf and trimmed fasm, then two full-stack gate runs:
# slow = every arc at SLOW_MAX, the delay lines at 0.900 of it; fast = everything at 1.10 x FAST_MIN, the lines at FAST_MIN.
# PREDICTION, written before filing: at least 68 of 70 routes PASS at each point (v16's 57 / 57). The carry-heavy and
# RAM-heavy kernels (collatz64, fold64, the unrolled memory kernels) are where a failure would be; the tree's arbiters
# are inside handshakes, not timed races, so they add none. A failure is reported (which race, by how much) before
# anything changes; a route that does not rebuild to its sdf gets no run and is reported as such.
# Local check before filing (this file, a worktree at 9962235d9f, 2026-12-07 02:3x UTC): task 1 = v20's binary_search s1
#   rebuilt at HEAD to its sdf (so v20's specs rebuild here), slow PASS 7/7 / fast PASS 7/7, EQUIVALENT, no runt; task 52 =
#   the tree's test_memory_10 s1, slow PASS 7/7 / fast PASS 7/7, EQUIVALENT. 13 min each.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1; unset NEXTPNR_ASYNC_GRAPH   # BQ_FASM_REPORT: a v22 spec bqfill_v22 has not filled yet rebuilds on its sdf alone
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/rows.tsv"; exit 0; }
mapfile -t SP < <(grep -v '^#' research/data/suite/board/sc_v22s1_list.txt)
L=$RUNS/list.txt; echo "${SP[$(( TASK - 1 ))]}" > "$L"
PNR_TIMEOUT=21600 RB_LOCKDIR=$RUNS/rb_locks research/tools/corner/splitcorner.sh "$L" $TASK "$RUNS/sc" > "$OUT/splitcorner.log" 2>&1
cat "$RUNS/sc"/rows_*.tsv > "$OUT/rows.tsv" 2>/dev/null
cp "$RUNS/sc"/bq/*.rebuild.txt "$OUT/" 2>/dev/null
exit 0
