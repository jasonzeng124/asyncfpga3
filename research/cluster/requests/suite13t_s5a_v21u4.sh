#!/bin/bash
#CLUSTER array=1-48 cores=4 mem=32G time=720
# suite13t_s5a_v21u4 (FILED 2026-12-06 by research): counted-loop unrolling x4 instead of x2 (bdc/frontend.sh step 4d,
# FE_UNROLL_N=4; research/data/unroll4/README.md), as a flow A/B on flow v21, the 12 kernels step 4d unrolls x seeds 1-4.
# Why: on v20's partial headline (ouredge38_v20 + dynedge38_v20s, the GLS edge) four of these are above 1.5x Dynamatic:
# fold64 1.81, xorshift 1.72, countloop 1.65, twoloops 1.59. A trip pays the ring's per-token four-phase floor (~9 ns on
# this fabric, research/data/single_loop) once; x4 shares it over four iterations. On the single-loop collatz testbed the
# predicated x4 form went 9.89 -> 8.01 ns per iteration from x2 (research/data/sizefix). x4 was never tried in the flow.
# Arm: flow v21 + the x4 fixture (research/data/unroll4/fixtures, md5 checked; HEAD's frontend.sh with FE_UNROLL_N=4,
# each kernel in a fresh tree; none has an LSQ). RTL against the C (rtl4.sh: the flow's own vectors and oracle, plain /
# flow v21's knobs / 500 ps per arc): 12 / 12 PASS in all three modes.
# Control: flow v20's (= v21's) x2 route of the same (kernel, seed), research/data/suite/board/v20 spec sources (48 / 48,
# all rw=none: control_v20.txt).
# PREDICTION, written before any route: every task PASS rule-clean. RTL at 500 ps per arc, x4 / x2 call cycles (crude):
# brhash 0.985, countloop 0.916, fold64 0.990, horner 0.950, iterative_sqrt 0.998, lfsrfind 0.972, nest3 0.845, nested 0.951, quadrec 0.899, twoloops 0.963, varshift 1.142, xorshift 0.975; geomean 0.963. Routed: call latency geomean -8 % (0 .. -18) against the x2 routes; varshift slower
# (+5 .. +15 %); the remainder loop (up to 3 rolled iterations) eats into short calls.
# Decision rule: x4 becomes step 4d's count (no knob) if the geomean over the 48 pairs is <= -5 % and no kernel's mean is
# worse than +3 %; otherwise a negative result, with the per-kernel reasons.
# Local checks before filing (this file, a worktree at d68ea10c11, 2026-12-06, AFTER the prediction above was written):
# task 1 (countloop s1) iteration 0 routed: P = 25081 ps per 4-iteration trip (6.3 ns per iteration against v20 s1's
# x2 14213 per 2: -12 %), EQUIVALENT; task 5 (xorshift s1), the whole task: PASS 4/4 rule-CLEAN, EQUIVALENT, ffmux-clean,
# call latency 9864 ns against v20 s1's 15042 (-34.4 %; P 18320 per 4 against 14672 per 2). One seed each.
KS=(countloop countloop countloop countloop xorshift xorshift xorshift xorshift fold64 fold64 fold64 fold64 twoloops twoloops twoloops twoloops brhash brhash brhash brhash horner horner horner horner iterative_sqrt iterative_sqrt iterative_sqrt iterative_sqrt lfsrfind lfsrfind lfsrfind lfsrfind nest3 nest3 nest3 nest3 nested nested nested nested quadrec quadrec quadrec quadrec varshift varshift varshift varshift)
SS=(1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4)
RQ=suite13t_s5a_v21u4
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
FX=research/data/unroll4/fixtures/$K.mlir; FXD=build/frontend/$K/comp
[ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
want=$(grep " $K.mlir\$" research/data/unroll4/fixtures/md5.txt | cut -c1-32)
cp "$FX" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
[ -n "$want" ] && [ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-32)" = "$want" ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the unrolled one gets a row "none", as every
# control route of these kernels had (rw=none, 48 / 48)
printf '%s\t%s\tnone\t-\t-\tunroll4\n' "$want" "$K" >> research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
echo "$RQ kernel $K seed $S (flow v21 + the x4 fixture FE_UNROLL_N=4; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v21u4/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v21u4/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
