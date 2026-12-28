#!/bin/bash
#CLUSTER array=124 cores=2 mem=12G time=150
# suite_v26c (research): the RERUN of suite_v26b task 124 (sqrtsub s4), which the farm reported FAILED after 2 s with an empty log
# and no exit code (a farm failure, not the task: suite_v26b PREDICTION (1) "any other task a farm failure (rerun)").
# Body = suite_v26b.sh but RQ=suite_v26c, the task.txt label (same KS/SS lists, so array=124 is sqrtsub s4). Flow code is unchanged between suite_v26b's
# commit 31d01e3672 and this head (git diff --stat outside research/data, JOURNAL, requests, README: only research/tools/bp,
# v26_cmp.py, assemble_smax.sh, PROGRAM.md and LOCK, none used by the run). time=150: sqrtsub s1-s3 took 46 / 23 / 37 min
# there (owner 12-10 18:05: about 3x what the kind has taken). mem 12G: two parallel draws (vvp 2.4 GB, ivl to 4.6 GB).
# suite_v26b (research; part 2 of suite_v26, tasks 73-152): FLOW v26 on the 38 headline kernels x seeds 1-4, the version's own suite run (PROGRAM 2026-12-03
# 20:30: "each later flow version that becomes the flow gets the same table"; goal 1 first: every route it ships judged).
# v26 = v25 + bdc's literal links (96ae0cbaee: a link on a source-fired constant is W=1 on 1'b0, nothing latched) + the
# C-element return gate (auto_size.sh build(), 732e0c5c8e: a fresh build whose guarded internal C-element return is < 0
# is re-placed) + the runt monitor's .ucap. exclusion (report-only). No knob. JOURNAL 12-09 08:52: "no suite re-run filed".
# Literal links change 11 of the 38 headline netlists (research/data/ceret/srcfork/ident*.txt: fold64 horner if_loop_1
# image_resize quadrec share_test_2 twoloops varshift video_filter xorshift, and countloop's x4 form). Why all 38 and
# not those 11: the gate acts on every build, and v25's other routes were built before it, by flow code at 7 commits
# (v20 .. v25, research/data/headline38/smax/tasks_ours.txt); only a run at one head says what v26 ships for them.
# SPLIT 2026-12-10 12:45 UTC: this file runs tasks 1-72, suite_v26b.sh (the same body and lists) tasks 73-152. Why: a
# request starts only when the ones before it leave its width free, and smax_ours's last 8 tasks (56 cores) could hold
# 152 x 2 back for hours; 72 x 2 = 144 fits beside them now.
# Step: research/tools/suite/suite_x4.sh K S 4 4 (flow v25's step: the x2 form, then the x4 form where the x2 route's
# O share >= 0.5). v25's headline took its 4 x4 kernels from seeds 5-8 (the replication's routes); here all are 1-4.
# Env: srclit_u4r's (flow v24's suite env) + BDC_STORE_LOOPTOKEN_MC=1 (flow v24). nextpnr npnr_a18 8eb763d9512916cd.
# No resume: suite_x4.sh runs suite_one.sh twice and a saved x2 state would be read by the x4 run; a farm restart
# reruns the task from the top.
# Control: v25's rows (research/data/headline38/ours_v25.tsv, lat_ship = the shipped route's GLS call sum at the
# measured band, from ouredge's rebuild of each spec; x4 kernels from seeds 5-8 there).
# LOCAL CHECK before filing (this file at 9aa056fa25's code, worktrees /tmp/bot/wt_v26_17 / _69, 2026-12-10 08:52-09:52 UTC):
#   toolchain.sh ok on npnr_a18 8eb763d9512916cd in both. TASK 17 (countloop s1): x2 PASS 4/4 rule-clean EQUIVALENT
#   (sdf fa940ef3, lat_call_sum_ns 3594, ceret_int_ps 452/1377), oshare 1.000 unknown 0 -> the x4 run started (u4_*).
#   TASK 69 (image_resize s1): the gate refused it 0's first build (seed 1: CERET_GATE NEG worst_guarded -13, a
#   mem_controller link stage) and kept the re-place (seed 1001: +54); CLEAN it 0, EQUIVALENT; draws were running.
# PREDICTION (written before filing):
#  (1) >= 148 / 152 PASS 4/4 rule-clean EQUIVALENT; any other task a farm failure (rerun), none a wrong value or a hang.
#  (2) form=x4 on countloop / xorshift / twoloops / quadrec in >= 14 of their 16 tasks; x2 everywhere else, with at most
#      2 x4 picks among the other 34 kernels (lfsrfind's O share 0.44 is the nearest).
#  (3) the gate: final route guarded >= 0 on every PASS task but at most 3 (it keeps the last route after 2 refusals);
#      refusals in 5-35 % of fresh builds (ceretgate: 9 of 27 on large unrolled loops; smaller kernels have fewer
#      pipe stages driving latch arrays).
#  (4) lat_call_sum_ns per kernel, mean over its 4 seeds, against v25's lat_ship mean: the 27 unchanged netlists within
#      -6 .. +6 % (same netlist, a newer flow's sizing; the route may differ), the 11 changed within -8 .. +5 %
#      (srclit_u4r: -1.6 % geomean); geomean over 38 kernels -3 .. +2 % (x4 kernels compared on different seeds).
KS=(binary_search binary_search binary_search binary_search branchloop branchloop branchloop branchloop collatz collatz collatz collatz collatz64 collatz64 collatz64 collatz64 countloop countloop countloop countloop digitdiv digitdiv digitdiv digitdiv digitsum digitsum digitsum digitsum dot2 dot2 dot2 dot2 fill fill fill fill fir fir fir fir fold64 fold64 fold64 fold64 gather gather gather gather horner horner horner horner if_convert if_convert if_convert if_convert if_loop_1 if_loop_1 if_loop_1 if_loop_1 if_loop_2 if_loop_2 if_loop_2 if_loop_2 iir iir iir iir image_resize image_resize image_resize image_resize ipow ipow ipow ipow iterative_division iterative_division iterative_division iterative_division iterative_sqrt iterative_sqrt iterative_sqrt iterative_sqrt lfsrfind lfsrfind lfsrfind lfsrfind loop_path loop_path loop_path loop_path memsum memsum memsum memsum mul_example mul_example mul_example mul_example nested_loop nested_loop nested_loop nested_loop quadrec quadrec quadrec quadrec share_test_1 share_test_1 share_test_1 share_test_1 share_test_2 share_test_2 share_test_2 share_test_2 single_loop single_loop single_loop single_loop sqrtsub sqrtsub sqrtsub sqrtsub sumi3_mem sumi3_mem sumi3_mem sumi3_mem twoloops twoloops twoloops twoloops varshift varshift varshift varshift vector_rescale vector_rescale vector_rescale vector_rescale video_filter video_filter video_filter video_filter while_loop_3 while_loop_3 while_loop_3 while_loop_3 xorshift xorshift xorshift xorshift)
SS=(1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4 1 2 3 4)
RQ=suite_v26c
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
# flow v26's code, all of it: literal links, the gate, the monitor change, the x4 step
grep -q "^def source_literals" bdc/emit.py && grep -q "ceret_gate.py" research/tools/auto/auto_size.sh \
  && grep -q '".ucap." in sub' cells/gls/ps/gen_runt_mon.py && [ -x research/tools/suite/suite_x4.sh ] \
  && grep -q "BDC_STORE_LOOPTOKEN_MC" bdc/emit.py || { echo "status=FLOW-FAILED (not flow v26's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -f cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no fixture for $K)" > "$OUT/result.txt"; exit 0; }
FXNOTE=""
if ! cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; then
  mkdir -p "$FXD" && cp cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/" || { echo "status=FLOW-FAILED (fixture refresh)" > "$OUT/result.txt"; exit 0; }
  FXNOTE=" (build/frontend/$K was not the fixture: refreshed from cloud/fixtures)"
fi
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24
echo "$RQ kernel $K seed $S (flow v26 at $(git rev-parse --short HEAD 2>/dev/null); suite_x4.sh; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))$FXNOTE" > "$OUT/task.txt"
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
