#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=16G time=420
# tfedge_arm2 (2026-12-13 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on the trip-fusion arm's routes
# (BDC_TRIP_FUSE=1: research/data/tripfuse), the second part of the arm side of the edge A/B (control: tfedge_v28 /
# tfedge_v28vf). Part arm2 of research/data/tripfuse/edge_tasks.txt: countloop s3-4, horner s2 / s4, iterative_sqrt s4 (tripfuse_a_r1's rerun of task 84), sumi3_mem s1, twoloops s2 / s4 -- the arm's routes that finished after
# tfedge_arm was filed. Specs research/data/tripfuse/board (mk_board_specs.py --all --inplace --stagefix --part-env
# tripfuse_a.sh on a part dir whose x4-shipped tasks take u4/auto, MLIR = cloud/fixtures/frontend_u4/K for those).
# Body: tfedge_arm's but for PART. Sizing (owner 12-10 18:05): cores 2, time 420 (as tfedge_arm: ouredge38_v26a's 83 tasks, median 0.73 h, max 2.24 h).
# LOCAL CHECK before filing (2026-12-13, worktree at e46a9b942f + these specs, npnr_a18 8eb763d9512916cd): the x4 specs
#   xorshift s1 (tfedge_arm's, corrected) and countloop s3 (this part's) rebuilt byte for byte (sdf as their specs).
# PREDICTION (written before filing): every task EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED; arm / v28 at the edge per
#   route within 0.80-1.30 (shipped, same seeds: countloop s3 / s4 1.24 / 1.35, horner s2 / s4 0.95 / 0.94, iterative_sqrt
#   s4 0.98, sumi3_mem s1 0.83, twoloops s2 / s4 1.00 / 0.99).
set -uo pipefail
PART=arm2; NAME=tfedge_$PART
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
