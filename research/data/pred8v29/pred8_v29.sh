#!/bin/bash
#CLUSTER array=1-36 cores=2 mem=16G time=240
# pred8_v29 (research): flow v29 on the K = 8 predicated fixtures (bdc/frontend.sh step 4e with FE_PRED_K=8:
# cloud/fixtures/frontend_p8, byte-identical to research/data/pred8/fixtures and remade from HEAD's frontend, see
# research/data/pred8v29/README.md) on the 8 kernels step 4e predicates (gcd left out: no legal placement at K = 8 on any
# seed in suite13t_s5a_v21p8, area), all 4 seeds; tasks 33-36: isprime at K = 4 (the base fixture) as its control,
# since no v29 request ran isprime.  The control for the other 7 is flow v29's own K = 4 route of the same (kernel,
# seed): tripcut_a's tasks (research/data/pred8v29/control_v29.txt).  The question: does K = 8 pay under trip fusion,
# so that the flow should try it by measurement as it tries x4 (suite_x4.sh)?  The 12-06 A/B (v21, before fusion):
# collatz -10.0, collatz64 -14.4, sqrtsub -10.2, iterative_division -14.2, isprime -5.7, branchloop +3.5, ipow +10.6,
# while_loop_3 +23.6 % call latency.  PREDICTION (research/data/pred8v29/README.md, written before any K = 8 build at
# v29): collatz / collatz64 -8 .. -18 % (central -12), sqrtsub / iterative_division -5 .. -15, isprime 0 .. -10,
# branchloop -5 .. +8, ipow +5 .. +15, while_loop_3 +10 .. +30; every route PASS rule-clean where it builds.
# Width / time: tripcut_a's (2 cores, 16G); its tasks for these kernels took 10-57 min, K = 8 doubles the trip: 240.
# nextpnr npnr_a18 8eb763d9512916cd.
KS=(branchloop branchloop branchloop branchloop collatz collatz collatz collatz collatz64 collatz64 collatz64 collatz64 ipow ipow ipow ipow iterative_division iterative_division iterative_division iterative_division sqrtsub sqrtsub sqrtsub sqrtsub while_loop_3 while_loop_3 while_loop_3 while_loop_3 isprime isprime isprime isprime isprime isprime isprime isprime)
SS=(1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4)
FS=(p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 p8 base base base base)
RQ=pred8_v29
set -uo pipefail
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}; F=${FS[$(( TASK - 1 ))]}
# flow v29's code (trip fusion, the sink-class split and the lap cut are the code; suite_x4.sh has no X4_ALWAYS knob)
grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
  && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
  || { echo "status=FLOW-FAILED (not flow v29's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; then
  mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || { echo "status=FLOW-FAILED (fixture refresh)" > "$OUT/result.txt"; exit 0; }
  FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
fi
if [ "$F" = p8 ]; then
  P8=cloud/fixtures/frontend_p8/$K/comp/handshake_transformed.mlir
  [ -f "$P8" ] || { echo "status=FLOW-FAILED (no K = 8 fixture for $K)" > "$OUT/result.txt"; exit 0; }
  cp "$P8" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (p8 fixture copy)" > "$OUT/result.txt"; exit 0; }
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ kernel $K seed $S form $F (flow v29 at $(git rev-parse --short HEAD 2>/dev/null); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
if [ "$F" = p8 ]; then T=_p8; N=p8; SUITE_TAG=p8 research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
else T=""; N=su; research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1; fi
kill $PP 2>/dev/null; wait $PP 2>/dev/null
mkdir -p "$OUT/auto"
cp "$RUNS/suite/${K}_$S$T/"*.txt "$OUT/" 2>/dev/null
cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_one.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
