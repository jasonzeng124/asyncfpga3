#!/bin/bash
#CLUSTER array=1-16 cores=4 mem=16G time=360
# dynedge38_u4s (FILED 2026-12-08 by research): Dynamatic's GLS edge on the x4 input of the 4 kernels the x4 criterion
# selects (research/data/unroll4 RESULT: o >= 0.5, replicated on seeds 5-8 by suite13t_s5a_v24u4r): countloop xorshift
# twoloops quadrec x placer seeds 1-4 = 16 tasks. PROGRAM 2026-12-03 20:30 ("the input is the same"): our x4 gain
# (x4 / x2 call latency 0.665 / 0.638 / 0.716 / 0.792) moves no headline ratio until Dynamatic is built from the same x4
# input; and PROGRAM 2026-12-04 16:00 item 3 expects Dynamatic to gain from it too, but less.
# METHOD: exactly dynedge38_v22s's body (the task runs in a worktree at 8acc13adfc, cells/gls and research/tools/dyn38 tree
# ids checked, so all Dynamatic columns share one pipeline and one GLS version) except the staged export:
# $SHARED/dyn38/front_u4/K, made by research/tools/dynsame/front_same.sh from research/data/unroll4/fixtures/K.mlir placed as
# build/frontend/K (research/data/dynsame/front_u4.txt: 4 / 4 ok, dyn_vsim.py 0 calls differ), checked against
# research/data/dynsame/front_u4_manifest.sha256. Call sets are the x2 column's (same vec.src per kernel; xorshift's
# vec.hex cmp-equal to front_v20's).
# PREDICTION (written 05:28 UTC 2026-12-08, before any run): Dynamatic's call time at its GLS edge, x4 / x2 (x2 = the v24
# row's, dynedge38_v20s). Its cycles over the call set, front_u4.txt against front_v20.txt: countloop 149 / 242 (0.616),
# xorshift 550 / 1007 (0.546), twoloops 242 / 375 (0.645), quadrec 139 / 229 (0.607). Its edge rises as the copies chain
# into its one stage: rolled -> x2 it rose +4 / +15 / +4 / +14 % (dyn.tsv -> dyn_v24.tsv means), so here +5 .. +25 %
# (central +15 %). Call time x4 / x2: countloop 0.71 (0.65-0.77), xorshift 0.63 (0.57-0.68), twoloops 0.74 (0.68-0.81),
# quadrec 0.70 (0.64-0.76). Every task EDGE, both negative controls failing as required.
# Consequence predicted: taking our ship x4 / x2 as our edge's, ours / Dynamatic on the x4 input is about countloop 1.55
# (v24 1.647), xorshift 1.74 (1.715), twoloops 1.56 (1.619), quadrec 2.37 (2.089): within 0.9-1.15x of v24's, none
# clearly under 1.5x; x4 gains about as much on Dynamatic as on us, so it is not the lever for these 4 ratios. If
# Dynamatic's x4 / x2 comes out above 0.85 on a kernel, that kernel's ratio does move, and our edge on the x4 routes
# (a separate ouredge request) is the next step.
# LOCAL CHECK before filing (TASK=1 = countloop s1, a worktree at 7d23da50fd + these files, JOBS=4, 05:28 UTC): manifest ok,
#   toolchain.sh ok at both checkouts, run38.sh past the export into its build; its edge goes beside farm task 1.
# HOW THE RESULTS ARE READ: research/tools/dyn38/collect38.sh origin/claude/cluster:results/dynedge38_u4s > dynedge38_u4s.tsv
set -uo pipefail
NAME=dynedge38_u4s
mapfile -t KS < <(grep -v '^#' research/data/dynsame/k4_u4.txt | awk '{print $1}')
i=$(( (TASK - 1) / 4 )); S=$(( (TASK - 1) % 4 + 1 )); K=${KS[$i]:-}
[ -n "$K" ] || { echo "status=FLOW-FAILED task=$TASK (no kernel: ${#KS[@]} in k4_u4.txt)" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: kernel $K seed $S" > "$OUT/task.txt"
FR=$SHARED/dyn38/front_u4
grep " \./$K/" research/data/dynsame/front_u4_manifest.sha256 > "$RUNS/manifest_$K.sha256"
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export at \$SHARED/dyn38/front_u4/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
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
