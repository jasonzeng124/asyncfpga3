#!/bin/bash
#CLUSTER array=55,64,65,78,79 cores=2 mem=16G time=720
# ouredge38_b_r1 (FILED 2026-12-05 by research): ouredge38_b's tasks 55,64,65,78,79, which hit the part's time limit, again on flow v19's
# GLS (glsfast + the harness at cycle level: EXACT, glsval_61 / gsplitval_61, 0.25 of a draw's wall) with 720 min. The edge
# search is a GLS per rung, so these long kernels (branchloop s3, collatz64 s1 / s2, nested_loop s3, single_loop s1 / s2,
# while_loop_3 s2 / s3) should now fit. The task-patch loop is gone: the patches are in the tree since v19. Otherwise:
# ouredge38_b (FILED 2026-12-04 by research; part b of 3: the 21 MEMORY kernels (80 routes: share_test_1 has 3 v16 routes, video_filter one v14 route)): OUR GLS edge on the v16 headline's routes of the 38 kernels of
# research/data/dynsil/k38.txt, the counterpart of dynedge38_a/b/c (Dynamatic's GLS edge on the same 38), for the owner's
# headline of 2026-12-03 20:30 (ours / Dynamatic, each design at its simulated GLS edge, through the same model).
# WHAT: per task one shipped route (research/data/ouredge38/tasks.txt: part, spec, toolchain), research/tools/ouredge/edge_task.sh:
#   rebuilt byte for byte (research/tools/rebuild_prefix.sh: board_rebuild.sh in the tree before bdc/mem.py's
#   memory-port fix, which changed every memory kernel's netlist; the SDF / trimmed-fasm md5 the spec names decide);
#   the knife-edge rule (research/tools/ouredge/ke_iter.sh: the measured band, every guard off, iterated); the
#   ladder ship >= ke >= ke1 >= d1 >= d2 >= ... >= all1 (dN: every line the bits can move N elements below its ke length),
#   each rung the same placement and routing with lines shortened by LUT INIT only; each rung judged by margin_gate.sh at
#   `meas` (the board's measured band; netlist decoded from the rung's bits; every answer against the C; the suite's
#   vectors, as dynedge38's calls). Top down at META 0, 2 rungs at a time, until the first failure; the lowest passing
#   rung must pass META 1 and 2 too (else the rung above). EDGE = that rung; FIRST_FAIL = the rung below, whose failing
#   run is the task's demonstrated failure. EDGE-AT-FLOOR = no rung fails down to all1 (a bound, not an edge).
# Every task: cells/verify/toolchain.sh; the ship rung's cycles against research/data/corner/measband_v16/gls_rows.tsv
#   (ship_repro=same is the reproduction check); OUT/phases.txt (research/tools/prof/phase_prof.py).
# LOCAL PROOF (this job, 2026-12-03, npnr_a13 d1eac53c4368a52a, 2 CPUs per task; research/data/ouredge38/README.md):
#   collatz s1 EDGE d2 / FIRST_FAIL d3 (13/17), lat 24192 -> 22164 ns (0.916), every rung's cycles = research/data/ouredge/'s,
#   62 min; fill s1 EDGE d1 / d2 (memory wrong) 0.944, 28 min; mul_example s1 EDGE ke / ke1 (memory wrong) 0.938, 30 min;
#   ship_repro=same on all three (v16 memory routes rebuilt only through rebuild_prefix.sh).
# PREDICTION (written before any farm result): every task rebuilds (ship_repro=same on every v16 route of
#   measband_v16); edge per call / ship 0.80-0.95 (collatz 0.86-0.92 per call in research/data/ouredge/), memory kernels
#   nearer 1 (their call time is more host RAM traffic, which no line trims); FIRST_FAIL mostly hangs; a few EDGE-AT-FLOOR
#   on kernels whose critical lines are LUT1 lines the bits cannot move.
# READ: research/tools/ouredge/collect38.sh (one row per task from result.txt).
set -uo pipefail
PART=b; NAME=ouredge38_$PART
# (the task-patch loop is gone: in the tree since flow v19)
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/ouredge38/tasks.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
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
