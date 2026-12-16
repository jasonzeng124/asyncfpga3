#!/bin/bash
#CLUSTER array=1-147 cores=7 mem=16G time=720
# smax_dyn (research): DYNAMATIC's GLS edge at prjxray's SLOW_MAX on the routes of flow v25's headline row -- the other half
# of the SLOW_MAX column (PROGRAM 2026-12-03 20:30); ours is smax_ours, at this same checkout and the same band.
# Tasks 1-146: research/data/headline38/smax/tasks_dyn.txt (dyn_v25.tsv's 146 OK rows: kernel, placer seed, the staged
# export it was built from -- $SHARED/dyn38/front (rolled), front_v20 (v20's predicated / x2 input), front_v22 (v22's), front_u4
# (the x4 input) -- and WRAP38_PORTB for image_resize as dynedge38_v22pb). research/tools/dyn38/run38.sh with
# DYNSIL_BAND=1.0 and every cell 1.0: gls38.sh annotates at band 1.0 (= slow_max) and edge38.sh's ladder is set from the STA at
# that same band. The route is rebuilt from the seed with the image's nextpnr, as in every dynedge38 request.
# Runs at THIS checkout (not dynedge38_c's 8acc13adfc worktree), so both sides of the column share one GLS version.
# Task 147: CONTROL at the measured band (DYNSIL_BAND unset) on fill s1 (front_v22): must give dynedge38_v22pb task 5's /
# dyn_v25.tsv's edge 9605 ps (first fail 9580) -- this checkout's GLS gives the meas column's numbers.
# PREDICTION: written in smax_ours.sh (one prediction for the column). Every task OK with both negative controls failing;
# Dynamatic's SLOW_MAX edge / its meas edge 3.3-4.3 per kernel (its paths are LUT + wire + CARRY4).
# CORRECTION: about 1.8-2.1, not 3.3-4.3 (smax_ours.sh's correction: the band is measured from FAST_MIN). Local check here:
#   task 1 (binary_search s1) OK edge 12420 first fail 12395, negctl FAIL, flip ok; task 147 (meas control) OK edge 9605 /
#   first fail 9580 = dyn_v25.tsv's row.
set -uo pipefail
NAME=smax_dyn
if [ "$TASK" = 147 ]; then K=fill; S=1; FRN=front_v22; PB=0; unset DYNSIL_BAND DYNSIL_BAND_CELL
else
  IFS=$'\t' read -r K S FRN PB ST < <(grep -v '^#' research/data/headline38/smax/tasks_dyn.txt | sed -n "${TASK}p")
  export DYNSIL_BAND=1.0 DYNSIL_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0
fi
[ -n "${K:-}" ] || { echo "status=FLOW-FAILED task=$TASK (no row)" > "$OUT/result.txt"; exit 0; }
if [ "$PB" = 1 ]; then export WRAP38_PORTB=1; else unset WRAP38_PORTB; fi
case "$FRN" in front) MF=research/data/dynsil/k38/front_manifest.sha256;; *) MF=research/data/dynsame/${FRN}_manifest.sha256;; esac
echo "$NAME task $TASK: kernel $K seed $S front $FRN WRAP38_PORTB=${WRAP38_PORTB:-unset} DYNSIL_BAND=${DYNSIL_BAND:-unset}" > "$OUT/task.txt"
FR=$SHARED/dyn38/$FRN
grep " \./$K/" "$MF" > "$RUNS/manifest_$K.sha256"
[ -s "$RUNS/manifest_$K.sha256" ] && ( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export \$SHARED/dyn38/$FRN/$K differs from $MF)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh)" > "$OUT/result.txt"; exit 0; }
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
sed -i "1s/\$/ band=${DYNSIL_BAND:-meas}/" "$OUT/result.txt"
exit 0
