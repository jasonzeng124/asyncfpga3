#!/bin/bash
#CLUSTER array=1-8 cores=4 mem=32G time=720
# suite13t_s5a_v23mc (2026-12-07 by research): BDC_STORE_LOOPTOKEN_MC=1 as a flow A/B on flow v23 (v22 +
# race_every_round.patch), video_filter seeds 1-4, both arms in this request at one commit: tasks 1-4 the flow as it is,
# tasks 5-8 the flow + the knob. Why: video_filter's shipped cycle (v22, um_a task 39) runs through the per-block join of
# its six stores (three arrays read and written in one block) every iteration; BDC_STORE_LOOPTOKEN=2 takes that join off
# the loop for 13 store kernels but refused video_filter ("block 2 also holds another controller's store"). The knob
# gives each eligible controller its own completion token (bdc/emit.py, the knob's comment); unset it is byte-identical
# (111 fixtures x {plain, flow env}). Checks before filing: research/data/storetoken/README.md "Several controllers".
# The body is suite13t_s5a_v22f's (flow v22's own, run locally) with the kernel, the fixture check, the arm and the state
# folder changed; nothing else.
# Local check before filing (this file, a worktree at 93885e7c9b, 2026-12-07 12:45-14:05 UTC): TASK=5 (knob, s1) emits
#   all three controllers on the token (TASK=1: "per-block join kept" on all three); iteration 0 sized in place, round 5
#   clean, ffmux-clean, kernel elements 2568 -> 1235 (v22 s1: 1334). Both go on locally as extra pairs.
# PREDICTION, written before any route (JOURNAL 2026-12-07): every task PASS rule-clean; call latency (lat_call_sum_ns),
# knob / flow on the same seed: median -15 %, each seed in -8 .. -25 %, no seed slower.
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
KS=(video_filter video_filter video_filter video_filter video_filter video_filter video_filter video_filter)
SS=(1 2 3 4 1 2 3 4)
ARM=base; [ "$TASK" -ge 5 ] && ARM=mc
NK=${#KS[@]}
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}
# the knob and v23's sizer are HEAD's code; the fixture is v22's video_filter (unrolled, c730683e) with its memo row
grep -q 'STORE_LOOPTOKEN_MC' bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py lacks BDC_STORE_LOOPTOKEN_MC)" > "$OUT/result.txt"; exit 0; }
grep -qF '"$I" -ge 3' research/tools/inplace/size_step.sh || { echo "status=FLOW-FAILED (size_step.sh is not v23's: no race_every_round)" > "$OUT/result.txt"; exit 0; }
[ "$(md5sum < build/frontend/video_filter/comp/handshake_transformed.mlir | cut -c1-12)" = c730683e8ad5 ] || { echo "status=FLOW-FAILED (video_filter fixture is not c730683e)" > "$OUT/result.txt"; exit 0; }
grep -q '^c730683e8ad511f9181bae8ce6933233' research/data/autorw/cache_v11.tsv || { echo "status=FLOW-FAILED (no memo row for c730683e)" > "$OUT/result.txt"; exit 0; }
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
[ "$ARM" = mc ] && export BDC_STORE_LOOPTOKEN_MC=1
echo "suite13t_s5a_v23mc kernel $K seed $S arm $ARM (flow v23${BDC_STORE_LOOPTOKEN_MC:+ + BDC_STORE_LOOPTOKEN_MC=1}; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v23mc/${K}_${S}_$ARM
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v23mc/${K}_${S}_$ARM ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
