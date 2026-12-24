#!/bin/bash
# dynedge38_u4b_body.sh -- research/cluster/requests/dynedge38_u4b.sh's body (Dynamatic's GLS edge on the x4 input, task ->
# (kernel, seed) from research/data/dynsame/k_u4b.txt), plus what research/data/unroll8/dynedge38_u8.sh added on 12-21
# (edd65b0e16) for RESUMED tasks: with DYN38_RESUME=1, edge38.sh runs with research/tools/dyn38c/edge38_cache.patch (the
# saved rows are a cache; the search replays from the ladder, so it makes exactly the uninterrupted search's runs), and
# cache.txt / cache_use.txt / the flip rerun are kept. Without DYN38_RESUME it equals dynedge38_u4b.sh's body. Run by the
# resume wrapper research/cluster/requests/dynedge38_u4bc.sh. Re-pinned 2026-12-22 (research/tools/dyn38c/pin38.sh): the
# worktree is at the generator switch commit, not 8acc13adfc, and the resume patch is edge38_cache_gensim.patch.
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
# the tool pin (research/tools/dyn38c/pin38.sh, re-pinned 2026-12-22 from 8acc13adfc's vvp to the generator switch commit):
# a worktree at the pin commit, its research/tools/dyn38, cells/gls and generator checked there, and nextpnr the image's
. research/tools/dyn38c/pin38.sh || { echo "status=FLOW-FAILED task=$TASK (research/tools/dyn38c/pin38.sh)" > "$OUT/result.txt"; exit 0; }
PIN=$(pin38_commit) || { echo "status=FLOW-FAILED kernel=$K seed=$S (no commit of this checkout has pin38.sh's dyn38 / cells/gls / generator)" > "$OUT/result.txt"; exit 0; }
T8=$RUNS/t8; git worktree add -q --detach "$T8" "$PIN" > /dev/null 2>&1 || { echo "status=FLOW-FAILED kernel=$K seed=$S (worktree at the pin $PIN)" > "$OUT/result.txt"; exit 0; }
cd "$T8" || exit 0
[ "$(git rev-parse HEAD)" = "$PIN" ] && pin38_ok HEAD \
  || { echo "status=FLOW-FAILED task=$TASK (cells/gls, research/tools/dyn38 or the generator at ${PIN:0:10} is not pin38.sh's)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh >> "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at the pin ${PIN:0:10})" > "$OUT/result.txt"; exit 0; }
NP=$(sha256sum "$TC"/openxc7/bin/nextpnr-xilinx | cut -c1-16)
[ "$NP" = "$PIN38_NEXTPNR" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S (nextpnr $NP is not the Dynamatic image's $PIN38_NEXTPNR; TC=$TC)" > "$OUT/result.txt"; exit 0; }
echo "pin ${PIN:0:10} (research/tools/dyn38c/pin38.sh: research/tools/dyn38 ${PIN38_DYN38:0:10}, cells/gls ${PIN38_GLS:0:10}, generator $PIN38_GEN, tag $PIN38_TAG)" >> "$OUT/task.txt"
# A RESUMED task (DYN38_RESUME=1: the resume wrappers) runs edge38.sh with research/tools/dyn38c/edge38_cache_gensim.patch
# (edge38_cache.patch rebased onto the switched edge38.sh; see its header): the saved rows are only a cache and the search
# replays from the top of the ladder, so a resumed search makes exactly the uninterrupted one's runs, and rows saved under
# another pin (8acc13adfc's vvp) are never used (OUT/sweep/sim.txt). Without DYN38_RESUME, the pin's edge38.sh runs unchanged.
if [ "${DYN38_RESUME:-0}" = 1 ]; then
  git apply "$OLDPWD/research/tools/dyn38c/edge38_cache_gensim.patch" && sha256sum -c --quiet "$OLDPWD/research/tools/dyn38c/edge38_cache_gensim.sha256" \
    || { echo "status=FLOW-FAILED kernel=$K seed=$S (research/tools/dyn38c/edge38_cache_gensim.patch did not apply to the pin's edge38.sh)" > "$OUT/result.txt"; exit 0; }
  echo "research/tools/dyn38c/edge38_cache_gensim.patch applied (DYN38_RESUME=1)" >> "$OUT/task.txt"
fi
echo "nextpnr $NP" >> "$OUT/task.txt"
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
