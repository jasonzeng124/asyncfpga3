#!/bin/bash
#CLUSTER array=1-48 cores=2 mem=16G time=720
# suite13t_s5a_v24u4r (FILED 2026-12-07 by research): a REPLICATION A/B of x4 counted-loop unrolling on the kernels a
# structural criterion selects, on placer seeds 5-8 that no x2 / x4 route has used.
# The criterion (fitted on suite13t_s5a_v21u4's seeds 1-4, so in-sample there): O share >= 0.5, where O share = the
# part of the x2 route's timed critical cycle (auto/cyc_I.txt) that is per-trip loop overhead (the header's mux /
# merge, the latch exit test and its counter, the steers it controls, links classed by their producer), the rest being
# the body's datapath. The model per iteration x4 / x2 = 1 - O/2 (no free parameter). Over seeds 1-4: Spearman 0.95
# against the measured x4 / x2 call latency on the 8 kernels whose cycle is readable; O >= 0.5 picks exactly the 4 of
# them that gained >= 14 % (countloop, xorshift, twoloops, quadrec). Analysis: /tmp scripts, summary in
# research/data/unroll4/README.md ("A structural criterion").
# Arms (tasks 1-24 x4, 25-48 x2; flow v24 = suite13t_s5a_v23mc's env + BDC_STORE_LOOPTOKEN_MC=1, which changes no
# scalar kernel): x4 = research/data/unroll4/fixtures/K.mlir (HEAD's frontend with FE_UNROLL_N=4 makes the same bytes:
# checked 6 / 6 at 7499bf11c8), memo row rw=none as in v21u4; x2 = the flow's own fixture (cloud/fixtures/frontend).
# Selected: countloop xorshift twoloops quadrec. Negative controls (the criterion says x2): lfsrfind (O 0.44, the
# nearest) and varshift (O 0.17, the one x4 loss).
# Local check before filing (this file at 9106b433d0, two worktrees, npnr_a18, 2026-12-07 22:48-23:5x UTC): TASK 1
#   (countloop x4 s5) and TASK 25 (countloop x2 s5) both took their fixture (x4 md5 check / x2 cmp), routed iteration 0
#   and reached the search phase (P 24979 -> 15468 and 19514 -> 14443 ps); the draws were still to run at filing.
# PREDICTION, written before filing (pre-registered pass conditions, per kernel the mean over seeds 5-8 of x4 / x2 - 1
# in lat_call_sum_ns, clean pairs):
#   countloop about -32 %, xorshift about -36 %, twoloops about -30 %, quadrec about -21 % (seeds 1-4's means): each
#   selected kernel's mean <= -14 % and no seed >= 0; lfsrfind's mean above -14 %; varshift's mean >= 0. Also: the
#   new x2 routes' O share reproduces the selection (>= 0.5 for the 4, < 0.5 for the 2).
#   If all hold, flow v25 = v24 with the x4 fixture for the kernels whose O share >= 0.5 (and their x4 routes from
#   this A/B); the Dynamatic side then needs its own run on the x4 input (the headline compares on the same input).
KS=(countloop countloop countloop countloop xorshift xorshift xorshift xorshift twoloops twoloops twoloops twoloops quadrec quadrec quadrec quadrec lfsrfind lfsrfind lfsrfind lfsrfind varshift varshift varshift varshift countloop countloop countloop countloop xorshift xorshift xorshift xorshift twoloops twoloops twoloops twoloops quadrec quadrec quadrec quadrec lfsrfind lfsrfind lfsrfind lfsrfind varshift varshift varshift varshift)
SS=(5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8)
AS=(x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2)
RQ=suite13t_s5a_v24u4r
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
A=${AS[$(( TASK - 1 ))]}
grep -q "BDC_STORE_LOOPTOKEN_MC" bdc/emit.py && grep -qF '"$I" -ge 3' research/tools/inplace/size_step.sh || { echo "status=FLOW-FAILED (not flow v24's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
if [ "$A" = x4 ]; then
  FX=research/data/unroll4/fixtures/$K.mlir
  want=$(grep " $K.mlir\$" research/data/unroll4/fixtures/md5.txt | cut -c1-32)
  cp "$FX" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
  [ -n "$want" ] && [ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-32)" = "$want" ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
  printf '%s\t%s\tnone\t-\t-\tunroll4\n' "$want" "$K" >> research/data/autorw/cache_v11.tsv
else
  cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (build/frontend/$K is not the flow's x2 fixture)" > "$OUT/result.txt"; exit 0; }
fi
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the unrolled one gets a row "none", as every
# control route of these kernels had (rw=none, 48 / 48)
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24 (no effect on these scalar kernels)
echo "$RQ kernel $K seed $S arm $A (flow v24, the $A fixture; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v24u4r/${K}_${S}_$A
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v24u4r/${K}_${S}_$A ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
