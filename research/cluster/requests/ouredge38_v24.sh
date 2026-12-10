#!/bin/bash
#CLUSTER array=1-4 cores=2 mem=16G time=480
# ouredge38_v24 (2026-12-07 by research): OUR GLS edge on flow v24's new routes: v24 = v23 + BDC_STORE_LOOPTOKEN_MC=1,
# which changes one suite kernel's netlist, video_filter (research/data/storetoken/README.md). Its 4 routes are
# suite13t_s5a_v23mc's knob arm (tasks 5-8, seeds 1-4, PASS 4/4 rule-clean each), as specs in research/data/suite/board/v24
# (INPLACE=1, nextpnr a18 8eb763d9512916cd). Body: ouredge38_v22's, unchanged but for the part. BQ_FASM_REPORT=1: s2-s4's
# specs rebuild on the sdf check alone and report their fasm (s1's is filled: 35ed74a1).
# The headline row's other 35 kernels keep their v22 rows (their v24 route is their v22 route).
# Local check before filing: task 1's route rebuilt here (edge_task.sh in a worktree at 782c22b0b9 + these specs,
#   2026-12-07 20:40-21:49 UTC: board_rebuild OK -- sdf a61b0305, trimmed fasm 35ed74a1); its GLS ladder was still running.
# PREDICTION, written before filing: 4 / 4 EDGE; per seed the edge call time about the A/B's ratio of the shipped call
# times (14268 / 24570 = 0.58) times v22's edge, i.e. video_filter's ours / Dynamatic 1.191 -> about 0.70 (0.62-0.80);
# the headline geomean 1.012 -> about 0.997.
set -uo pipefail
PART=v24; NAME=ouredge38_$PART
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/ouredge38/tasks_v24.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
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
