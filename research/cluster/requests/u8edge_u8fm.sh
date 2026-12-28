#!/bin/bash
#CLUSTER array=4 cores=2 mem=32G time=720
# u8edge_u8fm (FILED 2026-12-20 14:1x by research): u8edge_u8f task 4 (varshift s4) again at mem=32G -- at 16G it met an
# oom_kill in the in-place rebuild and gave another sdf (5270d92c, not b3a9c861: REBUILD-FAILED). Body byte-identical to
# u8edge_u8f.sh past the header (checked locally there, TASK=3, to board_rebuild). Original header:
# u8edge_u8f (FILED 2026-12-20 by research): OUR GLS edge (research/tools/ouredge/edge_task.sh) on the farm u8_v30 x8 routes
# quadrec s2 / s3 and varshift s3 / s4 (research/data/unroll8/edge_tasks.txt, part u8f; specs by mkspec.sh FARM=, 12-20). Body:
# tfedge_v28.sh's, with only PART, NAME and the task file changed. Local runs of the same edge_task.sh on x8 specs: varshift
# s1 / s2 6.3 / 5.9 h, quadrec s1 19 h (6.9 h of it one stalled rung: edge_task.sh has no per-run wall limit), so time=720
# (the maximum; a stalled rung can still outlive it). mem 16G: local edges reserved 10 GB.
# LOCAL CHECK and PREDICTION: the journal entry of the filing commit.
set -uo pipefail
PART=u8f; NAME=u8edge_$PART
IFS=$'\t' read -r PT SPEC TCN < <(grep -v '^#' research/data/unroll8/edge_tasks.txt | awk -F'\t' -v p="$PART" '$1 == p' | sed -n "${TASK}p")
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
