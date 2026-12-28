#!/bin/bash
#CLUSTER array=1-64 cores=2 mem=16G time=480
# tfedge_cut1 (2026-12-13 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on tripcut_a's routes -- the
# arm + the rule-E lap cut (BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1, the flow v29 candidate) -- for the edge A/B
# against the arm (tfedge_arm*) and v28 (tfedge_v28*), same (kernel, seed).  Part cut1 of
# research/data/tripfuse/edge_tasks.txt: the 64 routes landed by 18:5x UTC (all x2), specs from
# research/data/tripfuse/mk_cut_specs.sh (mk_board_specs.py --all --inplace --stagefix --part-env tripcut_a.sh; a
# form=x4 task would take its u4/auto run and the frontend_u4 MLIR).  The rest of tripcut_a: a later part.
# Body: tfedge_arm4's but for PART.  Time 480: tfedge_arm's tasks took 0.4-4.0 h (max 14315 s) under 420.
# LOCAL CHECK before filing: task 16 (fill s1), this file in worktree wt_ec1 at fa0684a471 (build/frontend copied from
# its cloud/fixtures/frontend): board_rebuild OK at the spec's sdf 0caa7db2 (trimmed fasm 6f023cca), the edge phase started.
# PREDICTION (written before filing): EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED; cut / arm at the edge 0.95-1.05 per
#   kernel (the cut removes lap-driven pads, which the edge trims anyway), geomean ~1.00; cut / v28 ~1.00.
set -uo pipefail
PART=cut1; NAME=tfedge_$PART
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
