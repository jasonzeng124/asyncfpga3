#!/bin/bash
#CLUSTER array=1-17 cores=4 mem=16G time=360
# dynedge38_u4b (FILED 2026-12-14 by research): Dynamatic's GLS edge on the x4 input for the (kernel, seed) routes flow
# v29 ships x4 beyond dynedge38_u4s's 4 kernels: fold64 s1-4, horner s1-4, iterative_sqrt s1 / s3, lfsrfind s2-4,
# varshift s1-4 = 17 tasks (research/data/dynsame/k_u4b.txt, one per line). PROGRAM's headline rule: form-matched, an x4
# route against Dynamatic built from the same x4 input; flow v29 (c42537904d) ships x4 by measurement on 33 of its 140
# routes, 17 of them on kernels with no Dynamatic x4 edge yet.
# METHOD: exactly dynedge38_u4s's body (a worktree at 8acc13adfc, cells/gls and research/tools/dyn38 tree ids checked,
# so every Dynamatic column shares one pipeline and one GLS version), except the task -> (kernel, seed) map, read from
# k_u4b.txt. The staged exports: $SHARED/dyn38/front_u4/K, made by research/tools/dynsame/front_same.sh from
# cloud/fixtures/frontend_u4/K.mlir (= research/data/unroll4/fixtures/K.mlir) placed as build/frontend/K in a worktree at
# 7d23da50fd (research/data/dynsame/front_u4b.txt: 5 / 5 ok, dyn_vsim.py 0 calls differ), checked against
# research/data/dynsame/front_u4_manifest.sha256 (its 5 kernels' 265 lines appended; all 486 check). Call sets = the x2
# column's (vec.src per kernel = front_v20's).
# PREDICTION (written 06:40 UTC 2026-12-14, before any run): Dynamatic's call time at its GLS edge, x4 / x2 (x2 =
# dyn_v26s.tsv, same seeds). Its cycles over the call set, front_u4b.txt against front_v20.txt: fold64 139 / 223 (0.623),
# horner 1838 / 1930 (0.952), iterative_sqrt 819 / 819 (1.000), lfsrfind 587 / 699 (0.840), varshift 152 / 250 (0.608).
# Its clock on the x4 input rose x1.23-1.45 in dynedge38_u4s (call time / cycle ratio over its 4 kernels), so x1.2-1.5
# (central 1.35): fold64 0.84 (0.75-0.93), horner 1.29 (1.14-1.43), iterative_sqrt 1.35 (1.20-1.50), lfsrfind 1.13
# (1.01-1.26), varshift 0.82 (0.73-0.91). Every task EDGE, both negative controls failing as required.
# Consequence predicted: on horner / iterative_sqrt / lfsrfind the x4 input is slower for Dynamatic than the x2 input
# (its cycles barely drop while its one stage chains the copies), so the form-matched ratio on those seeds rises against
# the x2-matched one; the v29 headline table then reports both (form-matched by PROGRAM's rule; Dynamatic's faster form
# as the sensitivity), never the form-matched one alone.
# LOCAL CHECK before filing (TASK=1 = fold64 s1, a worktree at ad4d8061c1 + these 4 files, JOBS=4, 06:34 UTC): task.txt
#   "kernel fold64 seed 1", manifest ok, toolchain.sh ok at both checkouts, run38.sh past the export into its build and
#   GLS (06:36); its edge goes beside farm task 1.
# HOW THE RESULTS ARE READ: research/tools/dyn38/collect38.sh origin/claude/cluster:results/dynedge38_u4b > dynedge38_u4b.tsv
set -uo pipefail
NAME=dynedge38_u4b
read -r K S < <(grep -v '^#' research/data/dynsame/k_u4b.txt | sed -n "${TASK}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] || { echo "status=FLOW-FAILED task=$TASK (no line $TASK in k_u4b.txt)" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: kernel $K seed $S" > "$OUT/task.txt"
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
