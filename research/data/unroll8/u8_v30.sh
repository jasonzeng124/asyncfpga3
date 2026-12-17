#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=240
# u8_v30 (research, 2026-12-17): flow v30 on x8-unrolled fixtures (bdc/frontend.sh step 4d with FE_UNROLL_N=8, made by
# research/data/unroll8/fe8.sh from HEAD's frontend, which remakes cloud/fixtures/frontend_u4 byte-identical at
# FE_UNROLL_N=4) of the four kernels still above 1.5x Dynamatic after v30 (countloop, fold64, quadrec, varshift; all ship
# x4 on every seed), seeds 1-4, task = 4 x (seed - 1) + kernel index. The control: flow v29's x4 route of the same
# (kernel, seed), the v29 adoption's comp arm (research/data/unroll8/control_v29.txt from research/data/tripfuse/
# comp_ab_rows.tsv); x4 emission does not depend on v30's caps (research/data/pred8v29/v30_adopt/checks.txt). The question:
# does x8 pay where x4 already does, so that suite_x4.sh should try a u8 form by measurement as it tries x4 and p8?
# PREDICTION: research/data/unroll8/README.md (written before any x8 build). Memo rows: cache_v11.tsv "none ... unroll8".
# Body = research/data/pred8v29/pred8_v29.sh's, with the form u8 (SUITE_TAG=u8) and v30's code checked (caps 128).
KS=(countloop fold64 quadrec varshift countloop fold64 quadrec varshift countloop fold64 quadrec varshift countloop fold64 quadrec varshift)
SS=(1 1 1 1 2 2 2 2 3 3 3 3 4 4 4 4)
FS=(u8 u8 u8 u8 u8 u8 u8 u8 u8 u8 u8 u8 u8 u8 u8 u8)
RQ=u8_v30
set -uo pipefail
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_* research/data/eventgraph/graphs/p8_* research/data/eventgraph/graphs/u8_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}; F=${FS[$(( TASK - 1 ))]}
# flow v29's code (trip fusion, the sink-class split and the lap cut; no X4_ALWAYS knob) plus v30's (caps 128, the forms loop)
grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
  && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
  && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py && grep -q 'for f in u4:x4 p8:p8' research/tools/suite/suite_x4.sh \
  || { echo "status=FLOW-FAILED (not flow v30's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; then
  mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || { echo "status=FLOW-FAILED (fixture refresh)" > "$OUT/result.txt"; exit 0; }
  FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
fi
if [ "$F" = u8 ]; then
  U8=research/data/unroll8/fixtures/$K.mlir
  [ -f "$U8" ] || { echo "status=FLOW-FAILED (no x8 fixture for $K)" > "$OUT/result.txt"; exit 0; }
  cp "$U8" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (u8 fixture copy)" > "$OUT/result.txt"; exit 0; }
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ kernel $K seed $S form $F (flow v30 at $(git rev-parse --short HEAD 2>/dev/null); fixture md5 $(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-8); nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
if [ "$F" = u8 ]; then T=_u8; N=u8; SUITE_TAG=u8 research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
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
