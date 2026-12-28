#!/bin/bash
#CLUSTER array=1-12 cores=2 mem=16G time=400
# tfedge_comp4 (2026-12-14 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on flow v29's routes of the 3
# suite kernels no earlier edge part ran: comprest_a's digitdiv / digitsum / single_loop s1-4 (research/data/tripfuse/
# board_comprest, mk_comp_specs.sh).  digitdiv / digitsum s1-4 ship flow v28's own sdfs (comprest_a_vs_v27.txt: same
# route on 8 / 8), single_loop s1-4 new routes (0.94-1.04 of v28 at ship).  With them, flow v29's headline (ours /
# Dynamatic at the GLS edge) covers all 38 kernels x 4 seeds.  Body: tfedge_comp3's but for PART.
# Time 400: these kernels' earlier edges (ouredge38_v20_a / _d) took at most 2.1 h; comp3's up to 3.9 h.
# Runs at this commit's code: flow v29 (c42537904d), whose emission and rule E equal the knobs-on code the specs' ENV
# names (research/data/tripfuse/v29_adopt/checks.txt); the knobs in ENV are ignored.
# LOCAL CHECK before filing: task 9 (single_loop s1, BDC_FORK_OUT_LINK in its ENV), the specs in worktree /tmp/bot/wt_c4 at
# 832aecb0a1 (build/frontend copied from its cloud/fixtures/frontend), TC npnr_a18 8eb763d9512916cd, BQ_FASM_REPORT=1:
# board_rebuild OK at the spec's sdf f17b9e04 (trimmed fasm d4cd2703, not in the spec: comprest_a records none).
# PREDICTION (written before filing): 12 / 12 EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED.  Latency at the edge / at ship:
#   digitdiv / digitsum 0.85-0.95 (v20's routes 0.855-0.872), single_loop 0.93-1.00 (v20's 0.956-0.980); digitdiv and
#   digitsum at the same seed (identical P and cycles at ship) within one rung of each other.
set -uo pipefail
PART=comp4; NAME=tfedge_$PART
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
