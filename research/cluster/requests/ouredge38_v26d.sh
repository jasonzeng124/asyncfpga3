#!/bin/bash
#CLUSTER array=1-1 cores=2 mem=16G time=540
# ouredge38_v26d (2026-12-11 by research): OUR GLS edge on flow v26's last route whose sdf differs from the v25 headline
# row's and that has none yet: part v26d of research/data/ouredge38/tasks_v26.txt = quadrec s3 (x4), which suite_v26b
# finished (task 107, 05:48 UTC) after v26c was filed. Spec: research/data/suite/board/v26/quadrec_s3.spec, made as v26a's
# (mk_board_specs.py --all --inplace --stagefix --part-env suite_v26.sh; MLIR=cloud/fixtures/frontend_u4/quadrec).
# Body: ouredge38_v26a's but for PART.
# Sizing (owner 12-10 18:05): cores 2, time 540 (ouredge38_v26b's quadrec tasks took 2.0-4.9 h, median 2.8 h).
# LOCAL CHECK before filing (this body, main tree at d43c0a9f81 + these files, npnr_a18 8eb763d9512916cd, 2026-12-11 06:14-06:41
#   UTC): board_rebuild OK -- sdf 1949433b (the spec's), trimmed fasm 3f22549b (filled in the spec). The edge search not run here.
# PREDICTION (written before filing): EDGE or EDGE-AT-FLOOR, no rebuild DIFFERENT; within +-10 % of v25's quadrec seeds 5-8
# mean at the edge (2898 ns; v26b's quadrec s1 / s2 / s4 were +9.7 / -3.9 / +6.8 %).
set -uo pipefail
PART=v26d; NAME=ouredge38_$PART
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
