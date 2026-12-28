#!/bin/bash
#CLUSTER array=1-12 cores=2 mem=16G time=720
# ceretgate (FILED 2026-12-09 by research): the ROUTED A/B of AUTO_CERET_GATE (research/tools/auto/auto_size.sh build(),
# research/tools/ceret_gate.py): a fresh route whose worst INTERNAL C-element return is negative with skew.py's
# guardband (0.772 x return - 1.155 x the cell's own feedback loop, FAST_MIN) is built again on the next seed (S+100,
# S+200), the last kept if both refuse too. Why (research/data/ceret/srcfork/README.md): after the literal links, 3 of
# srclit_u4r's / srclit_sl's 32 finished routes still had one -- countloop x4 s8 (-10 guarded), twoloops x4 s5 (-270;
# raw -21) and s7 (-60) -- every one a pipe stage's C-element driving its latch array (loop 469-663 ps) whose consumer, a
# mux's join, answers through two LUTs. The GLS's runt model absorbs such a reversal; whether silicon does is H_RUNT
# (board list item 2), never run, so until it runs the conservative reading is a gate.
# The A/B: srclit_u4r re-run, task for task, on 3 of its arms with the knob on: same seeds 5-8, env, nextpnr, fixtures,
# code (no other change to bdc / cells / research/tools since srclit_u4r was filed at 96ae0cbaee). Control = srclit_u4r's
# own tasks (CT below). Tasks: 1-4 countloop x4, 5-8 twoloops x4 (the two arms with a negative), 9-12 xorshift x2 (none:
# guarded worst +134 .. +178). State dir state_ceretgate.
# LOCAL CHECK before filing (2026-12-09 00:34-, worktree at 1671607de7 + this file, nextpnr 8eb763d9512916cd): task 4
#   (countloop x4 s8) it 0 gate ok (+6 guarded), sdf d4311d76 = the control's it 0; its it 1 (the search phase) refused on
#   seed 8 at -10 (ulink_n_falseResult_57, loop 469, return 689: the control's kept route, to the ps), then on seed 108 at
#   -60 (ulink_n24__2.many.stage[1], loop 658); task 5 (twoloops x4 s5) it 0 refused on seed 5 at -270 (raw -21: the
#   control's kept route); the rest in the journal.
# PREDICTION (written before filing): (1) 12 / 12 PASS 4/4 rule-clean EQUIVALENT, as the control. (2) The final route's
# guarded worst internal return >= 0 on at least 10 / 12 (a miss only where the log says the re-seeds were spent);
# countloop x4 sits near the line on every route the local check saw (+6, -10, -60), so its seeds may spend both re-seeds
# and keep a negative route: (2) allows that only there. (3) Every task whose auto/log.txt has no "CERET_GATE NEG" line
# ends on the control's route (the same sdf): the knob
# changes nothing else. (4) The gate refuses at least once on tasks 4, 5 and 7 (the controls' negative finals: the same
# iteration on the same seed would be refused, unless an earlier refusal moved the loop), and on 5-40 % of all fresh
# builds (32 finished routes: 9 %; the two local tasks, chosen for their negatives: 3 of the first 4). (5) lat_call_sum_ns and luts per arm, mean over seeds, within +-5 % / +-2 % of the control (a re-seed is
# another draw of the same route distribution). A miss on (3) is a bug in the knob; on (5) above +5 %, a cost to explain.
KS=(countloop countloop countloop countloop twoloops twoloops twoloops twoloops xorshift xorshift xorshift xorshift)
SS=(5 6 7 8 5 6 7 8 5 6 7 8)
AS=(x4 x4 x4 x4 x4 x4 x4 x4 x2 x2 x2 x2)
CT=(1 2 3 4 9 10 11 12 21 22 23 24)   # the control's task (srclit_u4r)
RQ=ceretgate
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
grep -q "^def source_literals" bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py has no literal links: filed before they were committed)" > "$OUT/result.txt"; exit 0; }
grep -q "AUTO_CERET_GATE" research/tools/auto/auto_size.sh && [ -f research/tools/ceret_gate.py ] || { echo "status=FLOW-FAILED (no AUTO_CERET_GATE in this checkout)" > "$OUT/result.txt"; exit 0; }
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
export AUTO_CERET_GATE=1   # the arm under test (header)
echo "$RQ kernel $K seed $S arm $A (flow v24 + literal links + AUTO_CERET_GATE=1, the $A fixture; control srclit_u4r task ${CT[$(( TASK - 1 ))]}; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_ceretgate/${K}_${S}_$A
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_ceretgate/${K}_${S}_$A ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
