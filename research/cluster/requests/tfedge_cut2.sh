#!/bin/bash
#CLUSTER array=1-76 cores=2 mem=16G time=720
# tfedge_cut2 (2026-12-13 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on the rest of tripcut_a's
# routes -- the arm + the rule-E lap cut (BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1) -- for the edge A/B against the arm
# (tfedge_arm*) and v28 (tfedge_v28*), same (kernel, seed).  Part cut2 of research/data/tripfuse/edge_tasks.txt: the 76
# routes not in cut1 (tripcut_a finished 22:17 UTC, 140 / 140 PASS-clean); 20 are x4 (countloop, horner, quadrec,
# twoloops, xorshift s1-4: their u4/auto run and the frontend_u4 MLIR, mk_cut_specs.sh).  Specs regenerated into
# board_cutall: cut1's 64 came out byte-identical.
# Body: tfedge_cut1's but for PART.  Time 720: the same kernels' arm edges took up to 14315 s (video_filter) under 420.
# LOCAL CHECK before filing: task 73 (xorshift s1, x4), this file in worktree /tmp/bot/bq/wt/cut2 at 36f2184966
# (build/frontend copied from its cloud/fixtures/frontend), nextpnr 8eb763d9512916cd: board_rebuild OK at the spec's sdf
# 7f421218 (trimmed fasm ad85a79a), the edge phase started.  The x2 recipe: cut1's local task 16 (EDGE, fill s1).
# PREDICTION (written before filing; cut1's 55 tasks: 0.901 of the arm): EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED.
#   These 24 kernels' cut / arm at ship: 0.98-1.05 on most (many routes the arm's own, 1.000), while_loop_3 0.70-0.77
#   (lap-bound), iterative_division s3 0.93, iterative_sqrt s1 0.92, varshift 1.00-1.16.  At the edge: while_loop_3
#   stays <= 0.85 of the arm (as collatz / sqrtsub did in cut1), iterative_* ~0.90 (cut1: 0.899 / 0.897), the rest
#   0.95-1.05 (varshift up to 1.10); geomean over the part ~0.97.
set -uo pipefail
PART=cut2; NAME=tfedge_$PART
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/tripfuse/edge_tasks.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
export BQ_FASM_REPORT=1
[ -n "${SPEC:-}" ] || { echo "status=FLOW-FAILED (no route $TASK in part $PART)" > "$OUT/result.txt"; exit 0; }
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: $SPEC (TC $TCN; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
OE_J=${JOBS:-2} CA_JOBS=${JOBS:-2} research/tools/ouredge/edge_task.sh "$SPEC" "$RUNS/oe" > "$OUT/edge.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/oe
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (edge_task.sh left no result) spec=$SPEC" > "$OUT/result.txt"
for f in log.txt rows.tsv ladder.txt exp.txt ke_iter.out; do [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
tail -3 "$E/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
mkdir -p "$OUT/ke" "$OUT/rungs" "$OUT/g"
cp "$E"/ke/log.txt "$E"/ke/ke_trims.txt "$OUT/ke/" 2>/dev/null
[ -f "$E/ke/ke_step.txt" ] && cp "$E/ke/step_$(cat "$E/ke/ke_step.txt")/ca/rule/lines.tsv" "$OUT/ke/lines.tsv" 2>/dev/null
cp "$E"/rungs/*.txt "$OUT/rungs/" 2>/dev/null
for d in "$E"/g/*/; do n=$(basename "$d"); mkdir -p "$OUT/g/$n"; cp "$d/verdict.txt" "$OUT/g/$n/" 2>/dev/null
  { grep -E '^(BENCHRES|MEMPORT|RUNT)' "$d/benchres.txt"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$d/benchres.txt")"; } > "$OUT/g/$n/benchres.txt" 2>/dev/null; done
for d in "$E"/h/*/; do [ -f "$d/md5.txt" ] && cp "$d/md5.txt" "$OUT/rungs/$(basename "$d").md5"; done
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
