#!/bin/bash
#CLUSTER array=1-13 cores=2 mem=16G time=400
# tfedge_comp3 (2026-12-14 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on the flow v29 candidate
# composition's other new x4 routes: x4all_a's last 5 (fold64 s2-4, horner s1, varshift s3) and x4all_b's 8 landed by
# 00:5x UTC (countloop s1-4, twoloops s1-4); research/data/tripfuse/board_comp, mk_comp_specs.sh.  x4all_b's quadrec /
# xorshift rows ship tripcut_a's own x4 sdfs (their edge is tfedge_cut2's).  Body: tfedge_comp2's but for PART.
# Time 400: as tfedge_comp2 (these kernels' edges took up to 7786 s).
# LOCAL CHECK before filing: task 6 (countloop s1: x4all_b's part env, =3's x4 emission, the search phase's
# BDC_FORK_OUT_LINK), this file in worktree /tmp/bot/bq/wt/comp3 at e554a79b08 (build/frontend copied from its
# cloud/fixtures/frontend), nextpnr 8eb763d9512916cd: board_rebuild OK at the spec's sdf 254909f6 (trimmed fasm e4aa7797).
# twoloops s4 (task 13) was added after that test, from the same recipe (sdf 2e692f0a).  Runs edge_task.sh with the
# empty-verdict re-judge (5a79d20937); cut2 / comp2 run it without (no empty verdict in 407 farm results).
# PREDICTION (written before filing): EDGE or EDGE-AT-FLOOR, no REBUILD-FAILED.  As tfedge_comp2: per kernel the
#   composition / arm at the edge within 0.07 of its value at ship (comp_ab, of the arm + cut: countloop ~0.79,
#   twoloops ~0.98, fold64 ~0.83, horner ~0.89, varshift ~0.79).
set -uo pipefail
PART=comp3; NAME=tfedge_$PART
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
