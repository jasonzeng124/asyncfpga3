#!/bin/bash
#CLUSTER array=1-5 cores=2 mem=16G time=480
# ouredge38_v26b (2026-12-10 by research): OUR GLS edge on flow v26 routes whose sdf differs from the v25 headline row's,
# part v26b: the 5 x4 routes of quadrec (s1 s2 s4) and twoloops (s3 s4) that suite_v26b finished after v26a was filed
# (research/data/ouredge38/tasks_v26.txt). Specs: research/data/suite/board/v26, made as v26a's (mk_board_specs.py --all --inplace
# --stagefix --part-env suite_v26.sh; x4 specs MLIR=cloud/fixtures/frontend_u4/K). Body: ouredge38_v26a's but for PART.
# Sizing (owner 12-10 18:05): cores 2, time 480: ouredge38_u4 took 1.2-1.7 h on quadrec and 2.3-2.7 h on twoloops (x4, seeds 5-8).
# LOCAL CHECK before filing (this body, worktree /tmp/bot/wt_oe26b at 762521425b + these files, npnr_a18 8eb763d9512916cd,
#   2026-12-10 22:1x-23:2x UTC): TASK 1 (quadrec s1, x4): board_rebuild OK -- sdf 7287cd27 (the spec's), trimmed fasm
#   2a83fde7; EDGE d2 (first fail d3), lat_ship 3456 ns, lat_edge 3180 ns, ratio 0.920.
# PREDICTION (written before filing): every task EDGE or EDGE-AT-FLOOR, no rebuild DIFFERENT; quadrec and twoloops edge call times within +-8 % of their v25 rows (seeds 5-8; suite line v26 / v25: quadrec 1.032, twoloops 0.957).
set -uo pipefail
PART=v26b; NAME=ouredge38_$PART
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/ouredge38/tasks_v26.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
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
