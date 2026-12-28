#!/bin/bash
#CLUSTER array=1-152 cores=2 mem=16G time=720
# suite_v27 (research): FLOW v27 on the 38 headline kernels x seeds 1-4, the version's own suite run (the A/B against
# suite_v26 / suite_v26b / suite_v26br, the same seeds, lists, env and step; only the code differs).
# v27 = v26 + bd_c2n_split as bd_link_ctl's C-element (cells/rtl/bd_ce.v: bd_c2n's function on both halves of one
# fractured LUT6_2, O5 = the hold loop read only by the site's own pin, O6 = q driving the latch enables and the ack)
# + the rule tools reading the pair as the bd_c2n it replaces (cells/verify/tighten.py parse_sdf / canon_routed_cells;
# skew.py, corner_audit.py, race_find.py; cells/verify/test_split_c.py). No knob. Why: v26 refused 60 of its fresh
# builds at the C-element return gate, 58 of them on a link C-element whose hold loop is a branch of its own latch-enable
# net (1.3-2.1 ns on fold64); fold64 s1-s4 shipped negative and s2 loses a token under back-pressure
# (research/data/ceret/fold64_bp, research/data/ceret/split/README.md).
# Width: 2 cores per task (CA_JOBS=2 DRAW_JOBS=2), so 100 at a time under the 200-core ceiling; time 720 (the cap;
# v26's tasks: median 0.9 h, p90 3.0 h, max 11.5 h (suite_v26b)).
# Step: research/tools/suite/suite_x4.sh K S 4 4, as v26. Env: v26's. nextpnr npnr_a18 8eb763d9512916cd. No resume.
# Control: suite_v26's rows (research/data/suite_v26/v26_cmp.txt, v25_suite_rows.tsv); like for like = each kernel's
# lat_call_sum_ns mean over its 4 seeds, v27 / v26.
# LOCAL CHECK before filing (2026-12-11, nextpnr npnr_a18 8eb763d9512916cd, toolchain.sh ok):
#   TASK 29 (dot2 s1): THIS file at v27's code (worktree /tmp/bot/wt_v27, 5d670d9c8e = this commit's code but the
#   ce_return label fix): PASS 4/4 rule-clean EQUIVALENT, ceret_int_ps 480/1216, lat_call_sum_ns 4050 (v26 3918), 15 min.
#   TASK 42 (fold64 s2): suite_v26.sh's body on the split tree (c736e0ef01; its routes = this layout's, sdf 2f633139 both
#   at fixed sizes): the gate ok on the FIRST build (+211 guarded; v26 refused 3 and kept -1100), PASS 4/4 rule-clean
#   EQUIVALENT, ceret_int_ps 442/1133 (v26 -398/-440), lat_call_sum_ns 5538 (v26 5922), 30 min (v26 on the farm 1 h 43).
# PREDICTION (written before filing):
#  (1) >= 148 / 152 PASS 4/4 rule-clean EQUIVALENT; any other task a farm failure (rerun), none a wrong value or a hang.
#  (2) x4 on countloop / xorshift / twoloops / quadrec in >= 14 of 16, x2 elsewhere (<= 2 x4 picks), as v26.
#  (3) the gate: refusals <= 5 % of fresh builds (v26: 60 / 312, 19 %, 58 of them link C-elements); final route
#      guarded >= 0 on every PASS task but at most 1 (v26: 5, fold64 s1-s4 and lfsrfind s4); fold64 0 refused builds
#      is not predicted, its 4 final routes ok is.
#  (4) like for like, v27 / v26 lat_call_sum_ns per kernel (mean of 4 seeds): geomean over 38 kernels 0.98 .. 1.02; each
#      kernel within -6 .. +6 % (routes change on every kernel: every link's netlist changes; placer scatter on a fixed
#      netlist is ~+-4 % per kernel mean).
#  (5) luts= (the line's count of LUT CELLS in the kernel): median over tasks of v27 / v26 same seed +1 .. +3 % (one O5
#      cell per link stage, in the O6 cell's own site, which the line does not count; fold64 s2 at fixed sizes: +119 cells,
#      0 sites).
KS=(binary_search binary_search binary_search binary_search branchloop branchloop branchloop branchloop collatz collatz collatz collatz collatz64 collatz64 collatz64 collatz64 countloop countloop countloop countloop digitdiv digitdiv digitdiv digitdiv digitsum digitsum digitsum digitsum dot2 dot2 dot2 dot2 fill fill fill fill fir fir fir fir fold64 fold64 fold64 fold64 gather gather gather gather horner horner horner horner if_convert if_convert if_convert if_convert if_loop_1 if_loop_1 if_loop_1 if_loop_1 if_loop_2 if_loop_2 if_loop_2 if_loop_2 iir iir iir iir image_resize image_resize image_resize image_resize ipow ipow ipow ipow iterative_division iterative_division iterative_division iterative_division iterative_sqrt iterative_sqrt iterative_sqrt iterative_sqrt lfsrfind lfsrfind lfsrfind lfsrfind loop_path loop_path loop_path loop_path memsum memsum memsum memsum mul_example mul_example mul_example mul_example nested_loop nested_loop nested_loop nested_loop quadrec quadrec quadrec quadrec share_test_1 share_test_1 share_test_1 share_test_1 share_test_2 share_test_2 share_test_2 share_test_2 single_loop single_loop single_loop single_loop sqrtsub sqrtsub sqrtsub sqrtsub sumi3_mem sumi3_mem sumi3_mem sumi3_mem twoloops twoloops twoloops twoloops varshift varshift varshift varshift vector_rescale vector_rescale vector_rescale vector_rescale video_filter video_filter video_filter video_filter while_loop_3 while_loop_3 while_loop_3 while_loop_3 xorshift xorshift xorshift xorshift)
SS=(1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4)
RQ=suite_v27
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
# flow v27's code: v26 (literal links, the gate, the monitor change, the x4 step) + the split link C-element and its readers
grep -q "^def source_literals" bdc/emit.py && grep -q "ceret_gate.py" research/tools/auto/auto_size.sh \
  && grep -q '".ucap." in sub' cells/gls/ps/gen_runt_mon.py && [ -x research/tools/suite/suite_x4.sh ] \
  && grep -q "BDC_STORE_LOOPTOKEN_MC" bdc/emit.py && grep -q "bd_c2n_split u " cells/rtl/bd_link.v \
  && grep -q "^def canon_routed_cells" cells/verify/tighten.py || { echo "status=FLOW-FAILED (not flow v27's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; then
  mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || { echo "status=FLOW-FAILED (fixture refresh)" > "$OUT/result.txt"; exit 0; }
  FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ kernel $K seed $S (flow v27 at $(git rev-parse --short HEAD 2>/dev/null); suite_x4.sh; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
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
