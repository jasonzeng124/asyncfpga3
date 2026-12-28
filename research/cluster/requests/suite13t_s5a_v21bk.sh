#!/bin/bash
#CLUSTER array=1-4 cores=4 mem=32G time=720
# suite13t_s5a_v21bk (FILED 2026-12-06 by research): image_resize unrolled x2 with its array in two parity banks, as a flow
# A/B on flow v21 (research/data/bank/README.md). image_resize is 1.84x Dynamatic in the headline; its critical cycle on
# v20 s1's route is the load's own four-phase ring (21.4 ns, the RAM's read 7.3 of it); storage stages reach -11.5 % at
# best, the load-address latch (v20lo) gave -1.3 %; 1.5x needs about -18.5 %.
# Arm: flow v21 (this head) + BDC_MEM_BANK=1 on the export line, image_resize's fixture replaced at task start by
# research/data/bank/image_resize_x2.mlir (bdc/frontend.sh with FE_UNROLL_MEMOK=1: the j loop unrolled x2, four accessors
# load0 / store1 / load2 / store3, all MC with no deps). bdc/emit.py addr_bit0 proves copy 0's addresses even and copy
# 1's odd; bdc/mem.py emit_port_2p_bank puts bank b (words with bit 0 = b, at addr >> 1) on its own RAM gang, the pair's
# load on port A, its store on port B, chained load-first as BDC_MEM_2PORT's one pair; the host on both banks' port A
# (write enable by its bit 0, read data muxed by it). The flow's gate judges it against the ORIGINAL C (the suite's
# image_resize source untouched), every array after every call, at the routed GLS (port B modelled since v19).
# RTL (research/data/bank/rtl.sh): PASS 4/4 at 1 and 3 runs per call and at 500 ps per arc; negative control
# (BDC_MEM_BANK_NEG=keepbit: the kernel's bank index keeps bit 0) FAILS 0/4, memory wrong. BDC_MEM_BANK unset:
# byte-identical on all 112 fixtures, plain and flow (emitident.sh); set: only image_resize_x2 changes.
# Control: flow v20's (= v21's) image_resize routes (v18's: suite13t_s5a_v18_{1..4}b/23), call latency (lat_call_med_ns,
# measured band) 20106 / 21192 / 19626 / 21432 ns, seeds 1-4. Own state dir state_v21bk; every other knob as v21ps's
# (v20's export line).
# PREDICTION, written before any route: every task PASS rule-clean; image_resize call latency -35 % (-20 .. -50) against
# v20's same seed: each bank's ring is v20's one load ring carrying two iterations a trip (est. 22-26 ns a trip, 11-13 ns
# an iteration against 21.4).
# Decision rule: if the mean is <= -10 % with no seed worse than v20's, the pair of knobs goes forward (fe_unroll lifting
# its refusal where bdc can bank, by a survey and the usual A/B on the kernels it changes) and the README says whether
# image_resize reaches 1.5x (about -18.5 %); otherwise it is recorded as a negative result.
# Local check before filing (this file, TASK=1, a worktree at 64e0d434cd, npnr_a18, 2026-12-06 03:48-04:44 UTC; the head
# filed adds the arbiter tree, and image_resize_x2's banked emission is byte-identical there): "emit: BDC_MEM_BANK: load0 /
# store1 on bank 0, load2 / store3 on bank 1"; iteration 0 routed and sized clean in place, the loop ended; full stack:
# P = 374241 ps on the per-row marker (15 trips: ~24.9 ns a trip, ~12.5 ns an iteration against v20's 21.4), VERDICT
# EQUIVALENT, ffmux-clean, trims bought nothing. Not yet: the draws and the call latency (the A/B's number).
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
# BDC_MEM_BANK is in HEAD's bdc (the flow builds in worktrees at HEAD: an applied patch would not reach them)
grep -q 'def _bank_plan' bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py lacks BDC_MEM_BANK)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/image_resize/comp; [ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
cp research/data/bank/image_resize_x2.mlir "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
[ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-12)" = f4b277ac7dea ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the new one gets a row "none" (no rewrite,
# the fixture built as it is; formal's passes not run on it, marked bank as v21ps's row is marked storepred)
printf 'f4b277ac7dea63142e3209d638f4acd2\timage_resize\tnone\t-\t-\tbank\n' >> research/data/autorw/cache_v11.tsv
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_MEM_BANK=1
echo "suite13t_s5a_v21bk kernel $K seed $S (flow v21 + BDC_MEM_BANK=1 + image_resize_x2 fixture: two parity banks, a load / store pair on each; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v21bk/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v21bk/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
