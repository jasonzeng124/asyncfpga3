#!/bin/bash
#CLUSTER array=1-4 cores=4 mem=32G time=720
# suite13t_s5a_v21sgiv (2026-12-06 by research) -- RUN LOCALLY, NOT FILED, NEGATIVE: storegen's local request with the fixture
# swapped for fill_gen_iv.mlir (FE_PRED_IVTEST, research/data/storegen/README.md "IV-test exit"), tasks 1-4 in worktrees at
# 51fc0a47e5 with the fixture copied in, 2026-12-06 09:36-10:29 UTC. Results: ivtest/results/1-4. The header below is storegen's.
# suite13t_s5a_v21sg (2026-12-06 by research) -- RUN LOCALLY, NOT FILED ON THE FARM: tasks 1-4 on the research node, each in
# a worktree at 51fc0a47e5 with this file copied in (SHARED and RUNS of its own), while um_a / um_b / u4 waited for farm
# cores. The flow is deterministic per seed (v21ps's s1 made sdf 7a8dcd90 both here and on the farm). Results:
# research/data/storegen/results/1-4 and the README's RESULT.
# Was: suite13t_s5a_v21sg: fill's store-loop predicated form as the FRONTEND makes it
# (FE_PRED_STORE=1: bdc/fe_predicate.py, research/data/storegen/README.md), on flow v21 + BDC_PSTORE=1, whose pair is now
# PROVEN on disjoint RAM words (addr_bit0) instead of asserted. Both hand-written steps passed their A/Bs: two stores on two
# ports (v21ps, -21.5 % against v20) and dead-on-exit holds (v21pd: 1182 / 1128 / 1122 / 1152 ns on seeds 1-4, -35.6 %
# against v20's 1884 / 1794 / 1752 / 1698). Their rules put the form into the generator; this A/B measures the generator.
# The generated form: K = 2, raw phis, copy 2's store a[go ? j2 : j1] = go ? x2 : x1, the hold of s AFTER the loop (in
# the exit block), the go-chain as step 4e makes it. It differs from the hand form: j2 = ((j1 + 7) & 31) not
# (j + 14) & 31, i + 1 + 1 not i + 2, s held after the loop not by a mask, const_split.
# Checks: RTL against the ORIGINAL C (research/data/storegen/rtl.sh, oracle_mem.sh, every array) PASS 5/5 plain / flow /
# flow500; the negative control (FE_PRED_STORE=neg, the second store not held) FAILS 3/5 on the odd n; the proof's own
# negative control (j += 6: both addresses odd) is refused and the frontend falls back byte-identical to the knob unset.
# Census: of 111 fixtures only fill changes.
# RTL call cycles (flow v21 knobs + BDC_PSTORE=1): generated 715 at 500 ps per arc / 352 at 0 ps; the hand form (v21pd's
# fixture) 721 / 350.
# PREDICTION, written before any route: every task PASS rule-clean; call latency within +-5 % of v21pd's same seed (the
# RTL model puts the two forms 0.8 % apart), so -35 % (-28 .. -42) against v20's same seed.
# Decision rule: if all 4 PASS rule-clean, the mean against v20 is <= -20 % and no seed is worse than v20's, the frontend
# makes the form (FE_PRED_STORE=1) and bdc pairs it (BDC_PSTORE=1, the proof) in the next flow version; the hand form's
# numbers (v21pd) then stand only as a reference. Against v21pd: a mean worse by more than 5 % says the generator's form
# leaves time on the table, and the README's variants are where to look.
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
grep -q '_bdc_pstore_refused' bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py lacks BDC_PSTORE's proof)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/fill/comp; [ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
cp research/data/storegen/fill_gen_iv.mlir "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
[ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-12)" = 38956f3dd394 ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the new one gets a row "none" (no rewrite,
# the fixture built as it is; formal's passes not run on it, marked storegen as v20's predicated rows are marked predicate)
printf '38956f3dd39479c9cf6e2a2f22d88308\tfill\tnone\t-\t-\tstoregen_iv\n' >> research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_PSTORE=1
echo "suite13t_s5a_v21sgiv kernel $K seed $S (flow v21 + BDC_PSTORE=1 (proven) + the frontend-made fill_gen fixture (FE_PRED_STORE=1); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v21sgiv/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v21sgiv/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
