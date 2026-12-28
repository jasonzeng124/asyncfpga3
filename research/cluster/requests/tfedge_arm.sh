#!/bin/bash
#CLUSTER array=1-122 cores=2 mem=16G time=420
# tfedge_arm (2026-12-12 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on the trip-fusion arm's routes
# (BDC_TRIP_FUSE=1: research/data/tripfuse) -- the arm side of the edge A/B whose control is tfedge_v28 / tfedge_v28vf.
# Part arm of research/data/tripfuse/edge_tasks.txt: specs research/data/tripfuse/board (mk_board_specs.py --all --inplace
# --stagefix --part-env research/data/tripfuse/tripfuse_a.sh) of the 114 tripfuse_a tasks finished by 23:2x UTC and the
# 8 collatz / collatz64 routes built locally (their netlist is the same at this head). The rest (countloop s3-4, horner,
# quadrec, sumi3_mem s1, twoloops s2 / s4, video_filter, iterative_sqrt s4's rerun) follow in a second part.
# Sizing (owner 12-10 18:05): cores 2, time 420 (ouredge38_v26a's 83 tasks: median 0.73 h, max 2.24 h).
# LOCAL CHECK before filing (2026-12-12): the arm's ipow s1 (this spec, byte-identical but for the SIZES path), varshift
#   s3 and collatz s1 rebuilt byte for byte with this body's edge_task.sh: EDGE d3 / d2 / d4 (research/data/tripfuse/edge_*).
# PREDICTION (written before filing): every task EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED; edge / ship higher (less
#   slack) than v28's on the same route for most kernels (the arm's three routes: 0.93-1.00, v28's two: 0.76 / 0.90); arm
#   / v28 at the edge, kernel means: below 0.90 on ipow, varshift, while_loop_3, iterative_division; above 1.10 on
#   collatz (and collatz64, sqrtsub if its s1 runaway counts); geomean over the paired kernels 0.93-1.02.
set -uo pipefail
PART=arm; NAME=tfedge_$PART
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
