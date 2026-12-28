#!/bin/bash
#CLUSTER array=1-1 cores=2 mem=16G time=360
# PART e of ouredge38_v20 (2026-12-06): its task 152 (twoloops s1, appended to tasks_v20.txt: its v20 route came from suite13t_s5a_v20_tl1b after the filing), the body unchanged but for the TASK offset below.  Why parts: the farm
# submits a request only when (tasks at a time x cores) are free -- 100 x 2 = 200 cores for the whole, the ceiling itself -- and other requests keep some
# cores busy, so the whole request waited from filing on.  ouredge38_v20.sh itself is now a no-op.
# ouredge38_v20 (FILED 2026-12-05 by research): OUR GLS edge on flow v20's routes of the headline's 38 kernels (research/data/
# dynsil/k38.txt) x seeds 1-4 -- the headline's own row for the flow that is now the flow (PROGRAM 2026-12-03 20:30: "each flow
# that becomes the flow gets the same table, re-running only our side"; research/data/headline38/README.md "Not yet").
# Routes: research/data/ouredge38/tasks_v20.txt (151: twoloops s1 is still running as suite13t_s5a_v20_tl1), the specs of
# research/data/suite/board/v20 (INPLACE=1, nextpnr a18 8eb763d9512916cd). research/tools/ouredge/edge_task.sh, unchanged in
# method, now rebuilds an INPLACE spec with board_rebuild.sh in this tree (nextpnr's sizer) and reads its line lengths from
# the sizer's last round (equal to the flow's sizes_I.vh: checked on xorshift s1). BQ_FASM_REPORT=1: specs whose trimmed fasm
# md5 bqfill_v20 has not filled yet rebuild on the sdf check alone. No task patches (landed in v19).
# Local check before filing (worktree at this head, xorshift s1): EDGE d3, first_fail d4, ratio 0.899, lat_ship 14616 /
# lat_edge 13140 ns (v16's xorshift s1 edge 25884), 9 GLS runs, 22 min.
# PREDICTION, written before filing: every task EDGE (or EDGE-AT-FLOOR); table38.py with these rows against the same
# Dynamatic edges: geomean 0.87 (0.80-0.95; v16's 1.084), kernels above 1.5x 12 -> 4-6. The unrolled tight loops
# (xorshift, countloop, quadrec, fold64, lfsrfind, twoloops, varshift) and the predicated (collatz, collatz64, sqrtsub, ...)
# drop most: their call latency fell 26-45 % against v18, and v18's routes are themselves ~0.9 of v16's.
set -uo pipefail
TASK=$((TASK + 151))   # part e: the original request's task number
PART=v20; NAME=ouredge38_$PART
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/ouredge38/tasks_v20.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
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
