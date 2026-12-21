#!/bin/bash
# vdyn.sh -- one validation task on Dynamatic's side: its GLS edge on the SAME input as ours (research/data/validation/
# README.md). Body = research/data/unroll8/dynedge38_u8b.sh's (a worktree at 8acc13adfc, cells/gls and research/tools/dyn38
# tree ids checked, so every Dynamatic column of the headline and of this set shares one pipeline and one GLS version),
# with the validation exports (research/data/validation/vstage.sh: research/tools/dynsame/front_same.sh on the validation
# fixture of the task's form, staged at $SHARED/dyn38/front_val[_FORM]/K under the manifest dyn/front_val[_FORM]_manifest.sha256)
# and the task list tasks_dyn.txt ("kernel seed form", the same set as tasks_build.txt).
set -uo pipefail
NAME=${RQ:-val_dyn}
read -r K S F < <(grep -v '^#' research/data/validation/tasks_dyn.txt | sed -n "${TASK}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${F:-}" ] || { echo "status=FLOW-FAILED task=$TASK (no line $TASK in tasks_dyn.txt)" > "$OUT/result.txt"; exit 0; }
SUF=; [ "$F" = x2 ] || SUF=_$F
echo "$NAME task $TASK: kernel $K seed $S form $F" > "$OUT/task.txt"
FR=$SHARED/dyn38/front_val$SUF
MF=research/data/validation/dyn/front_val${SUF}_manifest.sha256
grep " \./$K/" "$MF" > "$RUNS/manifest_$K.sha256"
[ -s "$RUNS/manifest_$K.sha256" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S form=$F (no manifest lines for $K)" > "$OUT/result.txt"; exit 0; }
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S form=$F (staged export at \$SHARED/dyn38/front_val$SUF/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at HEAD)" > "$OUT/result.txt"; exit 0; }
T8=$RUNS/t8; git worktree add -q --detach "$T8" 8acc13adfc > /dev/null 2>&1 || { echo "status=FLOW-FAILED kernel=$K seed=$S (worktree at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cd "$T8" || exit 0
[ "$(git rev-parse HEAD:cells/gls)" = 509229e060058417fcd0e720ebab87cd9bd599b7 ] && [ "$(git rev-parse HEAD:research/tools/dyn38)" = 931a6cd90692866b4d36fc1dc87ac31b0b688b50 ] \
  || { echo "status=FLOW-FAILED task=$TASK (cells/gls or research/tools/dyn38 is not dynedge38_c's 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh >> "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh at 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
# expint / xbingcd take 3 / 4 argument words; exp38.py's host format holds 2 -- our harness's limit, not Dynamatic's (the
# wrapper, wrap38.py, takes up to 8). For the kernels of dyn/wide_args.txt only, dyn/wide_args.patch is applied here:
# opt-in DYN38_WIDE_ARGS=1, N words per vec.hex line and the host's stride max(2, N); with 1-2 words the same vec.hex and
# the same RTL run (fill, collatz64: every exp38 output and DYNRES line equal to 8acc13adfc's); a stride-2 host on the
# wide file FAILS (the control). Every other kernel runs 8acc13adfc's tools unchanged.
# crcu8 takes an 8- and a 16-bit argument: 8acc13adfc's research/tools/dynsil/oracle.sh (exp38.py's scalar oracle) refuses
# arguments narrower than 32 bits and stops at a "//" line of the vector file (0 results; val_dyn_s1m tasks 7 / 71). For the
# kernels of dyn/narrow_args.txt only, dyn/narrow_args.patch makes it take such an argument from one word's low bits (what
# wrap38.py drives: arg[w-1:0]) and skip a line that is not two hex words (as exp38.py's own reader does); its answers equal
# kernels/crcu8/vec.exp, and exp38.py checks them against the estimator's C run.
for P in wide_args narrow_args; do
  if grep -qx "$K" "$OLDPWD/research/data/validation/dyn/$P.txt"; then
    git apply "$OLDPWD/research/data/validation/dyn/$P.patch" && sha256sum -c --quiet "$OLDPWD/research/data/validation/dyn/$P.sha256" \
      || { echo "status=FLOW-FAILED kernel=$K seed=$S (dyn/$P.patch did not apply to 8acc13adfc's tools)" > "$OUT/result.txt"; exit 0; }
    echo "dyn/$P.patch applied" >> "$OUT/task.txt"
  fi
done
grep -qx "$K" "$OLDPWD/research/data/validation/dyn/wide_args.txt" && { export DYN38_WIDE_ARGS=1; echo "DYN38_WIDE_ARGS=1" >> "$OUT/task.txt"; }
# a ported kernel's C (kernels/K, after 8acc13adfc): exp38.py's oracle compiles it; the tools and their tree ids are untouched
if [ -d "$OLDPWD/kernels/$K" ] && [ ! -e "kernels/$K" ]; then cp -r "$OLDPWD/kernels/$K" "kernels/$K" || { echo "status=FLOW-FAILED (kernels/$K copy)" > "$OUT/result.txt"; exit 0; }; fi
# a Dynamatic test's C that 8acc13adfc's research/data/suite/dynsrc lacks (test_memory_10 / 12 / 18, if_loop_3 were copied
# there later; data, not tools: val_dyn_s1m tasks 13-17 found no source), and the validation fixture of the task's form as
# build/frontend/K -- oracle_mem.sh reads the handshake's array list there, as it did when vstage.sh staged the export
if [ -d "$OLDPWD/research/data/suite/dynsrc/$K" ] && [ ! -e "research/data/suite/dynsrc/$K" ]; then
  cp -r "$OLDPWD/research/data/suite/dynsrc/$K" "research/data/suite/dynsrc/$K" || { echo "status=FLOW-FAILED (dynsrc/$K copy)" > "$OUT/result.txt"; exit 0; }; fi
VF=$OLDPWD/research/data/validation/fixtures; mkdir -p "build/frontend/$K/comp" && cp "$VF/frontend/$K/comp/"* "build/frontend/$K/comp/" \
  && { [ "$F" = x2 ] || cp "$VF/frontend_$F/$K/comp/handshake_transformed.mlir" "build/frontend/$K/comp/handshake_transformed.mlir"; } \
  || { echo "status=FLOW-FAILED (fixture copy for $K $F)" > "$OUT/result.txt"; exit 0; }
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
