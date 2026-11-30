#!/bin/bash
#CLUSTER array=1-46 cores=2 mem=16G time=240
# npnr A/B, arm TFC: flow v14 to the letter (research/cluster/requests/suite13t_s5a_v14_1b.sh's exports, suite_one.sh
# K S 4 4) on its 46 judged seed-1 kernels, with nextpnr = $SHARED/npnr/tc/a10 (np_build_a10) and NO event-graph
# template: LUT pin delays + the A6 pass + template-free DPATH (NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1: the
# connections on the path that sets each line's length are critical) + NEXTPNR_ASYNC_CTRL=0.95 (every handshake
# connection gets criticality 0.95). Arm TF (the same without CTRL, tc/a8) is its control. Why CTRL: the falling
# edges and the acknowledges are on the cycle every iteration and no line is sized against them (26 % of test_stdint's
# DPATH cycle), and without a template nothing else gives them a weight: locally, TF on collatz s1 built an untrimmed
# P of 19517 ps against v14's 16384 (+19 %); screens on test_stdint s1 (seeds 1, 2) cut the falling part 1.7-2.0 ns
# with CTRL 0.95, to the template's level.
# Exports: v14_1b's plus AUTO_PNR_RETRY=1 (v14_1a's: a placer validity defect is retried with the next seed).
# Controls: flow v14's own seed-1 results; arm TF (CTRL off); arm PATD (template kernels: template vs CTRL).
# PREDICTION (before any task): geomean P (or call latency) / v14 -4 .. -10 % over the 46, PASS counts unchanged; no
# kernel worse than +8 %; on the 27 with a template within +-4 % of arm PATD.
set -uo pipefail
ARM=tfc
KNOBS="NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95"
KS=(binary_search cmpchain collatz collatz64 divmodu dot2 fill fir gather horner if_convert if_loop_1 if_loop_2 iir image_resize ipow iterative_sqrt lfsrfind loop_path memsum mul_example nested_loop quadrec share_test_1 share_test_2 simple_example_1 single_loop spmv sqrtsub stencil_2d straight sumi3_mem test_bitint test_bool_array test_flatten_array test_int16 test_loop_free test_memory_1 test_memory_2 test_stdint twoloops unused_arg varshift vector_rescale while_loop_3 xorshift)
K=${KS[$(( TASK - 1 + 0 ))]}; S=1
NT=$SHARED/npnr/tc/a10
# np_build_a10 is filed before this arm; should this arm start first, its tasks wait for the toolchain (up to an hour)
for i in $(seq 1 60); do [ -x "$NT/openxc7/bin/nextpnr-xilinx" ] && break; sleep 60; done
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "npnr A/B $ARM: no toolchain at \$SHARED/npnr/tc/a10 (np_build_a10 not done)" > "$OUT/task.txt"; exit 1; }
# tc/a10 must carry the handshake criticality (np_build_a10's binary)
grep -aq "handshake connections at" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "npnr A/B $ARM: tc/a10 has no NEXTPNR_ASYNC_CTRL" > "$OUT/task.txt"; exit 1; }
NSHA=$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)
export TC=$NT
for kv in $KNOBS; do export "$kv"; done
unset NEXTPNR_ASYNC_GRAPH
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=3600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m36 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1
echo "npnr A/B arm $ARM: kernel $K seed $S (flow v14 + tc/a10 nextpnr $NSHA, $KNOBS)" > "$OUT/task.txt"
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
grep -ah "LUT pin delays\|LUT A6\|async-dpath: template-free: call 1:\|Max frequency for clock 'fclk0" "$RUNS"/wt/*/cells/build/hw/${K}_bench_gen/pnr.log 2>/dev/null | tail -6 > "$OUT/npnr_log.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
if grep -q "status=" "$OUT/result.txt" 2>/dev/null; then rm -rf "$ST"; else save; fi
exit 0
