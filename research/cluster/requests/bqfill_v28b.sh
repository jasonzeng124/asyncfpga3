#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=16G time=240
# bqfill_v28b (2026-12-12 by research): bqfill_v28's 8 failed tasks again, at 16G (research/data/suite/board/
# bqfill_v28b_list.txt). Why: bqfill_v28 (mem 8G, my cut from bqfill_v22's 16G, unmeasured) had video_filter s2 / s3 / s4
# OOM-killed (Slurm OUT_OF_MEMORY, oom_kill in log.txt) inside the in-place sizer: 14-27 min instead of ~37, and each
# rebuilt to ANOTHER sdf (6eef1faa / 67359698 / 8312eebc, not 280965ea / 66fab21f / 06f927a7), which board_rebuild.sh
# refused -- an OOM silently changes the sizes and so the route. Tasks 8 (collatz64 s3) and 73-76 (mul_example s2-s4,
# nested_loop s2) FAILED in 2-3 s with an empty log.txt (the job died before the body ran). The other 105 finished:
# 101 OK at their spec's sdf and filled, 4 already filled OK at their FASM too (median 652 s, max 3797 s).
# The body is bqfill_v28's with this list. video_filter s2 is filled from a local rebuild (worktree /tmp/bot/wt_f28 at
# baf808a0d8 + v28 specs, npnr_a18, 05:24-06:01 UTC: OK at 280965ea, trimmed fasm e9ecb1ad), so this run checks its FASM.
# Sizing: mem 16G (bqfill_v22 / bp_v28s1's, with which video_filter rebuilt at its sdf); time 240 (3 x local video_filter
# 37 min, 3797 s max in bqfill_v28); cores 2.
# PREDICTION (written before filing): 8 / 8 OK at the spec's sdf; video_filter s2 at e9ecb1ad; no oom_kill in any log.
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18
[ "$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "npnr_a18 is not 8eb763d9512916cd" > "$OUT/fill.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
mapfile -t SP < <(grep -v '^#' research/data/suite/board/bqfill_v28b_list.txt)
S=${SP[$(( TASK - 1 ))]}; n=$(basename "$S" .spec)
out=$(BQ_FASM_REPORT=1 PNR_TIMEOUT=10800 BQ_RUNS=$RUNS/bq_$n BQ_LANE=bq_$n research/tools/suite/board_rebuild.sh "$S" 2>&1 | tail -1)
echo "$n :: $out" >> "$OUT/fill.txt"
rm -rf "$RUNS/bq_$n"; git worktree prune
exit 0
