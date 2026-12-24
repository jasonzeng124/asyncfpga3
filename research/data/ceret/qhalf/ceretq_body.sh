#!/bin/bash
# NOT a farm request (kept outside research/cluster/requests): run locally as /tmp/bot/split/flowr.sh NAME WORKTREE TASK THIS_FILE
# (was) CLUSTER array=5-8,29-32,37-40,93-96,109-112,125-128,149-152 cores=2 mem=16G time=720
# fold_v28a (research): flow v28 CANDIDATE on the 7 kernels with a stride > 1 event graph in suite_v26 or suite_v27
# (branchloop, dot2, fir, memsum, share_test_1, sumi3_mem, xorshift), all 4 seeds: suite_v27's tasks, numbers, lists,
# env and step; only the code differs.  v28 = v27 + (a) whatif.py reads bd_c2n_split's q half as the link C node
# (ae8d32e5fa, audit T260) + (b) auto_size.sh search_phase folds a stride-S event graph to one iteration before
# search.py (research/tools/eventgraph/fold_stride.py; test_fold_stride.py).  Why (b): eventgraph.py builds S iterations
# when they alternate, whatif wants one node per net edge, and the search modelled NOTHING there: suite_v26 21 of 154
# search runs (branchloop, fir, sumi3_mem every seed), while memsum's stride-1 seeds ship 1.08-1.19x lower P from it.
# The fold only runs on a stride > 1 graph; the flow still builds what the search picks and ships it only if its
# measured P is lower and it is clean.
# Width / time: suite_v27's (2 cores, 720 min cap; v27's tasks so far median ~1 h).  nextpnr npnr_a18 8eb763d9512916cd.
# Control: suite_v27's rows, same task numbers (research/tools/suite/v27_cmp.py's reader).
# LOCAL CHECK before filing (2026-12-11, nextpnr 8eb763d9512916cd, this body as /tmp/bot/split/suite_fold.sh at
# /tmp/bot/wt_fold; ece1e31ae8 = v27 + whatif fix + the wiring + the first fold, b2395ccec8 = + the slot fold filed here):
#   TASK 93 (memsum s1, ece1e31ae8): fold 21242 ps = measured P; search picks stage n35__3 (1.094x modelled); searched
#     route P 18474 vs 21242, ships: PASS 4/4 rule-clean EQUIVALENT, lat_call_sum_ns 1926 (suite_v27 2178), 13 min.
#   TASK 5 (branchloop s1, ece1e31ae8): fold 31290 ps vs 27161 measured (326 of 950 net edges alternate); no pick;
#     PASS 4/4 rule-clean EQUIVALENT, lat 5754 (= suite_v27's route).
#   TASK 125 (sumi3_mem s1, ece1e31ae8): the first fold raised (nets firing twice an iteration) and the phase fell back
#     to the unfolded graph (PASS, = suite_v27's row); the slot fold on its graph: 34226 ps = P, 15 of 26 modelled, none
#     gains.  TASK 37 (fir s1, b2395ccec8): fold 29924 = P; search picks 3 edits (1.084x modelled); both searched routes
#     4 rows short (rule E on ucond_br2, unfixable by raising), so it 0 ships (= suite_v27's route); stopped there.
# PREDICTION (written before filing):
#  (1) 28 / 28 PASS 4/4 rule-clean EQUIVALENT.
#  (2) a task whose graph is stride 1 (no "search: fold:" line in auto/log.txt): result line equal to suite_v27's (same
#      sdf=, lat_call_sum_ns), the whatif fix changing no choice there.
#  (3) every stride > 1 graph folds (no fallback, 0 arcs dropped) to within 1 % of its measured P, except where most
#      net edges alternate (branchloop: up to +16 %).
#  (4) shipped P <= suite_v27's on every task; a searched route ships on >= 2 tasks (memsum s1 and s3, whose v27 graphs
#      are stride 2; the others are not predicted).
#  (5) lat_call_sum_ns, kernel mean over 4 seeds vs suite_v27: memsum -5 % or better; no kernel worse than +2 %.
KS=(binary_search binary_search binary_search binary_search branchloop branchloop branchloop branchloop collatz collatz collatz collatz collatz64 collatz64 collatz64 collatz64 countloop countloop countloop countloop digitdiv digitdiv digitdiv digitdiv digitsum digitsum digitsum digitsum dot2 dot2 dot2 dot2 fill fill fill fill fir fir fir fir fold64 fold64 fold64 fold64 gather gather gather gather horner horner horner horner if_convert if_convert if_convert if_convert if_loop_1 if_loop_1 if_loop_1 if_loop_1 if_loop_2 if_loop_2 if_loop_2 if_loop_2 iir iir iir iir image_resize image_resize image_resize image_resize ipow ipow ipow ipow iterative_division iterative_division iterative_division iterative_division iterative_sqrt iterative_sqrt iterative_sqrt iterative_sqrt lfsrfind lfsrfind lfsrfind lfsrfind loop_path loop_path loop_path loop_path memsum memsum memsum memsum mul_example mul_example mul_example mul_example nested_loop nested_loop nested_loop nested_loop quadrec quadrec quadrec quadrec share_test_1 share_test_1 share_test_1 share_test_1 share_test_2 share_test_2 share_test_2 share_test_2 single_loop single_loop single_loop single_loop sqrtsub sqrtsub sqrtsub sqrtsub sumi3_mem sumi3_mem sumi3_mem sumi3_mem twoloops twoloops twoloops twoloops varshift varshift varshift varshift vector_rescale vector_rescale vector_rescale vector_rescale video_filter video_filter video_filter video_filter while_loop_3 while_loop_3 while_loop_3 while_loop_3 xorshift xorshift xorshift xorshift)
SS=(1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4)
RQ=ceretq_v29l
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
  && grep -q "fold_stride.py" research/tools/auto/auto_size.sh && grep -q "^def q_half" research/tools/ce_return.py || { echo "status=FLOW-FAILED (not v28 + the q-half gate)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; then
  mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || { echo "status=FLOW-FAILED (fixture refresh)" > "$OUT/result.txt"; exit 0; }
  FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ kernel $K seed $S (flow v28 candidate at $(git rev-parse --short HEAD 2>/dev/null); suite_x4.sh; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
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
