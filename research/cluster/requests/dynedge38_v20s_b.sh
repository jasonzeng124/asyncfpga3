#!/bin/bash
#CLUSTER array=1-16 cores=4 mem=16G time=240
# PART b of dynedge38_v20s (2026-12-06): its tasks 17-32, the body unchanged but for the TASK offset below.  Why parts: the farm
# submits a request only when (tasks at a time x cores) are free -- 50 x 4 = 200 cores for the whole, the ceiling itself -- and other requests keep some
# cores busy, so the whole request waited from filing on.  dynedge38_v20s.sh itself is now a no-op.
# dynedge38_v20s (FILED 2026-12-05 by research): Dynamatic's GLS edge on the SAME input as ours for the 16 headline kernels
# whose frontend fixture flow v19 / v20 changed (counted-loop unrolling x2: countloop fold64 horner iterative_sqrt lfsrfind
# quadrec twoloops varshift xorshift; the predicated form x4: branchloop collatz collatz64 ipow iterative_division sqrtsub
# while_loop_3) x placer seeds 1-4 = 64 tasks. PROGRAM 2026-12-04 16:00 item 3 ("report both columns: Dynamatic on its default
# (rolled) input and on the same unrolled input") and 2026-12-03 20:30 ("the input is the same ... say which in the table"):
# the headline's v20 row (ouredge38_v20) needs this column beside the rolled one (dynedge38_a* / b* / c, v16's input).
# METHOD: exactly dynedge38_a1's -- the task runs in a worktree at 8acc13adfc, the commit the rolled column's parts ran
# (cells/gls and research/tools/dyn38 tree ids checked as there), so both columns share one pipeline and one GLS version --
# except the staged export: $SHARED/dyn38/front_v20/K, made by research/tools/dynsame/front_same.sh (front.sh without the
# hw.mlir record check, which cannot match a changed input) from flow v20's cloud/fixtures/frontend/K (the same
# handshake_transformed.mlir bdc builds from, step 9's const_split included where it fired), checked against
# research/data/dynsame/front_v20_manifest.sha256. Every kernel: dyn_vsim.py 0 calls differ (front_v20.txt); the call sets are
# the rolled column's (the same vec.src per kernel).
# PREDICTION (written before any task): Dynamatic's call time at its GLS edge, same input / rolled (its cycles from
# front_v20.txt over the rolled export's: collatz 0.27, collatz64 0.26, sqrtsub 0.30, iterative_division 0.29, while_loop_3
# 0.34, xorshift 0.54, countloop / fold64 / quadrec / twoloops / varshift ~0.6, lfsrfind 0.76, ipow 0.86, horner 0.92,
# branchloop 0.95, iterative_sqrt 1.00; the edge rises as steps chain inside its one stage): unrolled x2 kernels 0.65-0.85,
# predicated x4 kernels 0.55-0.85, iterative_sqrt / horner / branchloop / ipow 0.90-1.05; geomean over the 16 0.78 (0.65-0.90).
# So our v20 ratios on these 16 come out ~1.28x higher against this column than against the rolled one. Every task EDGE with
# both negative controls failing as required.
# LOCAL CHECK before filing (this file, TASK=5, JOBS=4, 2026-12-05 23:2x UTC): collatz s1 status=OK edge 14675 ps (first fail
#   14650), STA(meas) 20234, ratio 0.724, cycles 444, negctl_FAIL flip_ok, 64 runs; rolled collatz s1: edge 7455 x 1648 cycles,
#   so Dynamatic per call set 0.531 of its rolled one here -- at the low end of the predicted 0.55-0.85 for the predicated.
# HOW THE RESULTS ARE READ: research/tools/dyn38/collect38.sh origin/claude/cluster:results/dynedge38_v20s > dynedge38_v20s.tsv
set -uo pipefail
TASK=$((TASK + 16))   # part b: the original request's task number
NAME=dynedge38_v20s
mapfile -t KS < <(grep -v '^#' research/data/dynsame/k16.txt | awk '{print $1}')
i=$(( (TASK - 1) / 4 )); S=$(( (TASK - 1) % 4 + 1 )); K=${KS[$i]:-}
[ -n "$K" ] || { echo "status=FLOW-FAILED task=$TASK (no kernel: ${#KS[@]} in k16.txt)" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: kernel $K seed $S" > "$OUT/task.txt"
FR=$SHARED/dyn38/front_v20
grep " \./$K/" research/data/dynsame/front_v20_manifest.sha256 > "$RUNS/manifest_$K.sha256"
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export at \$SHARED/dyn38/front_v20/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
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
