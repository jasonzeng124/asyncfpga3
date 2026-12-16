#!/bin/bash
#CLUSTER array=1-4 cores=4 mem=32G time=720
# suite13t_s5a_v21pd (FILED 2026-12-06 by research): fill's predicated x2 form with its dead-on-exit holds removed
# (research/data/deadsel/README.md), as a flow A/B on flow v21 + BDC_PSTORE=1 against suite13t_s5a_v21ps's arm (the same
# body, the same seeds). fill is the headline's worst kernel (2.97x Dynamatic on v20); the two-store form takes ~21 % off
# (v21ps: 1386 / 1326 / 1404 ns on seeds 2-4 against v20's 1794 / 1752 / 1698; s1 local 1476 against 1884).
# Why: on v21ps's s1 route (local, P = 24411 ps per 2-iteration trip) the critical cycle is the hold of x (select4,
# x = go ? x2 : x1: 5421 ps of matched delay + 1952 wire) and j's mask (andi1, j = (j1 + (7 & m)) & 31): 56 arcs, 1 token.
# When go = 0 the loop exits (i + 1 >= n, so i + 2 > n; n <= INT_MAX, no wrap), and x and j are neither returned nor read
# by the exit test: their holds are dead. fill_x2d.c advances both unconditionally (x = x2; j = (j1 + 7) & 31); s, which is
# returned, keeps its mask.
# Checks: C (eq.c, gcc -fwrapv) 592 / 592 cases equal to the original fill; negative control (s unmasked too) differs on
# 279 / 592. Fixture: fill_x2.c's recipe (frontend + dyn_forcemc.sh) reproduces fill_x2_forcemc.mlir byte for byte; the d
# form has 3 selects (5 before), no LSQ; BDC_PSTORE takes its store pair as before. RTL against the ORIGINAL C (rtl.sh,
# every array, kernels/fill/vec.hex): plain / flow (v21 + BDC_PSTORE=1, 2 runs per call) / flow500 PASS 5/5; the negative
# control's fixture FAILS 3/5 (the odd n).
# PREDICTION, written before any route: every task PASS rule-clean; P per trip -25 % (-10 .. -35) and call latency -15 %
# (-5 .. -30) against v21ps's same seed. The next ring is x's own recurrence (two xor-shift-adds in series) or the loop's
# control ring.
# Decision rule: if the mean is <= -5 % with no seed worse than v21ps's, the dead-on-exit rule (a handed-on value that is
# not returned and not read by the exit test gets no hold) goes into the predicated form's generator by the usual A/B;
# otherwise a negative result.
# Local check before filing (this file, TASK=1 = fill s1, a worktree at 74f43e3d0c, 2026-12-06): the whole task ran here:
# PASS 4/4 draws rule-CLEAN, EQUIVALENT, ffmux-clean, rw=none(memo@deadsel), call latency 1182 ns against v21ps s1's 1476
# (-19.9 %; v20's 1884: -37.3 %). P=NA: the eventgraph's cycle decomposition failed on this route (cycdecomp.py traceback),
# as on v21ps's farm seeds 2-4 (P=NA there too); the draws, rule and bits do not use it.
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
KS=(fill fill fill fill)
SS=(1 2 3 4)
NK=${#KS[@]}
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}
# BDC_PSTORE is in HEAD's bdc (the flow builds in worktrees at HEAD: an applied patch would not reach them)
grep -q 'def pstore_rewrite' bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py lacks BDC_PSTORE)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/fill/comp; [ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
cp research/data/deadsel/fill_x2d_forcemc.mlir "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
[ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-12)" = fc3b30846e69 ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the new one gets a row "none" (no rewrite,
# the fixture built as it is; formal's passes not run on it, marked storepred as v20's predicated rows are marked predicate)
printf 'fc3b30846e69cba871d3e85e5757767e\tfill\tnone\t-\t-\tdeadsel\n' >> research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_PSTORE=1
echo "suite13t_s5a_v21pd kernel $K seed $S (flow v21 + BDC_PSTORE=1 + fill_x2d fixture: dead-on-exit x / j, two stores on two RAM ports; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v21pd/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v21pd/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
