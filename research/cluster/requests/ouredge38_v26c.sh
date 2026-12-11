#!/bin/bash
#CLUSTER array=1-2 cores=2 mem=16G time=720
# ouredge38_v26c (2026-12-11 by research): OUR GLS edge on flow v26's last two finished routes whose sdf differs from the
# v25 headline row's: part v26c of research/data/ouredge38/tasks_v26.txt = twoloops s1 (x4) and video_filter s1, which
# suite_v26b finished after v26b / v26vf were filed. Specs: research/data/suite/board/v26, made as v26a's
# (mk_board_specs.py --all --inplace --stagefix --part-env suite_v26.sh; twoloops' MLIR=cloud/fixtures/frontend_u4/twoloops).
# Body: ouredge38_v26a's but for PART.
# Sizing (owner 12-10 18:05): cores 2, time 720 (the farm's maximum; video_filter's ouredge tasks took up to 5.7 h,
# twoloops' 2.0-2.7 h).
# LOCAL CHECK before filing (this body, worktree /tmp/bot/wt_oe26c at 84e6dc35d8 + these files, npnr_a18 8eb763d9512916cd,
#   2026-12-11 05:0x-05:12 UTC): TASK 1 (twoloops s1, x4): board_rebuild OK -- sdf e16f68c7 (the spec's), trimmed fasm
#   24215fdf. video_filter s1 not rebuilt here (its s2 was, for v26vf: same spec generator, OK).
# PREDICTION (written before filing): both EDGE or EDGE-AT-FLOOR, no rebuild DIFFERENT; twoloops s1 within +-8 % of v25's
# seeds 5-8 mean (3459 ns), video_filter s1 +0 .. +8 % on v25's s1 (13668 ns at the edge).
set -uo pipefail
PART=v26c; NAME=ouredge38_$PART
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
