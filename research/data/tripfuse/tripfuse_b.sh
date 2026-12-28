#!/bin/bash
#CLUSTER array=9,14 cores=2 mem=16G time=720
# tripfuse_b (research, LOCAL pilot, not filed): tripfuse_a + BDC_FORK_OUT_FASTFALL=1 -- the arm's collatz s1 cycle was the
# fork-output link's own loop, its 73-element line traversed rising AND falling (146 el); RFAST makes the fall one hop.
# tripfuse_a (research): flow v28 + BDC_TRIP_FUSE=1 (the A/B's one knob) on the headline kernels whose netlist it
# changes, all 4 seeds: suite_v27's tasks, numbers, lists, env and step (fold_v28a's body); only the knob differs.
# The arm (bdc/emit.py, research/data/tripfuse/README.md): an unrolled trip's datapath as ONE fused region -- width casts
# fusable (BDC_CAST_FUSE), fusion caps 64 / 64 (MAX_FUSE_NODES 4, RING_FUSE_MAX 8), sibling fusion on, and a fused
# region's placeholder delay = its longest member path.  Why: the shipped forms are unrolled (x2 / x4 counted, K = 4
# predicated), and bdc cut each trip into 2-3 regions per copy (collatz64's K = 4 trip: 17 regions, 26 units on v27's
# critical cycle, inter-wire 18.6 of 47.4 ns); with the arm it is one region of 55 ops.
# Width / time: suite_v27's (2 cores, 16G: the in-place sizer OOMs at 8G on video_filter; time 720, the cap: suite_v27's
# tasks median 0.9 h, max 7.3 h, so 3x max is over the cap).  nextpnr npnr_a18 8eb763d9512916cd.
# Array: the 35 kernels whose netlist the arm changes (not digitdiv, digitsum, single_loop: tasks 21-28, 117-120), less
# collatz / collatz64 (tasks 9-16), run locally at 48ddba26dc (their netlist is the same at b8e47a3f7d).  Code: b8e47a3f7d on
# (the ring merge's fork split; _fusion_deadlocks): before it, ipow and sqrtsub deadlocked in RTL.
# Control: flow v28's rows on the same task numbers: suite_v27's, fold_v28a's for its 28 tasks, and the 2 q-half reruns
# (research/data/ceret/qhalf: iterative_sqrt s3, loop_path s2).
KS=(binary_search binary_search binary_search binary_search branchloop branchloop branchloop branchloop collatz collatz collatz collatz collatz64 collatz64 collatz64 collatz64 countloop countloop countloop countloop digitdiv digitdiv digitdiv digitdiv digitsum digitsum digitsum digitsum dot2 dot2 dot2 dot2 fill fill fill fill fir fir fir fir fold64 fold64 fold64 fold64 gather gather gather gather horner horner horner horner if_convert if_convert if_convert if_convert if_loop_1 if_loop_1 if_loop_1 if_loop_1 if_loop_2 if_loop_2 if_loop_2 if_loop_2 iir iir iir iir image_resize image_resize image_resize image_resize ipow ipow ipow ipow iterative_division iterative_division iterative_division iterative_division iterative_sqrt iterative_sqrt iterative_sqrt iterative_sqrt lfsrfind lfsrfind lfsrfind lfsrfind loop_path loop_path loop_path loop_path memsum memsum memsum memsum mul_example mul_example mul_example mul_example nested_loop nested_loop nested_loop nested_loop quadrec quadrec quadrec quadrec share_test_1 share_test_1 share_test_1 share_test_1 share_test_2 share_test_2 share_test_2 share_test_2 single_loop single_loop single_loop single_loop sqrtsub sqrtsub sqrtsub sqrtsub sumi3_mem sumi3_mem sumi3_mem sumi3_mem twoloops twoloops twoloops twoloops varshift varshift varshift varshift vector_rescale vector_rescale vector_rescale vector_rescale video_filter video_filter video_filter video_filter while_loop_3 while_loop_3 while_loop_3 while_loop_3 xorshift xorshift xorshift xorshift)
SS=(1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4)
RQ=tripfuse_b
set -uo pipefail
rm -rf research/data/eventgraph/graphs/su_* research/data/eventgraph/graphs/u4_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}
# flow v28 candidate's code: v27 + whatif's split fold + the stride fold; v27 = v26 (literal links, the gate, the monitor change, the x4 step) + the split link C-element and its readers
grep -q "^def source_literals" bdc/emit.py && grep -q "ceret_gate.py" research/tools/auto/auto_size.sh \
  && grep -q '".ucap." in sub' cells/gls/ps/gen_runt_mon.py && [ -x research/tools/suite/suite_x4.sh ] \
  && grep -q "BDC_STORE_LOOPTOKEN_MC" bdc/emit.py && grep -q "bd_c2n_split u " cells/rtl/bd_link.v \
  && grep -q "^def canon_routed_cells" cells/verify/tighten.py && grep -qF 'endswith(".ctl.u.u$LUT6")' research/tools/eventgraph/whatif.py \
  && grep -q "fold_stride.py" research/tools/auto/auto_size.sh && grep -q "^def _ring_merge" bdc/emit.py \
  && grep -q '^TRIP_FUSE = os.environ.get("BDC_TRIP_FUSE"' bdc/emit.py && grep -q "^def _fusion_deadlocks" bdc/emit.py || { echo "status=FLOW-FAILED (not flow v28 + BDC_TRIP_FUSE's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; then
  mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || { echo "status=FLOW-FAILED (fixture refresh)" > "$OUT/result.txt"; exit 0; }
  FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
export BDC_TRIP_FUSE=1            # the arm (research/data/tripfuse)
export BDC_FORK_OUT_FASTFALL=1    # THE B ARM: RFAST on the fork-output links (the trip's result links; rule F audits it)
echo "$RQ kernel $K seed $S (flow v28 + BDC_TRIP_FUSE at $(git rev-parse --short HEAD 2>/dev/null); suite_x4.sh; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase
research/tools/suite/suite_x4.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
for T in "" _u4; do
  N=su; D=$OUT; [ -n "$T" ] && { N=u4; D=$OUT/u4; }
  [ -d "$RUNS/suite/${K}_$S$T" ] || continue
  mkdir -p "$D/auto"
  cp "$RUNS/suite/${K}_$S$T/"*.txt "$D/" 2>/dev/null
  cp "$RUNS/auto/${N}_${K}_$S/"*.txt "$RUNS/auto/${N}_${K}_$S/"*.vh "$D/auto/" 2>/dev/null
  rm -f "$D/auto/"place_*.txt "$D/auto/"stk_*.txt "$D/auto/"rck_*.txt "$D/auto/"dck_*.txt
  cp "$RUNS/r/${N}_${K}_${S}_"*/fid/equiv.txt "$D/" 2>/dev/null
done
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
grep -q "status=" "$OUT/result.txt" 2>/dev/null || echo "status=FLOW-FAILED (suite_x4.sh left no result line; summary.txt)" >> "$OUT/result.txt"
exit 0
