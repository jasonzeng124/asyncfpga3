#!/bin/bash
#CLUSTER array=1-16 cores=4 mem=16G time=720
# dynedge38_u8 (research, 2026-12-17): Dynamatic's GLS edge on the x8 input (research/data/unroll8/fixtures/K.mlir through
# research/tools/dynsame/front_same.sh, staged at $SHARED/dyn38/front_u8/K, front_u8.txt / front_u8_manifest.sha256), for
# the form-matched pair of the u8_v30 A/B (PROGRAM 2026-12-03 20:30: "the input is the same"). Body = dynedge38_p8's
# (6fe013bccf: a worktree at the pinned commit, cells/gls and research/tools/dyn38 tree ids checked, so every Dynamatic column
# shares one pipeline and one GLS version; the pin is research/tools/dyn38c/pin38.sh's since 2026-12-22, was 8acc13adfc)
# with the x8 export, manifest and task list (k_dynu8.txt). Run locally by the
# research job (research/data/unroll8/README.md); PREDICTION there, written before any run.
set -uo pipefail
NAME=dynedge38_u8
read -r K S < <(grep -v '^#' research/data/unroll8/k_dynu8.txt | sed -n "${TASK}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] || { echo "status=FLOW-FAILED task=$TASK (no line $TASK in k_dynu8.txt)" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: kernel $K seed $S" > "$OUT/task.txt"
FR=$SHARED/dyn38/front_u8
grep " \./$K/" research/data/unroll8/front_u8_manifest.sha256 > "$RUNS/manifest_$K.sha256"
[ -s "$RUNS/manifest_$K.sha256" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S (no manifest lines for $K)" > "$OUT/result.txt"; exit 0; }
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export at \$SHARED/dyn38/front_u8/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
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
  # the simulator checkpoint (research/tools/ckpt, helper ckpt 2026-12-23; rt.c "checkpoint / resume"): the pin's
  # generator with research/tools/ckpt/gen_ckpt_pin.patch, so a run killed mid-way resumes from its last checkpoint
  # (OUT/sweep/mem_pP_mM.ckpt, every 30 s at a call boundary, saved with the rows by the wrapper's sweepsave.sh) and
  # gives the uninterrupted run's log, dumps and row byte for byte; a checkpoint of other inputs is refused
  git apply "$OLDPWD/research/tools/ckpt/gen_ckpt_pin.patch" && sha256sum -c --quiet "$OLDPWD/research/tools/ckpt/gen_ckpt_pin.sha256" \
    || { echo "status=FLOW-FAILED kernel=$K seed=$S (research/tools/ckpt/gen_ckpt_pin.patch did not apply to the pin's generator)" > "$OUT/result.txt"; exit 0; }
  echo "research/tools/ckpt/gen_ckpt_pin.patch applied (DYN38_RESUME=1)" >> "$OUT/task.txt"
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
