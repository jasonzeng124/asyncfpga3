#!/bin/bash
#CLUSTER array=1 cores=4 mem=16G time=720
# dynedge38_p8 (FILED 2026-12-17 by research): Dynamatic's GLS edge on the K = 8 predicated input (frontend_p8) for the
# (kernel, seed) flow v30 ships p8 whose Dynamatic edge did not land locally before the research job's end:
# iterative_division s3 (research/data/pred8v29/k_dynp8.txt, one per line). PROGRAM's headline rule: form-matched, our p8
# route against Dynamatic built from the same K = 8 input (research/data/pred8v29/README.md, assemble_v30.sh).
# Why here: Dynamatic's iterative_division K = 8 runs took 12 h 10 min locally (55 GLS runs of ~24 min at DYN38_J=2 on
# an oversubscribed node: s1 needed one resume after dyn_run.sh's 12 h limit); s3 would have ended after the job.
# METHOD: exactly dynedge38_u4b's body (a worktree at 8acc13adfc, cells/gls and research/tools/dyn38 tree ids checked,
# so every Dynamatic column shares one pipeline and one GLS version) and exactly the local K = 8 runs' input
# (/tmp/bot/p8/dyn_run.sh, whose results are research/data/pred8v29/dyn_local/): the staged exports
# $SHARED/dyn38/front_p8/K, made by research/tools/dynsame/front_same.sh from cloud/fixtures/frontend_p8/K (research/data/
# pred8v29/front_p8.txt), checked against research/data/pred8v29/front_p8_manifest.sha256. DYN38_J = JOBS (4; the local
# runs used 2: edge38.sh's EDGE / FIRST_FAIL do not depend on it, see its header).
# PREDICTION (2026-12-17 ~08:30 UTC, before the run): edge 24500-27500 ps x 195 cycles (s1: 25320 ps; seeds of the
# other K = 8 kernels spread +-5 % around their s1), status OK, 0.5 x STA control FAIL, flip ok. Time: 4-9 h at 4 cores.
# LOCAL CHECK before filing: see the commit that files this request.
# HOW THE RESULTS ARE READ: copy origin/claude/cluster:results/dynedge38_p8/<task>/ to research/data/pred8v29/dyn_local/
# K_sS/ (result.txt, phases.txt, edge.txt, sta.txt, flip.judge, sweep_sorted.tsv), then research/tools/headline38/
# assemble_v30.sh (it reads dyn_local through research/tools/dyn38/collect38.sh).
set -uo pipefail
NAME=dynedge38_p8
read -r K S < <(grep -v '^#' research/data/pred8v29/k_dynp8.txt | sed -n "${TASK}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] || { echo "status=FLOW-FAILED task=$TASK (no line $TASK in k_dynp8.txt)" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: kernel $K seed $S" > "$OUT/task.txt"
FR=$SHARED/dyn38/front_p8
grep " \./$K/" research/data/pred8v29/front_p8_manifest.sha256 > "$RUNS/manifest_$K.sha256"
[ -s "$RUNS/manifest_$K.sha256" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S (no manifest lines for $K)" > "$OUT/result.txt"; exit 0; }
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export at \$SHARED/dyn38/front_p8/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at HEAD)" > "$OUT/result.txt"; exit 0; }
T8=$RUNS/t8; git worktree add -q --detach "$T8" 8acc13adfc > /dev/null 2>&1 || { echo "status=FLOW-FAILED kernel=$K seed=$S (worktree at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cd "$T8" || exit 0
[ "$(git rev-parse HEAD:cells/gls)" = 509229e060058417fcd0e720ebab87cd9bd599b7 ] && [ "$(git rev-parse HEAD:research/tools/dyn38)" = 931a6cd90692866b4d36fc1dc87ac31b0b688b50 ] \
  || { echo "status=FLOW-FAILED task=$TASK (cells/gls or research/tools/dyn38 is not dynedge38_c's 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh >> "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
echo "nextpnr $(sha256sum "$TC"/openxc7/bin/nextpnr-xilinx | cut -c1-16)" >> "$OUT/task.txt"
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
