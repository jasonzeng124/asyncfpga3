#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=16G time=240
# tfedge_comp1 (2026-12-13 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on the flow v29 candidate
# composition's own routes (v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1 + BDC_TRIP_SPLIT=3 + X4_ALWAYS=1) on the 2
# kernels where it differs from the arm + cut with no x4 form: tripsplit3_a's image_resize s1-4 and share_test_2 s1-4
# (research/data/tripfuse/board_comp, mk_comp_specs.sh; 3 routes from local reruns of tasks that died on their nodes).
# For the edge A/B against tripcut_a (tfedge_cut2), the arm (tfedge_arm*) and v28 (tfedge_v28*), same (kernel, seed).
# Body: tfedge_cut1's but for PART.  Time 240: the arm's and v28's edges of these 8 took 34-73 min.
# LOCAL CHECK before filing: task 6 (share_test_2 s2: a local rerun's route, from the =1 pilot whose emission =3 repeats),
# this file in worktree /tmp/bot/bq/wt/comp1 at 4b3a3947db (build/frontend copied from its cloud/fixtures/frontend),
# nextpnr 8eb763d9512916cd: board_rebuild OK at the spec's sdf a81ebe28 (trimmed fasm 63a08e6f), the edge phase started.
# PREDICTION (written before filing): EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED.  =3 at ship: image_resize 0.82,
#   share_test_2 0.63 of the arm.  The split shortens each region's own matched delay, which the edge cannot trim below
#   the region's longest member path, so the gain is structural and should hold: at the edge share_test_2 <= 0.75 and
#   image_resize <= 0.90 of the arm.
set -uo pipefail
PART=comp1; NAME=tfedge_$PART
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
