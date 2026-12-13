#!/bin/bash
#CLUSTER array=1-12 cores=2 mem=16G time=400
# tfedge_comp2 (2026-12-13 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on the flow v29 candidate
# composition's x4-shipped routes (v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1 + BDC_TRIP_SPLIT=3 + X4_ALWAYS=1):
# x4all_a's 12 landed by 23:2x UTC (fold64 s1, horner s2-4, iterative_sqrt s1 / s3, lfsrfind s2-4, varshift s1 / s2 /
# s4; research/data/tripfuse/board_comp, mk_comp_specs.sh; u4/auto runs, frontend_u4 MLIR).  Its x2-shipped rows are
# tripcut_a's own sdfs (tfedge_cut1 / cut2).  For the edge A/B against tripcut_a, the arm and v28, same (kernel, seed).
# Body: tfedge_cut1's but for PART.  Time 400: these kernels' edges took up to 7786 s (horner s1, tfedge_arm4).
# LOCAL CHECK before filing: task 11 (varshift s2: x4, =3's own x4 emission, retried placer seed 1002), this file in
# worktree /tmp/bot/bq/wt/comp2 at c35b47d09c (build/frontend copied from its cloud/fixtures/frontend), nextpnr
# 8eb763d9512916cd: board_rebuild OK at the spec's sdf e6fab3c6 (trimmed fasm a8d88e08), the edge phase started.
# PREDICTION (written before filing): EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED.  The x4 gain is fewer per-trip handshakes
#   per element, structural, so it should hold at the edge: per kernel, composition / arm at the edge within 0.07 of its
#   value at ship (comp_ab: lfsrfind ~0.82, varshift ~0.78, fold64 ~0.79, horner ~0.90 of the arm + cut); geomean over
#   the part <= 0.92 of the arm's edge.
set -uo pipefail
PART=comp2; NAME=tfedge_$PART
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
