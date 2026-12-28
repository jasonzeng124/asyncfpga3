#!/bin/bash
# v32_dynroute.sh -- one task of flow v32's Dynamatic side under the STATIC headline (owner 2026-12-22 22:38: both sides
# timed statically; no edge search is filed for a new flow version): Dynamatic's ROUTE on the SAME input as ours where an
# ADOPTED frontend step changed a kernel's fixture (form-matched rule), with its static timing. v32_dyn.sh up to its edge,
# i.e. vdyn.sh's checks and 8acc13adfc's tools (the committed fixture = the staged export's input = the line's md5; the
# manifest; v32_check; toolchain.sh at HEAD and at 8acc13adfc), then build38.sh + gls38.sh (8acc13adfc's: the same route
# and prjxray SDF run38.sh makes), then the five STA columns exactly as 8acc13adfc's edge38.sh computes them (its lines,
# verbatim), with research/tools/suite/dyn_sta.py of 8acc13adfc (comparable with every Dynamatic row so far) AND of this
# checkout (helper sta's arc fixes, PROGRAM 22:38 "close the holes", once they land). No GLS run, no edge search.
# Task N = line N of research/data/v32/dyn_tasks.txt. Result: status=ROUTED|BUILD-FAILED|GLS-FAILED|FLOW-FAILED kernel seed
# form, the STA columns of both dyn_sta.py's, the route's sdf / prjxray sdf / fasm md5s; OUT/ keeps sta*.txt and the json.
set -uo pipefail
NAME=${RQ:-v32dr}
read -r K S F G FXM < <(grep -v '^#' research/data/v32/dyn_tasks.txt | sed -n "${TASK}p")
[ -n "${K:-}" ] && [ -n "${S:-}" ] && [ -n "${F:-}" ] && [ -n "${FXM:-}" ] || { echo "status=FLOW-FAILED task=$TASK (no line $TASK in research/data/v32/dyn_tasks.txt)" > "$OUT/result.txt"; exit 0; }
SUF=; [ "$F" = x2 ] || SUF=_$F
echo "$NAME task $TASK: kernel $K seed $S form $F group $G input $FXM (flow v32 = v30 + x8 form (u8m) + M3 + $(head -1 research/data/v32/ADOPTED) at $(git rev-parse --short HEAD 2>/dev/null))" > "$OUT/task.txt"
if [ "$G" = val ]; then VF0=research/data/validation/fixtures; else VF0=cloud/fixtures; fi
CF=$VF0/frontend$SUF/$K/comp/handshake_transformed.mlir
[ "$(md5sum < "$CF" 2>/dev/null | cut -c1-8)" = "$FXM" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S form=$F (the committed fixture $CF is $(md5sum < "$CF" 2>/dev/null | cut -c1-8), v32's input is $FXM)" > "$OUT/result.txt"; exit 0; }
FR=$SHARED/dyn38/front_v32$SUF
MF=research/data/v32/dyn/front_v32${SUF}_manifest.sha256
grep " \./$K/" "$MF" > "$RUNS/manifest_$K.sha256"
[ -s "$RUNS/manifest_$K.sha256" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S form=$F (no manifest lines for $K)" > "$OUT/result.txt"; exit 0; }
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S form=$F (staged export at \$SHARED/dyn38/front_v32$SUF/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
[ "$(cat "$FR/$K/input_md5.txt" 2>/dev/null)" = "$FXM" ] || { echo "status=FLOW-FAILED kernel=$K seed=$S form=$F (the staged export's input is $(cat "$FR/$K/input_md5.txt" 2>/dev/null), v32's is $FXM)" > "$OUT/result.txt"; exit 0; }
. research/data/v32/v32_code.sh
why=$(v32_check) || { echo "status=FLOW-FAILED kernel=$K seed=$S form=$F ($why)" > "$OUT/result.txt"; exit 0; }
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
VF=$OLDPWD/$VF0; mkdir -p "build/frontend/$K/comp" && cp "$VF/frontend/$K/comp/"* "build/frontend/$K/comp/" \
  && { [ "$F" = x2 ] || cp "$VF/frontend_$F/$K/comp/handshake_transformed.mlir" "build/frontend/$K/comp/handshake_transformed.mlir"; } \
  || { echo "status=FLOW-FAILED (fixture copy for $K $F)" > "$OUT/result.txt"; exit 0; }
echo "nextpnr $(sha256sum "${TC:-$HOME/dev2/lib/fpgatoolchain}"/openxc7/bin/nextpnr-xilinx | cut -c1-16)" >> "$OUT/task.txt"
W=$RUNS/dyn38/${K}_s$S; mkdir -p "$W"; D8=research/tools/dyn38
ph() { echo "$1 $(( $(date +%s) - T0 ))" >> "$OUT/phases.txt"; T0=$(date +%s); }
: > "$OUT/phases.txt"; T0=$(date +%s)
"$D8/build38.sh" "$FR/$K" "$K" "$W" "$S" > "$W/build.log" 2>&1 \
  || { echo "status=BUILD-FAILED kernel=$K seed=$S form=$F $(tail -1 "$W/build.log" | cut -c1-150)" > "$OUT/result.txt"; tail -20 "$W/build.log" > "$OUT/build_tail.txt"; exit 0; }
ph build
"$D8/gls38.sh" "$W" "$W/gls" > "$W/gls.log" 2>&1 \
  || { echo "status=GLS-FAILED kernel=$K seed=$S form=$F $(tail -1 "$W/gls.log" | cut -c1-150)" > "$OUT/result.txt"; tail -20 "$W/gls.log" > "$OUT/gls_tail.txt"; exit 0; }
ph gls_build
# the STA columns: 8acc13adfc's edge38.sh lines (nextpnr's period; dyn_sta.py on nextpnr's SDF; prjxray SLOW_MAX; meas at
# dyn_corner.sh's band; meas at the GLS band, with --paths 1 and its json), once per dyn_sta.py
B=$W
F_=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$B/route/pnr.log" | tail -1)
pn=$(python3 -c "print('%.1f' % (1e6 / $F_))")
cols() { local STA=$1 tag=$2 sn sm ma mb
  sn=$(python3 "$STA" "$B/route/dynsil_top.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
  sm=$(python3 "$STA" "$B/gls/xray.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
  ma=$(python3 "$STA" "$B/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32 --paths 0 | grep -oP '(?<=period_ps )\S+')
  python3 "$STA" "$B/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 \
      --paths 1 --json "$OUT/sta_meas_gls_$tag.json" > "$OUT/sta_$tag.txt"
  mb=$(grep -oP '(?<=period_ps )\S+' "$OUT/sta_$tag.txt" | head -1)
  echo "nextpnr $pn ps; dyn_sta ($tag): nextpnr SDF $sn, prjxray SLOW_MAX $sm, meas (dyn_corner) $ma, meas (GLS band) $mb" >> "$OUT/sta_$tag.txt"
  echo "${tag}_sta_nextpnr_sdf_ps=$sn ${tag}_sta_slowmax_ps=$sm ${tag}_sta_meas_dyncorner_ps=$ma ${tag}_sta_meas_gls_ps=$mb"; }
C8=$(cols "$PWD/research/tools/suite/dyn_sta.py" at8acc13)
CH=$(cols "$OLDPWD/research/tools/suite/dyn_sta.py" head)
ph sta
md() { md5sum 2>/dev/null < "$1" | cut -c1-8; }
echo "status=ROUTED kernel=$K seed=$S form=$F nextpnr_ps=$pn $C8 $CH dyn_sta_head=$(git -C "$OLDPWD" rev-parse --short HEAD:research/tools/suite/dyn_sta.py) route_sdf=$(md "$B/route/dynsil_top.sdf") xray_sdf=$(md "$B/gls/xray.sdf") fasm=$(md "$(ls "$B"/route/*.fasm 2>/dev/null | head -1)") nextpnr=$(head -1 "$W/toolchain.txt" 2>/dev/null | cut -d' ' -f2)" > "$OUT/result.txt"
cp "$W/toolchain.txt" "$OUT/toolchain_route.txt" 2>/dev/null; cp "$B/route/route.txt" "$OUT/route.txt" 2>/dev/null
cp "$B/route/fasm_audit.log" "$OUT/fasm_audit.log" 2>/dev/null; cp "$B/gls/provenance.txt" "$OUT/gls_provenance.txt" 2>/dev/null
# the two SDFs the STA reads (gzip), so a later dyn_sta.py (helper sta's arc fixes) re-times this route without rebuilding it
gzip -c "$B/route/dynsil_top.sdf" > "$OUT/dynsil_top.sdf.gz" 2>/dev/null; gzip -c "$B/gls/xray.sdf" > "$OUT/xray.sdf.gz" 2>/dev/null
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
