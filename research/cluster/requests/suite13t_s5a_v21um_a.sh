#!/bin/bash
#CLUSTER array=1-40 cores=4 mem=32G time=720
# suite13t_s5a_v21um_a (FILED 2026-12-06 by research): PROGRAM, owner 2026-12-06 03:50 UTC ("surely you can just chain arbiters"), the
# step after the tree: fe_unroll's memory refusal dropped (FE_UNROLL_MEMOK=1, bdc/frontend.sh falling back to the rolled form
# where Dynamatic then places an LSQ), as a flow A/B on flow v21, seeds 1-2 of the 20 suite kernels whose fixture changes
# and still emits (research/data/unrollmem/README.md; the 21st, image_resize, is suite13t_s5a_v21bk's arm byte for byte).
# Arm: flow v21 + the unrolled fixture (research/data/unrollmem/fixtures, md5 checked; HEAD's frontend.sh with the knob
# reproduces all 21 byte for byte) + BDC_MEM_BANK=1. 14 kernels take the arbiter tree for the copies' accessors; the 5 whose
# rolled form had a load / store pair on the RAM's two ports (mul_example share_test_2 test_stdint vector_rescale
# video_filter) get BDC_MEM_BANK's two parity banks instead, each a 2PORT pair (the knob changes exactly these among the
# 25 unrolled fixtures). RTL against the C (rtl_bench, every array, flow v21's knobs, 0 and 500 ps per arc): 21 / 21 PASS,
# no order / exclusivity / collision line; negative controls: keepbit FAILS (memory wrong) on all 6 banked, nochain fires
# the order monitor on 9.
# Control: flow v20's (= v21's) route of the same (kernel, seed), research/data/suite/board/v20/K_sS.spec's source result.
# PREDICTION, written before any route: every task PASS rule-clean. RTL at 500 ps per arc, unrolled / rolled call cycles
# (the only predictor run; crude): binary_search 0.81, dot2 0.86, fir 0.86, gather 1.30, if_loop_1 0.89, if_loop_2 0.77, iir 0.83, memsum 1.29, mul_example 0.51, share_test_1 0.77, share_test_2 0.51, sobel 0.80, spmv 1.07, stencil_2d 0.84, sumi3_mem 0.65, test_bitint 0.75, test_flatten_array 0.66, test_stdint 0.52, vector_rescale 0.50, video_filter 0.50.
# Routed: the banked five -35 % (-20 .. -50) call latency; the tree kernels geomean -12 % (0 .. -25), with gather, memsum
# (a 3-way tree on a port that had no arbiter: two copies and the remainder) and spmv slower (+5 .. +30 %); all 20 geomean
# -18 % (-8 .. -30). A tree level costs 3.1 ns per access (SLOW_MIN, 2.9-3.3 over 4 routes; research/data/tree).
# Decision rule (with part b): (1) the lift lands (frontend FE_UNROLL_MEMOK=1 + BDC_MEM_BANK=1 as the flow's) if
# the geomean over all pairs is <= -10 % and no kernel's mean is worse than +5 %; (2) otherwise, the banked class alone (bdc
# banks the unrolled controller; structural) by the same rule, image_resize's v21bk pairs included; the tree kernels that
# lost then get a structural reason before any rule for them.
# Local check before filing (this file, TASK=1 = binary_search s1, a worktree at 4e75e318b8, 2026-12-06 06:1x UTC): iteration
# 0 routed, P = 56931 ps per trip on the auto marker (2 iterations: 28.5 ns per iteration against v20 s1's 27717 per trip,
# about +3 %, worse than its RTL-500 ratio 0.81), EQUIVALENT, ffmux-clean; the loop goes on (call latency is the A/B's number).
KS=(binary_search binary_search dot2 dot2 fir fir gather gather if_loop_1 if_loop_1 if_loop_2 if_loop_2 iir iir memsum memsum share_test_1 share_test_1 sobel sobel spmv spmv stencil_2d stencil_2d sumi3_mem sumi3_mem test_bitint test_bitint test_flatten_array test_flatten_array mul_example mul_example share_test_2 share_test_2 test_stdint test_stdint vector_rescale vector_rescale video_filter video_filter)
SS=(1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2 1 2)
RQ=suite13t_s5a_v21um_a
set -uo pipefail
rm -rf research/data/eventgraph/graphs/su_*   # flow v17: no committed graph files under a flow route's name (header)
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not the binary v19 was filed for, 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
NK=${#KS[@]}
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}
# the tree and the bank are in HEAD's bdc (the flow builds in worktrees at HEAD)
grep -q '_emit_port_arb_tree' bdc/mem.py && grep -q 'def _bank_plan' bdc/emit.py || { echo "status=FLOW-FAILED (bdc lacks the arbiter tree / the bank)" > "$OUT/result.txt"; exit 0; }
FX=research/data/unrollmem/fixtures/$K.mlir; FXD=build/frontend/$K/comp
[ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
want=$(grep " $K.mlir\$" research/data/unrollmem/fixtures/md5.txt | cut -c1-32)
cp "$FX" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
[ -n "$want" ] && [ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-32)" = "$want" ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the unrolled one gets a row "none", as every
# control route of these kernels had (rw=none(memo@5b4c68912), all 83 found)
printf '%s\t%s\tnone\t-\t-\tunrollmem\n' "$want" "$K" >> research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_MEM_BANK=1
echo "$RQ kernel $K seed $S (flow v21 + the unrolled fixture FE_UNROLL_MEMOK=1 + BDC_MEM_BANK=1; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v21um/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v21um/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase (flow v18 on)
research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
kill $BG 2>/dev/null; wait $BG 2>/dev/null
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
it=$(grep -oP 'it=\K[0-9]+' "$OUT/result.txt" 2>/dev/null | head -1)
for c in 0.20 0.31; do
  f=$RUNS/ca/su_${K}_${S}_$it/rule_$c/soak.sdf
  [ -n "$it" ] && [ -f "$f" ] && python3 research/tools/caphold.py "$f" > "$OUT/caphold_$c.txt" 2>&1
done
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
if grep -q "status=" "$OUT/result.txt" 2>/dev/null; then rm -rf "$ST"; else save; fi
exit 0
