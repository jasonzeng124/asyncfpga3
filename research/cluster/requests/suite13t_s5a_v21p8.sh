#!/bin/bash
#CLUSTER array=1-36 cores=4 mem=32G time=720
# suite13t_s5a_v21p8 (FILED 2026-12-06 by research): the predicated form at K = 8 copies per trip instead of 4 (bdc/frontend.sh
# step 4e, FE_PRED_K=8; research/data/pred8/README.md), as a flow A/B on flow v21, the 9 predicated kernels x seeds 1-4.
# Why: collatz64 (2.57x Dynamatic on v20's partial headline, the worst kernel) and collatz (1.63x) are predicated loops; a
# trip pays the ring's per-token floor once, and K = 8 shares it over twice the iterations.
# Arm: flow v21 + the K = 8 fixture (research/data/pred8/fixtures, md5 checked; HEAD's frontend.sh with FE_PRED_K=8; no LSQ).
# RTL against the C (rtl8.sh: the flow's own vectors and oracle; plain / flow / 500 ps): 9 / 9 PASS.
# Control: flow v20's K = 4 route of the same (kernel, seed) (v18pr's arm and v20pr_r: research/data/suite/board/v20 spec
# sources, 36 / 36 rw=none(memo@predicate); control_v20.txt). The control's export line is v18pr's: the same as this one but
# without AUTO_PNR_RETRY=1 (acts only when a place-and-route fails) and with the memo file research/data/predicate/cache_pr.tsv
# (both give "none").
# PREDICTION, written before any route (research/data/pred8/README.md, 3ca0537389): RTL at 500 ps per arc, K8 / K4 call cycles:
# branchloop 1.172, collatz 0.943, collatz64 0.949, gcd 1.379, ipow 1.157, isprime 1.022, iterative_division 0.898, sqrtsub 0.921, while_loop_3 1.286; geomean 1.069 -- "a global K = 8 is not predicted to pass". The loops with few iterations per call (gcd,
# while_loop_3, branchloop, ipow) lose: an exit trip wastes up to 7 copies in series.
# Local probes AFTER that prediction (this file, a worktree at 3ca0537389): collatz s1, the whole task: PASS 4/4 rule-CLEAN,
# EQUIVALENT, call latency 13788 ns against v20's 15318 (-10.0 %); collatz64 s1 iteration 0: P 80491 ps per 8-copy trip,
# 10.1 ns per iteration against v20's 12.2 (-18 %), EQUIVALENT. The same predictor said xorshift / countloop x4 0.975 / 0.916
# and they routed -34 / -31 % (research/data/unroll4): it understates these structural changes, so this A/B measures.
# Decision rule: K = 8 becomes step 4e's K (no knob) if the geomean over the 36 pairs is <= -5 % and no kernel's mean is worse
# than +3 %; otherwise a negative result, with the per-kernel numbers for a structural criterion (no kernel names).
KS=(collatz64 collatz64 collatz64 collatz64 collatz collatz collatz collatz gcd gcd gcd gcd isprime isprime isprime isprime iterative_division iterative_division iterative_division iterative_division sqrtsub sqrtsub sqrtsub sqrtsub ipow ipow ipow ipow branchloop branchloop branchloop branchloop while_loop_3 while_loop_3 while_loop_3 while_loop_3)
SS=(1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4)
RQ=suite13t_s5a_v21p8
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
FX=research/data/pred8/fixtures/$K.mlir; FXD=build/frontend/$K/comp
[ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
want=$(grep " $K.mlir\$" research/data/pred8/fixtures/md5.txt | cut -c1-32)
cp "$FX" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
[ -n "$want" ] && [ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-32)" = "$want" ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the unrolled one gets a row "none", as every
# control route of these kernels had (rw=none, 36 / 36)
printf '%s\t%s\tnone\t-\t-\tpred8\n' "$want" "$K" >> research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
echo "$RQ kernel $K seed $S (flow v21 + the K = 8 predicated fixture FE_PRED_K=8; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v21p8/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v21p8/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
