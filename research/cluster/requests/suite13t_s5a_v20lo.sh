#!/bin/bash
#CLUSTER array=1-4 cores=4 mem=32G time=720
# suite13t_s5a_v20lo (FILED 2026-12-05 by research): image_resize with BDC_LOAD_OPLINK=1 (a link on the load's address), as a
# flow A/B on flow v20 (research/data/loadoplink/README.md). image_resize is 1.84x Dynamatic in the headline; on v20 s1's route
# its critical cycle is the load's own ring with the four fused address adds on it (research/data/memorder/README.md).
# Arm: flow v20 (this head; bdc/emit.py has the opt-in knob: unset, 65 of 111 fixtures byte-identical and the other 46 refused
# by both) + BDC_LOAD_OPLINK=1 (image_resize gets one link, ulink_n64). RTL with the knob: research/data/loadoplink/rtl_results.txt.
# Fixture and proved-rewrite memo row unchanged (the knob is bdc's, not the MLIR's). Own state dir state_v20lo.
# Control: flow v20's own image_resize routes (v18's: suite13t_s5a_v18_{1..4}b/23), P 21443 / 22583 / 21089 / 22874 ps,
# call latency sum 40212 / 42384 / 39252 / 42864 ns, seeds 1-4.
# cores=4 (the rule's two corners at CA_JOBS=2); every knob that shapes a route is v20's (v20fp's export line) + BDC_LOAD_OPLINK=1.
# PREDICTION, written before any route: every task PASS rule-clean; image_resize call latency -5 % (0 .. -10) against v20's
# same seed (whatif on s1's graph: P 21443 -> 20174, -5.9 %; then the store loop-token ring binds).
# Decision rule: if the mean of the four per-seed changes is <= -3 % (v18's own seed scatter on this kernel is P 21089-22874,
# about +-4 %, so one seed decides nothing), the knob goes to the other 18 headline kernels it changes (research/data/
# loadoplink/kernels.txt) by a second A/B before it can become the flow; otherwise it is recorded as a negative result.
# One task is about 8 h (v18_1b/23: 498 min at 4 cores).
# Local check before filing (this file, task 1, worktree at 678b76ac41, npnr_a18): the flow's build logs "emit: BDC_LOAD_OPLINK:
# image_resize: 1 stage(s) on ['ulink_n64']" and nextpnr starts; the run goes on locally as an extra seed-1 sample.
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
KS=(image_resize image_resize image_resize image_resize)
SS=(1 2 3 4)
NK=${#KS[@]}
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}
# the knob is in HEAD's bdc (the flow builds in worktrees at HEAD: an applied patch would not reach them)
grep -q 'LOAD_OPLINK = int(os.environ.get("BDC_LOAD_OPLINK"' bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py lacks BDC_LOAD_OPLINK)" > "$OUT/result.txt"; exit 0; }
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_LOAD_OPLINK=1 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
echo "suite13t_s5a_v20 kernel $K seed $S (flow v20 + BDC_LOAD_OPLINK=1, the load-address latch A/B; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v20lo/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v20lo/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
