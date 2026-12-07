#!/bin/bash
#CLUSTER array=1-32 cores=2 mem=16G time=360
# ouredge38_v22 (FILED 2026-12-07 by research): OUR GLS edge on flow v22's new routes of the 8 headline kernels v22 changes
# (fill: storegen's form; fir image_resize mul_example share_test_2 sumi3_mem vector_rescale video_filter: criterion C's
# unrolled x2 form, banked where the bank applies) x seeds 1-4 = 32 tasks -- the headline's v22 row (PROGRAM 2026-12-03
# 20:30: "each flow that becomes the flow gets the same table, re-running only our side"). The other 30 headline kernels
# keep ouredge38_v20's rows: their v22 route is their v20 route (research/data/suite/board/v22/README.md).
# Routes: research/data/ouredge38/tasks_v22.txt, the specs of research/data/suite/board/v22 (INPLACE=1, nextpnr a18
# 8eb763d9512916cd). Body: ouredge38_v20_a's (research/tools/ouredge/edge_task.sh, unchanged), one part (64 cores), at
# flow v22's commit (the dump split's GLS). BQ_FASM_REPORT=1: a spec bqfill_v22 has not filled yet rebuilds on the sdf
# check alone. v20's times for the same kernels: 15 min (fill) to 2 h 53 (video_filter s4).
# PREDICTION, written before filing: every task EDGE (or EDGE-AT-FLOOR); per kernel, the edge's call time falls about as
# the shipped A/Bs said (fill -30 %, image_resize -46 %, the other six -25 .. -45 %). Against Dynamatic on the SAME input
# (dynedge38_v22s; fill s1 already 1.29 x its rolled call time, the other six predicted ~0.70 x): fill 2.43 -> ~1.3,
# image_resize 1.82 -> ~1.2, fir / mul_example / sumi3_mem / vector_rescale / video_filter about x 0.85-1.0 of their v20
# ratios. table38.py over all 36: geomean 1.017 -> 0.98 (0.95-1.01); kernels above 1.5x 12 -> 10 (fill and image_resize
# leave).
# Local check before filing (this file, TASK=1 = fill s1, a worktree at e41d2fb3a0 = flow v22, JOBS=4, 2026-12-07 05:0x
#   UTC): status=EDGE, first_fail ke1, lat_ship 1212 / lat_edge 1212 ns (v20's fill s1 edge 1692: -28.4 %), 7 GLS runs.
set -uo pipefail
PART=v22; NAME=ouredge38_$PART
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/ouredge38/tasks_v22.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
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
