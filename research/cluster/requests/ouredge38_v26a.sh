#!/bin/bash
#CLUSTER array=1-83 cores=2 mem=16G time=360
# ouredge38_v26a (2026-12-10 by research): OUR GLS edge on flow v26's routes whose sdf differs from the v25 headline row's
# (research/data/ouredge38/tasks_v26.txt, part v26a: 83 of the 141 v26 routes finished by 19:4x UTC; the other 58 are v25's
# routes byte for byte and keep their v25 rows). v26 = v25 + literal links + the C-element return gate (suite_v26.sh's
# header). Specs: research/data/suite/board/v26 (mk_board_specs.py --all --inplace --stagefix --part-env suite_v26.sh; the 9
# x4 specs carry MLIR=cloud/fixtures/frontend_u4/K, the fixture suite_x4.sh built them from). Body: ouredge38_v24's, unchanged
# but for the part. BQ_FASM_REPORT=1: each rebuild is checked on its sdf and reports its fasm (filled into the specs after).
# Sizing (owner 12-10 18:05): cores 2 (as every ouredge part), time 360: past ouredge tasks took a median 1.1 h, at most
# 4.3 h outside video_filter (5.4 h; none of its v26 routes is in this part).
# LOCAL CHECK before filing (this body at 31204e040a, worktree /tmp/bot/wt_oe26, nextpnr 8eb763d9512916cd, 2026-12-10
#   19:1x-19:23 UTC): TASK 6 (countloop s1, x4): board_rebuild OK -- sdf 9790e108 (the spec's), trimmed fasm 726532df;
#   TASK 39 (ipow s1): OK -- sdf e41beada, fasm 6d5e8a6e. Their GLS ladders were still running at filing.
# PREDICTION (written before filing): 83 / 83 EDGE or EDGE-AT-FLOOR, no rebuild DIFFERENT. Per kernel, the edge call time
# moves like the suite line's like-for-like ratio (v26_cmp.py (4'): unchanged netlists 0.999, changed 1.015; fold64 1.06,
# horner 1.05, share_test_2 0.94), x4 kernels as their seeds 5-8 within +-8 %. Headline row over 37 kernels (v25: 0.946 with
# share_test_2) -> 0.95 (0.93-0.97); above 1.5x the same 7 (collatz, collatz64, fold64, iterative_division, quadrec,
# sqrtsub, varshift), +-1.
set -uo pipefail
PART=v26a; NAME=ouredge38_$PART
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
