#!/bin/bash
#CLUSTER array=1-28 cores=4 mem=16G time=360
# dynedge38_v22s (FILED 2026-12-07 by research): Dynamatic's GLS edge on the SAME input as ours for the 7 headline kernels
# whose frontend fixture flow v22 changes and that have a Dynamatic row (research/data/dynsame/k7_v22.txt: fill, the
# frontend's predicated store form (storegen); fir image_resize mul_example sumi3_mem vector_rescale video_filter, criterion
# C's unrolled x2 form; share_test_2 also changes but has no Dynamatic row) x placer seeds 1-4 = 28 tasks. PROGRAM
# 2026-12-03 20:30 ("the input is the same ... say which in the table") and 2026-12-04 16:00 item 3: the headline's v22 row
# (ouredge38_v22) needs this column, as v20's needed dynedge38_v20s.
# METHOD: exactly dynedge38_v20s's (its part a's body, one part: 28 x 4 = 112 cores) -- the task runs in a worktree at
# 8acc13adfc, the commit the rolled column's parts ran (cells/gls and research/tools/dyn38 tree ids checked as there), so
# all three columns share one pipeline and one GLS version -- except the staged export: $SHARED/dyn38/front_v22/K, made by
# research/tools/dynsame/front_same.sh from flow v22's cloud/fixtures/frontend/K (research/data/dynsame/front_v22.txt: every
# kernel ok, dyn_vsim.py 0 calls differ), checked against research/data/dynsame/front_v22_manifest.sha256. The call sets are
# the rolled column's (the same vec.src per kernel).
# PREDICTION (written before any task): Dynamatic's call time at its GLS edge, same input / rolled. Its cycles over the
# call set, front_v22.txt against dyn_v20.tsv's rolled: fill 93 / 95 (0.98), fir 7004 / 12004 (0.58), image_resize 2706 /
# 3666 (0.74), mul_example 1656 / 3006 (0.55), sumi3_mem 16506 / 30006 (0.55), vector_rescale 7004 / 12004 (0.58),
# video_filter 3153 / 5403 (0.58); the edge rises 5-20 % where the copies' logic and the controller's extra ports chain into
# one stage (rolled edges 4.7-7.3 ns). So: fill 1.00-1.15, the six unrolled 0.58-0.89 (image_resize highest), geomean over
# the 7 about 0.70 (0.62-0.78). Every task EDGE with both negative controls failing as required. Our v22 ratios on these
# kernels then move less than our own A/B gains (-30 .. -46 %) say, since Dynamatic gains about as much from the same input.
# LOCAL CHECK before filing (this file, TASK=1 = fill s1, JOBS=4, 2026-12-06 23:4x UTC, after the prediction above was
#   written): status=OK edge 9605 ps (first fail 9580), STA(meas) 12253, ratio 0.782, cycles 93, negctl_FAIL flip_ok, 66 runs;
#   rolled fill s1 (dyn_v20.tsv): 7295 ps x 95 cycles, so same input / rolled = 1.29 -- above the predicted 1.00-1.15 (the
#   store form's select logic lengthens Dynamatic's one stage more than guessed).
# HOW THE RESULTS ARE READ: research/tools/dyn38/collect38.sh origin/claude/cluster:results/dynedge38_v22s > dynedge38_v22s.tsv
set -uo pipefail
NAME=dynedge38_v22s
mapfile -t KS < <(grep -v '^#' research/data/dynsame/k7_v22.txt | awk '{print $1}')
i=$(( (TASK - 1) / 4 )); S=$(( (TASK - 1) % 4 + 1 )); K=${KS[$i]:-}
[ -n "$K" ] || { echo "status=FLOW-FAILED task=$TASK (no kernel: ${#KS[@]} in k7_v22.txt)" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: kernel $K seed $S" > "$OUT/task.txt"
FR=$SHARED/dyn38/front_v22
grep " \./$K/" research/data/dynsame/front_v22_manifest.sha256 > "$RUNS/manifest_$K.sha256"
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export at \$SHARED/dyn38/front_v22/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at HEAD)" > "$OUT/result.txt"; exit 0; }
T8=$RUNS/t8; git worktree add -q --detach "$T8" 8acc13adfc > /dev/null 2>&1 || { echo "status=FLOW-FAILED kernel=$K seed=$S (worktree at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cd "$T8" || exit 0
[ "$(git rev-parse HEAD:cells/gls)" = 509229e060058417fcd0e720ebab87cd9bd599b7 ] && [ "$(git rev-parse HEAD:research/tools/dyn38)" = 931a6cd90692866b4d36fc1dc87ac31b0b688b50 ] \
  || { echo "status=FLOW-FAILED task=$TASK (cells/gls or research/tools/dyn38 is not dynedge38_c's 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh >> "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
export DYN38_J=${JOBS:-4}
research/tools/dyn38/run38.sh "$K" "$S" "$FR" "$RUNS/dyn38" > "$OUT/summary.txt" 2>&1
W=$RUNS/dyn38/${K}_s$S
cp "$W/result.txt" "$W/phases.txt" "$W/toolchain.txt" "$W/exp.log" "$OUT/" 2>/dev/null
cp "$W/rtl/judge.txt" "$OUT/rtl_judge.txt" 2>/dev/null
cp "$W/route/route.txt" "$W/route/fasm_audit.log" "$OUT/" 2>/dev/null
cp "$W/gls/provenance.txt" "$OUT/gls_provenance.txt" 2>/dev/null
cp "$W/edge/edge.txt" "$W/edge/sta.txt" "$W/edge/flip.judge" "$W/edge/sweep/sweep_sorted.tsv" "$OUT/" 2>/dev/null
tail -5 "$W/build.log" "$W/gls.log" "$W/edge.log" > "$OUT/tails.txt" 2>/dev/null
[ -f "$OUT/result.txt" ] || echo "status=FLOW-FAILED kernel=$K seed=$S (run38.sh left no result)" > "$OUT/result.txt"
exit 0
