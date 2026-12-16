#!/bin/bash
#CLUSTER array=17-20,33-36,41-44,49-56,77-80,105-108,113-116,129-136,141-148 cores=2 mem=16G time=720
# forkdd_a (research): tripcut_a's arm (flow v28 + BDC_TRIP_FUSE=1 + the lap cut BD_SKEW_GATE_LAPS_OFF=1, the v29
# candidate) + BDC_FORK_DEDUP=1 (bdc/emit.py; research/data/tripfuse/README.md "Fork dedup") on the 12 kernels whose
# netlist the knob changes, all 4 seeds, against tripcut_a's rows (same tasks, same body, the knob unset).
# The knob: a fused region that reads several outputs of ONE fork reads one channel (fork_dedup_rewrite: F -> [..., v]
# + F' = fork v -> the k outputs, absorbed into the region; compute_fusion's late pass absorbs forks whose whole fanout
# only became one region in _ring_merge).  The region's bd_join loses k - 1 inputs (countloop x4's accumulator 7 -> 4),
# the fork k - 1 outputs and their acknowledges, the region k - 1 input links.  Same function: every member reads the
# same value, in the same firing.  Changed (arm, every suite kernel and form): countloop x2 / x4, fill, fold64 x2 / x4,
# horner x2 / x4, if_convert, iterative_division, quadrec x2 / x4, share_test_2, twoloops x2 / x4, varshift x2 / x4,
# video_filter, while_loop_3; region inputs that repeat a fork 102 -> 0.  Unset: all 181 fixtures byte-identical.
# RTL against the C (rtl.sh, this env, the 18 changed kernel-forms): PASS on all 17 run on the final code, cycles <= the
# arm + cut's (fold64 x4 on the final code running at filing).  Start-tested locally at 6ae9ecda73: tasks 20 (countloop
# s4) and 77 (iterative_division s1): code checks pass, npnr 8eb763d9512916cd, the knob in the flow's emission, routes start.
# Prediction (written before any route): the changed kernels' latency sum 0.94-1.00 of tripcut_a's per kernel (mean of 4
# seeds), geomean ~0.97; none worse than 1.03 beyond scatter.  Width / time: tripcut_a's (2 cores, 16G, 720 min).
# nextpnr npnr_a18 8eb763d9512916cd.
# --- tripcut_a's header follows (its body is this request's, but the RQ line, one code check and one export) ---
# (tripcut_a: array=1-20,29-116,121-152 cores=2 mem=16G time=720)
# tripcut_a (research): tripfuse_a's arm (flow v28 + BDC_TRIP_FUSE=1) + BD_SKEW_GATE_LAPS_OFF=1 -- at a bd_steer, rule E's
# request walk may not leave the steer being checked nor take any bd_steer's select -> output arc (cells/verify/skew.py
# --gate-laps-off, c067baa937; research/data/tripfuse/README.md "Audit T262 and the lap cut").  The question: what the
# cut buys on the 35 kernels the arm changes, all 4 seeds, against tripfuse_a's rows (same tasks, the arm without the cut)
# and flow v28's.  Why: the arm's losers sqrtsub s1, collatz and countloop were sized on exit-steer rule-E rows that are
# laps (audit T262: through the checked steer; also through a sibling steer on the same select); the cut keeps the real
# race (the select link's C node) and flags it when it is made negative (negative control, sqrtsub s1 round 1).
# Local pilots (latency sum, arm + cut / arm / v28): sqrtsub s1 3420 / 13488 / 4602, collatz s4 11844 / 20640 / 16422,
# share_test_2 s2 6210 / 6210 / 5274 (the same route: its loss is not laps).  This file, run locally on xorshift s1 at
# 66f1082df3: PASS x4, 8274 / 8292 / 8616.  The head differs from that worktree by c067baa937 (the cut limited to
# bd_steer: rule E byte-identical on 29 SDFs) and e0c79417c5 (no fixture emits differently).  The gate (final audits)
# runs with the same cut, so rule-clean here means clean under it; the GLS draws and the edge are the independent
# checks.  Not a flow: no board item from these routes before the audit's review (ONCALL 83e7ab5422).
# Array: tripfuse_a's 132 tasks + collatz / collatz64 (tasks 9-16, run locally for tripfuse_a).  Time 720: tripfuse_a's
# tasks max 6.5 h (horner s1), the cap.  nextpnr npnr_a18 8eb763d9512916cd.
# --- tripfuse_a's header follows (its body is this request's, but the RQ line, one code check and one export) ---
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
RQ=forkdd_a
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
  && grep -q '^TRIP_FUSE = os.environ.get("BDC_TRIP_FUSE"' bdc/emit.py && grep -q "^def _fusion_deadlocks" bdc/emit.py \
  && grep -q "req_edges = {p: a for p, a in early_edges.items() if p not in sel_pins}" cells/verify/skew.py \
  && grep -q '^FORK_DEDUP = os.environ.get("BDC_FORK_DEDUP"' bdc/emit.py || { echo "status=FLOW-FAILED (not flow v28 + BDC_TRIP_FUSE + the lap cut + BDC_FORK_DEDUP's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; then
  mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || { echo "status=FLOW-FAILED (fixture refresh)" > "$OUT/result.txt"; exit 0; }
  FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
export BDC_TRIP_FUSE=1            # THE ARM: one fused region per unrolled trip (research/data/tripfuse)
export BD_SKEW_GATE_LAPS_OFF=1    # THE CUT: rule E request walks take no select gate's s -> out arc (sizer and gate alike)
export BDC_FORK_DEDUP=1           # THIS A/B: one channel per fork into a fused region (bdc/emit.py fork_dedup_rewrite)
echo "$RQ kernel $K seed $S (flow v28 + BDC_TRIP_FUSE + BD_SKEW_GATE_LAPS_OFF + BDC_FORK_DEDUP at $(git rev-parse --short HEAD 2>/dev/null); suite_x4.sh; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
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
