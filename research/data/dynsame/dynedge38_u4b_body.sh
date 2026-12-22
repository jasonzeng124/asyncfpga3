#!/bin/bash
# dynedge38_u4b_body.sh -- research/cluster/requests/dynedge38_u4b.sh's body (Dynamatic's GLS edge on the x4 input, task ->
# (kernel, seed) from research/data/dynsame/k_u4b.txt), plus what research/data/unroll8/dynedge38_u8.sh added on 12-21
# (edd65b0e16) for RESUMED tasks: with DYN38_RESUME=1, edge38.sh runs with research/tools/dyn38c/edge38_cache.patch (the
# saved rows are a cache; the search replays from the ladder, so it makes exactly the uninterrupted search's runs), and
# cache.txt / cache_use.txt / the flip rerun are kept. Without DYN38_RESUME it equals dynedge38_u4b.sh's body. Run by the
# resume wrapper research/cluster/requests/dynedge38_u4bc.sh.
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
# A RESUMED task (DYN38_RESUME=1: the resume wrappers) runs edge38.sh with research/tools/dyn38c/edge38_cache.patch (see its
# header): the saved rows are only a cache and the search replays from the top of the ladder, so a resumed search makes
# exactly the uninterrupted one's runs (8acc13adfc's resume could leave periods of an interrupted window unrun). Without
# DYN38_RESUME, 8acc13adfc's edge38.sh runs unchanged.
if [ "${DYN38_RESUME:-0}" = 1 ]; then
  git apply "$OLDPWD/research/tools/dyn38c/edge38_cache.patch" && sha256sum -c --quiet "$OLDPWD/research/tools/dyn38c/edge38_cache.sha256" \
    || { echo "status=FLOW-FAILED kernel=$K seed=$S (research/tools/dyn38c/edge38_cache.patch did not apply to 8acc13adfc's edge38.sh)" > "$OUT/result.txt"; exit 0; }
  echo "research/tools/dyn38c/edge38_cache.patch applied (DYN38_RESUME=1)" >> "$OUT/task.txt"
fi
echo "nextpnr $(sha256sum "$TC"/openxc7/bin/nextpnr-xilinx | cut -c1-16)" >> "$OUT/task.txt"
export DYN38_J=${JOBS:-4}
research/tools/dyn38/run38.sh "$K" "$S" "$FR" "$RUNS/dyn38" > "$OUT/summary.txt" 2>&1
W=$RUNS/dyn38/${K}_s$S
cp "$W/result.txt" "$W/phases.txt" "$W/toolchain.txt" "$W/exp.log" "$OUT/" 2>/dev/null
cp "$W/rtl/judge.txt" "$OUT/rtl_judge.txt" 2>/dev/null
cp "$W/route/route.txt" "$W/route/fasm_audit.log" "$OUT/" 2>/dev/null
cp "$W/gls/provenance.txt" "$OUT/gls_provenance.txt" 2>/dev/null
cp "$W/edge/edge.txt" "$W/edge/sta.txt" "$W/edge/flip.judge" "$W/edge/sweep/sweep_sorted.tsv" "$OUT/" 2>/dev/null
cp "$W/edge/cache.txt" "$W/edge/cache_use.txt" "$OUT/" 2>/dev/null; cp "$W/edge/fliprun/sweep.tsv" "$OUT/fliprun.tsv" 2>/dev/null
tail -5 "$W/build.log" "$W/gls.log" "$W/edge.log" > "$OUT/tails.txt" 2>/dev/null
[ -f "$OUT/result.txt" ] || echo "status=FLOW-FAILED kernel=$K seed=$S (run38.sh left no result)" > "$OUT/result.txt"
exit 0
