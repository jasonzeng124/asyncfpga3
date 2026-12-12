#!/bin/bash
#CLUSTER array=1-114 cores=2 mem=8G time=240
# bqfill_v28 (2026-12-12 by research): the trimmed-bit md5 of flow v28's seed-2-4 routes (research/data/suite/board/v28;
# research/data/suite/board/bqfill_v28_list.txt: all 114 seed-2-4 specs, one per task, 110 still FASM=00000000), and the
# check that HEAD rebuilds each one byte for byte (board_rebuild.sh: the spec's farm-judged sdf, else no OK). Why: item 73
# runs v28's seed-1 routes only; one route is a sample, and items 62 / 67 ran earlier flows at seeds 2-4. Nothing is
# judged here: a spec that rebuilds at its sdf gets its FASM from this request's report (mk_board_specs.py --fill);
# one that does not is a finding. fir s3 (fold_v28a task 39, sdf ef2093c6) got its spec at this filing.
# Each task: board_rebuild.sh INPLACE=1 (nextpnr's sizer, BQ_FASM_REPORT=1, PNR_TIMEOUT 3 h) on
# $SHARED/research_tc/npnr_a18 (8eb763d9512916cd); one line in OUT/fill.txt.
# Sizing (owner 12-10 18:05): cores 2 (the sizer's size_step.sh runs its two corners in parallel; nextpnr is one
# thread); mem 8G (one nextpnr on the xc7z010); time 240: bqfill_v22's slowest per-spec rebuild was video_filter,
# about 1 h (task 13: 5 specs in 5.1 h); bp_v28s1's video_filter s1 task (rebuild + two GLS points) took 2.4 h.
# LOCAL CHECK (worktree /tmp/bot/wt_f28 at baf808a0d8 + these specs, npnr_a18 8eb763d9512916cd, 2026-12-12 05:24-05:36 UTC):
#   single_loop s2 OK at sdf 710966e8, trimmed fasm ff72e41b (3 min); fir s3 OK at ef2093c6, 44808fa0 (5 min); both filled.
#   This body run literally (TASK=88 = single_loop s2, now with its FASM): OK, fasm checked, its run dir removed (3 min).
#   The list is all 114 seed-2-4 specs: the 4 already filled (those two; iterative_sqrt s3 and loop_path s2 from local
#   rebuilds, 12-11) get a second rebuild that checks their FASM too.
# PREDICTION (written before filing): 114 / 114 OK at the spec's sdf, the 4 filled ones at their FASM as well (the 38
#   seed-1 routes rebuilt at theirs twice each); no REFUSED / FAILED line; median task under 15 min, video_filter's longest.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/fill.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
mapfile -t SP < <(grep -v '^#' research/data/suite/board/bqfill_v28_list.txt)
S=${SP[$(( TASK - 1 ))]}; n=$(basename "$S" .spec)
out=$(BQ_FASM_REPORT=1 PNR_TIMEOUT=10800 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/board_rebuild.sh "$S" 2>&1 | tail -1)
echo "$n :: $out" >> "$OUT/fill.txt"
rm -rf "$RUNS/bq_$n"; git worktree prune
exit 0
