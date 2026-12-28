#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=480
# ouredge38_u4 (FILED 2026-12-08 by research): OUR GLS edge on the x4 routes of the 4 kernels the x4 criterion selects
# (research/data/unroll4 RESULT): countloop xorshift twoloops quadrec x seeds 5-8, suite13t_s5a_v24u4r's x4 arm, as specs
# in research/data/suite/board/u4 (INPLACE=1, nextpnr a18 8eb763d9512916cd, MLIR = the x4 fixture; its README).
# Body: ouredge38_v24's, unchanged but for the part. BQ_FASM_REPORT=1: every spec rebuilds on the sdf check alone and
# reports its fasm. Beside dynedge38_u4s (Dynamatic on the same x4 input), this gives the 4 kernels' headline rows on the
# x4 input. It does not adopt anything: whether the flow takes x4 (and how it would choose it without a list of kernels,
# PROGRAM's T156 section) waits for both columns.
# PREDICTION (written 05:40 UTC, before any of these edges; dynedge38_u4s's local task 1 was known: Dynamatic countloop s1 x4
# 9475 ps x 149 cycles = 1412 ns against its x2 s1 1826, x4 / x2 0.773, its clock +26 %): our edge call time = v24's x2
# edge x our ship-latency x4 / x2 (v24u4r means), each +-10 %: countloop 3057 x 0.665 = 2030, xorshift 13300 x 0.638 = 8490,
# twoloops 4779 x 0.716 = 3420, quadrec 3828 x 0.792 = 3030 ns. 16 / 16 EDGE, each with a failing rung below it.
# With Dynamatic at x4 / x2 = cycles x 1.26 (countloop s1's clock rise on all 4): ours / Dynamatic on the x4 input
# countloop 1.42 (v24 1.647), xorshift 1.59 (1.715), twoloops 1.43 (1.619), quadrec 2.16 (2.089).
# LOCAL CHECK before filing: task 1 (countloop s5) here, edge_task.sh in a worktree at e1ee8fe87c + these specs, 05:40-05:57
#   UTC: board_rebuild OK -- sdf 6a953394 (the farm's), trimmed fasm 2c6563cb (now in the spec); its GLS ladder runs on here.
set -uo pipefail
PART=u4; NAME=ouredge38_$PART
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/ouredge38/tasks_u4.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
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
