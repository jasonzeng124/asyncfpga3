#!/bin/bash
#CLUSTER array=1-149 cores=2 mem=16G time=720
# smax_ours (research): OUR GLS edge at prjxray's SLOW_MAX on flow v25's headline routes -- the SLOW_MAX column of the
# headline (PROGRAM 2026-12-03 20:30: "One column at the measured band, one at SLOW_MAX"; never built until now).
# Tasks 1-148: research/data/headline38/smax/tasks_ours.txt (ours_v25.tsv's 148 judged rows, share_test_2 left out: it has
# no Dynamatic edge), each run in a worktree at its row's commit (below), research/tools/ouredge/edge_task.sh with OE_CORNER=smax: every rung's GLS at band 1.0 for every arc
# (margin_gate.sh smax; band 1.0 = slow_max in cells/gls/gen.py) and the knife-edge rule at the same corner (KE_BAND 1.0,
# chains 1.0, CARRY4 / F7 / FF / RAMB 1.0). Otherwise ouredge38_u4's body. Task 149: CONTROL at the measured band
# (OE_CORNER=meas) on fill s1 (v22 spec): must reproduce ours_v25.tsv's row (EDGE ke / ke1, lat_edge 1212), i.e. this
# checkout's tools give the meas column's numbers. Dynamatic's side is smax_dyn (same checkout, same band).
# PREDICTION (written before any smax run): every task EDGE (or EDGE-AT-FLOOR where the meas edge was). Our call time at the
# SLOW_MAX edge / at the meas edge about 3.6-4.3 (LUT and wire scale 1 / 0.2305 = 4.34, CARRY4 1 / 0.365 = 2.74). The
# CORRECTION (written after the local check's first Dynamatic smax result, binary_search s1: edge 12420 ps against 6380 at meas,
# STA 14546 / 7660; no smax result of ours seen yet): the 3.6-4.3 above is wrong -- band b is fast_min + b x (slow_max - fast_min)
# (cells/gls/gen.py), not b x slow_max, so SLOW_MAX / meas is about 1.8-2.1 on both sides. The geomean prediction below stands.
# geomean of ours / Dynamatic at SLOW_MAX: 0.98 +- 0.08 of the meas column's 0.982, i.e. 0.90-1.06: both sides are mostly
# LUT + wire, so the corner moves both alike; carry-heavy kernels (collatz64, fold64) move toward us at SLOW_MAX, since
# our LUT delay lines then grow more than the carry paths they cover and the rule can trim more of them.
set -uo pipefail
NAME=smax_ours
if [ "$TASK" = 149 ]; then K=fill; S=1; SPEC=research/data/suite/board/v22/fill_s1.spec; TCN=npnr_a18; CM=b355d91c1a; export OE_CORNER=meas
else
  IFS=$'\t' read -r K S SPEC TCN ST CM < <(grep -v '^#' research/data/headline38/smax/tasks_ours.txt | sed -n "${TASK}p")
  export OE_CORNER=smax
fi
export BQ_FASM_REPORT=1
[ -n "${SPEC:-}" ] && [ -n "${CM:-}" ] || { echo "status=FLOW-FAILED (no route $TASK)" > "$OUT/result.txt"; exit 0; }
# The route is rebuilt (board_rebuild.sh, the flow's own build) at the commit of the ouredge request that judged it (column 6),
# since bdc has moved since (the literal links, 96ae0cbaee, change about 25 suite netlists and so the route: binary_search
# s1 rebuilt at this head to sdf d8f6cd52, not its 14ec9140). That checkout + research/data/headline38/smax/smax_tools.patch
# (this commit's edge_task.sh OE_CORNER and margin_gate.sh smax, applied there with git apply).
PA=$PWD/research/data/headline38/smax/smax_tools.patch; WT=$RUNS/wt
git worktree add -q --detach "$WT" "$CM" > /dev/null 2>&1 && git -C "$WT" apply "$PA" \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (worktree at $CM + smax_tools.patch)" > "$OUT/result.txt"; exit 0; }
mkdir -p "$WT/build"; cp -r "$WT/cloud/fixtures/frontend" "$WT/build/frontend"
cd "$WT" || exit 0
[ "$TCN" = image ] || export TC=$SHARED/research_tc/$TCN
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh) spec=$SPEC" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: $SPEC corner $OE_CORNER at $CM (TC $TCN; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
OE_J=${JOBS:-2} CA_JOBS=${JOBS:-2} research/tools/ouredge/edge_task.sh "$SPEC" "$RUNS/oe" > "$OUT/edge.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/oe
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (edge_task.sh left no result) spec=$SPEC" > "$OUT/result.txt"
sed -i "1s/\$/ corner=$OE_CORNER/" "$OUT/result.txt"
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
