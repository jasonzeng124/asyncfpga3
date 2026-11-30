#!/bin/bash
#CLUSTER array=1-46 cores=2 mem=16G time=240
# npnr A/B, arm TPDD = arm TPD (np_v14ab_tpd: flow v14 to the letter on its judged seed-1 kernels that have a template;
# LUT pin delays, A6 pass, cycle-time template, DPATH) + NEXTPNR_DIRECT=1, with nextpnr = $SHARED/npnr/tc/a12
# (np_build_a12). Why: each CLB output reaches 6 LUT input pins of its own CLB through one switch pip (LOGIC_OUTS ->
# IMUX; prjxray tile_type_INT_*: 144 per tile). A LUT -> LUT hop on one costs the judge ~100 ps into A6 and ~160 into
# A5, against ~270-330 in the same CLB without one and ~440 one CLB away (npnr/tools/lut_hops.py on a routed
# test_stdint). nextpnr priced every same-tile hop alike, so whether a critical hop got one was chance. a12 finds them
# in the routing graph and prices them in the placement estimate (the SA refinement after HeAP then moves critical
# sinks onto them); the A6 pass gives A6 to the input it helps most. Kernels without a template exit at once.
# Controls: arm TPD (the same without DIRECT, tc/a11); flow v14's own seed-1 results.
# PREDICTION (before any task): geomean P -3 .. -9 % against arm TPD where both PASS, PASS counts unchanged, no kernel
# worse than +6 % against TPD. Local evidence (test_stdint s1 at v14's sizes, untrimmed, the template graph timed
# with the routed delays, tc/x16 = this patch): 54630 -> 49300, 50803 -> 45965, 52208 -> 48105 ps on placer seeds
# 1-3 (-7.9 .. -9.8 %); the flow re-sizes the lines and keeps less than that.
set -uo pipefail
ARM=tpdd
KNOBS="NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_DIRECT=1"
KS=(binary_search cmpchain collatz collatz64 divmodu dot2 fill fir gather horner if_convert if_loop_1 if_loop_2 iir image_resize ipow iterative_sqrt lfsrfind loop_path memsum mul_example nested_loop quadrec share_test_1 share_test_2 simple_example_1 single_loop spmv sqrtsub stencil_2d straight sumi3_mem test_bitint test_bool_array test_flatten_array test_int16 test_loop_free test_memory_1 test_memory_2 test_stdint twoloops unused_arg varshift vector_rescale while_loop_3 xorshift)
K=${KS[$(( TASK - 1 + 0 ))]}; S=1
NT=$SHARED/npnr/tc/a12
# np_build_a12 is filed before this arm; should this arm start first, its tasks wait for the toolchain (up to an hour)
for i in $(seq 1 60); do [ -x "$NT/openxc7/bin/nextpnr-xilinx" ] && break; sleep 60; done
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "npnr A/B $ARM: no toolchain at \$SHARED/npnr/tc/a12 (np_build_a12 not done)" > "$OUT/task.txt"; exit 1; }
grep -aq "NEXTPNR_DIRECT" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "npnr A/B $ARM: tc/a12 is not np_build_a12's" > "$OUT/task.txt"; exit 1; }
NSHA=$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
[ -s "$SHARED/npnr/tmpl/v14s1/${K}_s1.tsv" ] || { echo "npnr A/B $ARM: kernel $K has no template: not run (see arm PATD)" > "$OUT/task.txt"; exit 0; }
export TC=$NT
for kv in $KNOBS; do export "$kv"; done
G=$SHARED/npnr/tmpl/v14s1/${K}_s1.tsv
if [ -s "$G" ]; then export NEXTPNR_ASYNC_GRAPH=$G; KNOBS="$KNOBS NEXTPNR_ASYNC_GRAPH=v14s1/${K}_s1.tsv"; fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=3600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m36 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36
echo "npnr A/B arm $ARM: kernel $K seed $S (flow v14 + tc/a12 nextpnr $NSHA, $KNOBS)" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
# results come back on a public branch: no farm path, user or node name in anything left in $OUT
R=$(pwd)
scrub() { find "$OUT" -type f | while read -r f; do sed -i "s|$NT|\$NPNR_TC|g; s|$SHARED|\$SHARED|g; s|$RUNS|\$RUNS|g; s|$R/||g" "$f"; done; }
trap scrub EXIT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "toolchain.sh FAILED" >> "$OUT/task.txt"; exit 1; }
# $SHARED state, as flow v14's request keeps it (a task past 240 min can be resumed by a later part with this body)
ST=$SHARED/state_np_ab_$ARM/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_np_ab_$ARM/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $BG 2>/dev/null; wait $BG 2>/dev/null
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
grep -ah "LUT pin delays\|LUT A6\|async-timing: .*after\|Max frequency for clock 'fclk0" "$RUNS"/wt/*/cells/build/hw/${K}_bench_gen/pnr.log 2>/dev/null | tail -6 > "$OUT/npnr_log.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
if grep -q "status=" "$OUT/result.txt" 2>/dev/null; then rm -rf "$ST"; else save; fi
exit 0
