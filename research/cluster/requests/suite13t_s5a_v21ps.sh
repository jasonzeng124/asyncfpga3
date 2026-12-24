#!/bin/bash
#CLUSTER array=1-4 cores=4 mem=32G time=720
# suite13t_s5a_v21ps (FILED 2026-12-06 by research): fill in the predicated x2 form with its two stores IN PARALLEL on the
# RAM's two ports, as a flow A/B on flow v21 (research/data/twostore/README.md). fill is the headline's worst kernel (2.97x).
# v20fp (the same x2 fixture, both stores chained on one arbitrated port) was SLOWER, +16.9 % on s1: the port was 24.0 of
# the 44.9 ns trip, the two stores' full four-phase cycles in series, the loop's fork of x waiting for them.
# Arm: flow v21 (this head) + BDC_PSTORE=1 on the export line (bdc/emit.py pstore_rewrite: the second store, a[go ? j1 :
# j] = go ? x2 : x1, becomes a store that writes a[j1] = x2 only when go -- off the path it only repeated the first store's
# write; the pair's deps dropped; with BDC_MEM_2PORT=1 store0 and the host on RAM port A, store1 on port B, unchained; with
# BDC_STORE_OPLINK=2 both stores' operands behind 2 link stages). The two ports never write one word: port A writes
# j0 + 14t, port B j0 + 7 + 14t (mod 32, opposite parities) -- the README's proof, which the knob asserts.
# fill's fixture replaced at task start by research/data/storepred/fill_x2_forcemc.mlir; the flow's gate judges it against
# the ORIGINAL C (kernels/fill/fill.c untouched), every array after every call, at the routed GLS (port B modelled since v19).
# RTL (research/data/twostore/rtl.sh): PASS 5/5 at 0 ps and at 500 ps per arc; negative control (BDC_PSTORE_NEG=addr:
# store1 on store0's address) FAILS, memory wrong. BDC_PSTORE unset: byte-identical on all 112 fixtures, plain and flow
# (emitident.sh); set: only fill_x2 changes.
# Control: flow v20's (= v21's) fill routes, call latency 1884 / 1794 / 1752 / 1698 ns, seeds 1-4. Own state dir
# state_v21ps; every other knob as v20fp's (v20's export line).
# PREDICTION, written before any route: every task PASS rule-clean; fill call latency -25 % (-10 .. -45) against v20's same
# seed: the stores leave the trip (two ports, operands latched), so the loop's own control ring binds (graph floor 16.1 ns
# per trip on v20fp's route, ~8 ns per iteration against v20's 17.7), less what the ports' throughput and the per-call
# cost keep.
# Local check before filing (this file, TASK=1, a worktree at 697a6729b6, 2026-12-06 03:2x UTC): fill s1 iteration 0 routed,
# P = 24411 ps per trip (12.2 ns per iteration; v20 17.7, v20fp 22.5), EQUIVALENT, ffmux-clean, rule CLEAN; the loop
# goes on (the task's call latency is the A/B's number, not this P).
# Decision rule (as v20fp's): if the mean is <= -10 % with no seed worse than v20's, the pair becomes the frontend's
# store-loop predicated form (fe_predicate.py) with BDC_PSTORE as code, by the usual A/B; otherwise a negative result.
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
cp research/data/storepred/fill_x2_forcemc.mlir "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
[ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-12)" = d677826d1b3f ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the new one gets a row "none" (no rewrite,
# the fixture built as it is; formal's passes not run on it, marked storepred as v20's predicated rows are marked predicate)
printf 'd677826d1b3fb8763907cbe947a64466\tfill\tnone\t-\t-\tstorepred\n' >> research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_PSTORE=1
echo "suite13t_s5a_v21ps kernel $K seed $S (flow v21 + BDC_PSTORE=1 + fill_x2 fixture: two stores on two RAM ports; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v21ps/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v21ps/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
