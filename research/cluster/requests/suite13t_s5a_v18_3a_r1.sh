#!/bin/bash
#CLUSTER array=6,21 cores=4 mem=32G time=720
# suite13t_s5a_v18_3a_r1: resumes suite13t_s5a_v18_3a's two RULE-BOUND tasks, filed by hand (3a's task 22 is still
# running, so mk_resume.py would not take the part yet; a later _r2 takes whatever else 3a leaves):
#   task 6, isprime s3: PNR-TIMEOUT at it 0, a result line. npnr (2723f4057a): the rule ran 19,588 s inside the one
#     nextpnr run, against PNR_TIMEOUT 21,600. It died before sizes_1.vh, so there is no state, and it starts from scratch.
#   task 21, digitsum s3: TIMEOUT at 720 min, rule 39,170 of 42,980 s. It goes on from SHARED/state_v18/digitsum_3.
# The same body, with two changes, as npnr suggested (490b807ef6):
#   * the rule patches, after the two task patches: research/data/rulefast/walkc.patch, rule3, rule4, rule5a, rule5b.
#     This is exactly the tree research's two 61-route checks passed: rule3 + rule4 61 / 61 SAME, then rule5 61 / 61
#     SAME, every output file of the rule byte for byte at both bands (research/data/rulefast/README.md,
#     rule34_rows.tsv, rule5_rows.tsv; the stack checked to reproduce that tree file for file, 2026-12-04 21:4x).
#     On those checks the rule's wall for these kernels was 0.40 (isprime) and 0.13 (digitsum) of today's. The rule
#     memos of digitsum's state are keyed on the rule's code, so they miss and its remaining rule work is redone, faster.
#   * CA_JOBS=4 and DRAW_JOBS=4 on 4 cores: the per-line sensitivity workers 4 at a time (deterministic; the same
#     results as 1 at a time, corner_audit.py's CA_JOBS note) and the four draws at once, as every resume part has.
# suite13t_s5a_v18_3a (FILED 2026-12-03 20:49 UTC): flow v18 = flow v17t8 (below) with
#   * in-place sizing as the ONLY sizing path (research/tools/auto/auto_size.sh at 217e8174eb: AUTO_INPLACE's knob is gone, the
#     route is sized inside nextpnr by research/tools/inplace/size_step.sh each round; the owner 12-03 18:30 "a fix is just fixed");
#   * the memory-port fork fix (4051a2b05b, audit T258 (b1)): the host split and every station's claim are one LUT6_2 each;
#   * npnr's READY a18 (FOR-NPNR 2026-12-03 19:38): a16 + the router2 crash fix + the re-place in process (up to 8 attempts at
#     seeds S + 100 k when the bench clock misses --freq = 83 MHz) + the five NEXTPNR_* flow knobs as constants (the export line
#     drops them). Run with TC=$SHARED/research_tc/npnr_a18 (a copy of npnr's tc/a18 from np_np_build_a18: nextpnr sha256
#     8eb763d9512916cd, built from patch f3cce985b48df28a; toolchain.sh 10 ok here; its proofs P1 sdf 27c6fabb, P2 24e668aa, P3
#     8 attempts then the refusal, all as npnr's desktop x34). AUTO_SEED_TRIES=1: the in-process re-place is the retry;
#   * each task's time by phase: research/tools/prof/phase_prof.py samples the task's process tree and writes OUT/phases.txt
#     (wall and CPU per phase; it reads /proc only). The owner 12-03 20:35: "publish the phase times in each task's summary".
# Control: flow v17t8's same (kernel, seed), as in the v17ip A/B. That A/B (191 of 248 tasks at filing; research/data/inplace_ab/
# pair.py): in place P 0.920 geomean over 104 pairs, call latency 0.905 over 161, task wall time 0.58 at the median; its 21
# non-PASS were a16's router2 crash (18 PNR-TIMEOUT, fixed in a18) and the memory-port fork (test_memory_2 s1 / s2 FAIL, and
# test_memory_1 s4 FAIL 3 / 4 draws: a 48 ps runt on a umem_controller1_uport net in draw 10403 -- the T258 class the LUT6_2 fix
# removes).
# PREDICTION, written before filing: P geomean -6 .. -10 % against v17t8 over the pairs both ship; call latency -7 .. -11 %; no
# nextpnr crash; test_memory_1 / test_memory_2 PASS on every seed; PASS count >= v17t8's on each seed minus 1; task wall time
# 0.5-0.65 of v17t8 at the median; the phase tables show the GLS (draws, corners, rule-internal) as the largest share of a task.
# Own state dir (state_v18).
# (the v17ip part's header follows; flow v17t8 = its arm without AUTO_INPLACE, on a15 with AUTO_SEED_TRIES=8)
# suite13t_s5a_v17ip_3a (FILED 2026-12-03 14:17 UTC): the in-place sizing A/B (PROGRAM 2026-12-03 03:00: "adopt it as a
# flow version by an A/B (P, call latency, compile time, PASS)"; npnr FOR-RESEARCH 2026-12-03 11:15 "READY: a16").
# Arm = flow v17t8 (the v17 part below with AUTO_SEED_TRIES=8, as its _bf1 retries ran) + AUTO_INPLACE=1
# (research/tools/auto/auto_size.sh, header): every route is sized INSIDE nextpnr by npnr's a16 (TC=
# $SHARED/research_tc/npnr_a16, a copy of npnr's tc/a16 from np_build_a16: nextpnr sha256 8ea1dd8ebae975ea, toolchain.sh
# 10 ok; NEXTPNR_SIZER_FMIN in it, not in a15), which runs research/tools/inplace/size_step.sh (npnr's, vendored: the
# loop's own rule() and race steps on nextpnr's routed state) each round; the start is research/tools/inplace/
# start_sizes.py (estimate x its kind's v16 median, >= 2); a clean route ends the loop. PNR_TIMEOUT=21600 (one nextpnr
# run now holds up to 7 rule evaluations; npnr's gcd s1: 4-18 min each). Own state dir (state_v17ip). Every other
# variable is the part's own export line.
# Control: v17t8's same (kernel, seed): the v17 part's result, or its _bf1 retry's for a task v17 lost to the bench
# clock. a16 with the sizer unset routes as a15 byte for byte (npnr; np_build_a16's repro: v14 binary_search s1 sdf
# 49bac850), so the arms differ by the in-place sizing and its start only.
# PREDICTION, written before filing: P geomean -5 .. -10 % against v17t8 over the pairs both ship (npnr's 11 local
# routes, one each: -8.8 % against v16's shipped); call latency lower by about as much; >= 85 % of tasks CLEAN at it 0;
# no draw FAILs; PASS count within 2 of v17t8's on each seed; the flow's wall time per task lower at the median (one
# build with rounds instead of 5-10 builds). Risks named before: a line cut to one element cannot be grown again in the
# same build (a second build then); the 83 MHz check on the edited route (build_bench.sh still applies it: a miss is a
# retry on S + 100); the slow-rule kernels (gcd, digitsum, sobel, video_filter) inside one nextpnr call.
# Local before filing (this request file through research/tools/suite/local_part.sh, research_tc/npnr_a16): xorshift s1
# PASS 4 / 4, P 13193 against v17's 17036 (-22.6 %), call latency sum 25068 / 33060 ns, CLEAN it=1 (search), both
# builds sized in 4 evaluations, 44 min end to end; binary_search s1 CLEAN it=1 (search), P 26511 against 28994
# (-8.6 %), EQUIVALENT, draws running at filing.
# (the v17 part's header follows)
# suite13t_s5a_v17_3a (FILED 2026-12-02 23:26 UTC): flow v17 = flow v16 (below, unchanged) +
#   * the npnr bot's READY a15 (patches/nextpnr-xilinx-async-timing.patch, sha256 db832116dc330abe): nextpnr's final timing
#     report charges each LUT input pin's site-pin delay by default (the owner, PROGRAM 2026-12-02: "just fix the report"),
#     so cells/hw/build_bench.sh's 83 MHz bench-clock check reads the pin-inclusive number; the route, the SDF and the fasm
#     are a13's. Run with TC=$SHARED/research_tc/npnr_a15 (a copy of npnr's tc/a15, np_build_a15: nextpnr sha256
#     6c6bfd3cddc05cfc; toolchain.sh 10 ok; NEXTPNR_LUT_PIN_STA present, absent from a13 and the installed binary);
#   * the committed graph directories named like flow routes (research/data/eventgraph/graphs/su_*: 9, from old runs) are
#     removed in this task's own checkout before the flow runs: lane2_run.sh copies a route's graph files over them only
#     when they are produced, so a P = NA route of the same name was decomposed from another route's files (journal
#     2026-12-01 06:26, "a stale-graph hazard"); the files stay committed as the evidence they are.
# Control: flow v16's same (kernel, seed). PREDICTION, written before filing (npnr's, with mine): about 1 build in 10 misses
# the bench clock at its first placer seed (v16's shipped sample: 22 of 218 under 83 MHz pin-inclusive); every route that
# ships is >= 83 MHz on the pin-inclusive report; P and call latency within route scatter of v16 (pooled medians within
# +-2 %: a15 changes no route, only which seeds are kept); a kernel whose harness misses on most seeds (video_filter: v16 s3
# 76 / 61 / 67 MHz pin-blind) may end BUILD-FAILED at more seeds than in v16 -- that is the bar working, not a regression.
# Own state dir (state_v17).
# (v16 header follows)
# suite13t_s5a_v16_3a (FILED 2026-11-30 23:00 UTC): flow v16 = flow v15 (below, unchanged) +
#   * the npnr bot's READY nextpnr (patches/nextpnr-xilinx-async-timing.patch, sha256 007a56666e53a509) with its five
#     knobs NEXTPNR_LUT_PIN_DELAY=1 NEXTPNR_LUT_A6=1 NEXTPNR_ASYNC_DPATH=1 NEXTPNR_ASYNC_DPATH_ALL=1 NEXTPNR_ASYNC_CTRL=0.95,
#     run with TC=$SHARED/research_tc/npnr_a13 (a copy of npnr's tc/a13: the image's toolchain + that patch; nextpnr
#     sha256 d1eac53c4368a52a, which passes every cells/verify/toolchain.sh fingerprint) until the image carries it --
#     npnr's arm TFC on flow v14 s1: P geomean 0.936 over 19 kernels, call latency 0.920 over 12, 31 / 31 PASS;
#   * SUITE_NRUNS_NONDEGEN=1 (audit T243): a memory kernel whose arrays after 2 transactions are its fill again is
#     judged at an odd count (only image_resize today).
# Control: flow v15's same (kernel, seed). PREDICTION, written before filing: P geomean -3 .. -9 % against v15 over the
# kernels both judge; call latency the same or better; no PASS lost; image_resize judged at 3 transactions.
# Filed when every v15 part was submitted (22:58 UTC; suite_one.sh's SUITE_NRUNS_NONDEGEN committed with this file),
# without waiting for npnr's seeds 2-4 (np_v14ab_tfc4, not started at filing): two of the patch's routes ran on silicon
# first (BOARD-QUEUE items 60 / 60b: both PASS, per call 0.941 and 0.736, inside npnr's ranges), and this request is
# itself the 4-seed suite measurement on the flow that would ship it.
# (v15 header follows) suite13t_s5a_v15_3a (2026-11-30; each task applies research/data/twoport/gls_rule_portb.patch and research/data/padstall/corner_audit_padstall.patch in its own checkout, below):
# flow v15 = flow v14 (this part's body and environment) +
#   * the store token, BDC_STORE_LOOPTOKEN=2 + BDC_MEM_TOKLINK=1 -- farm A/B suite13t_s5a_v14st2: 37 same-seed pairs against v14,
#     median -15.4 %, geomean -13.2 %, 31 faster / 6 slower, 0 wrong answers; on silicon items 51 / 52 (1.270x, 1.394x);
#   * the second RAM port, BDC_STORE_LOOPTOKEN_FIFO=3 + BDC_MEM_2PORT=1 + BDC_STORE_OPLINK=2 + BDC_MEM_TOKLINK_DEPTH=2
#     (research/data/twoport/) -- farm A/B suite13t_s5a_v14tp (running at filing: test_stdint / mul_example -42 .. -48 % against
#     the token arm on every seed, every route PASS); on silicon items 56 / 57: 1.81x / 2.07x / 1.99x per call, every array right;
#   * DRAW_MODEL=m50 in place of m36 -- the draws at every cell class's measured band (item 36's CARRY4 / F7, item 48's one band
#     for chains and logic, item 50's RAMB18 and slice FF) with per-route strata (claude/audit T206's coverage gap).
#   * CA_PAD_STALL_PS=10 -- the rule-E pad runaway fix (research/data/padstall/; corner_audit.py undoes a pad that bought
#     under 10 ps and moves to the next line): farm A/B suite13t_s5a_v14ps at filing 29 of 52 tasks in, 29 PASS rule-clean;
#     the runaway routes fall (sqrtsub s2 -48.7 %, s4 -48.6 %, if_loop_2 s3 -43.5 %), routes whose audits never stalled
#     rebuild v14's; P geomean -11.1 % over 16 pairs, call latency -4.2 % over 29.
# Left out, with the reason: the fusion cap 8 (farm A/B suite13t_s5a_v14fc8: no gain), the chain band (previews: no gain), the
# RAM-band rule (spends margin; no A/B).
# Control: flow v14's same (kernel, seed). Own state dir (state_v16). 32G per task (share_test_2's final stack under the token
# ran out of 16G in v14st2). PREDICTION, written before filing: the 9 kernels the second port reaches 30-60 % below v14 (2.0-2.6x
# in the previews); the other store kernels the token reaches -5 .. -25 %; every other kernel within route scatter of v14 (the
# knobs leave its emission byte-identical); no kernel loses PASS; under m50 draws no route that passed m36 fails.
# AMENDED 2026-11-29 12:2x (before this part was submitted): AUTO_PNR_RETRY=1 -- an iteration whose nextpnr run fails
# its own post-placement validity check (a placer defect another seed walks past; video_filter s1 lost at it 0 in v13_1b
# and v14_1b, SLICE_X0Y12/A5FF) is built again on seed S + 100 / S + 200, as a missed bench clock already was. It changes
# only builds that would otherwise fail (research/tools/auto/auto_size.sh build(); research/JOURNAL.md 2026-11-29).
# flow v14 = flow v13 as amended 2026-11-29 (below: DRAW_MODEL=m36, SUITE_CORNERS) + ONE opt-in knob, general (no
# kernel named) -- research/JOURNAL.md 2026-11-29:
#   * CA_CELL_BAND=m36: the sizing rule prices CARRY4 / MUXF7-F8 at board item 36's band (claude/board
#     results/2026-11-29-item36-carry: CARRY4 y 0.37 / 0.36, F7 0.32, with LUT-only rings at x 0.233 / 0.228 the same
#     night), carried to each rule corner (0.20 -> CARRY4 0.355, F7 0.312; 0.31 -> 0.482, 0.431), where it priced them
#     at SLOW_MAX ("never measured"). The judge (v13's m36 draws) tests exactly that band. Static estimate on the current
#     critical cycle (research/tools/corner/rule_static_route.sh, five v10 seed-1 routes): collatz -12.3 %, collatz64
#     -3.2 %, branchloop -2.5 %, lfsrfind and memsum 0. Local preview, collatz s1: P 13.81 ns (v10's same seed 14.48).
# Control: flow v13's same (kernel, seed) -- the same judge, so PASS counts and P compare directly.
# AMENDED 2026-11-29 (before this part was submitted; every v13 part was still waiting -- research/JOURNAL.md that day):
# DRAW_MODEL=m36 -- the owner (PROGRAM.md, 2026-11-29: "Replace the draw model's uniform [0.20, 1.0] for these cells"):
# the draws take CARRY4 / MUXF7-F8 from board item 36's measured point (research/tools/corner/bench_gate_m36.sh) -- and
# SUITE_CORNERS="slowmax meas" -- every Dynamatic ratio names both sides' corner: the judged route's P also at SLOW_MAX
# and at the measured band on the result line. Neither changes the sizing loop or a route (P at the flow column is as
# before); only the draws' CARRY4 / F7 band and two extra timing runs at the end. Flow v12 (the control) keeps the old
# draws, so PASS counts are compared with that in mind; P is compared as before.
# Added 2026-11-22 (research/JOURNAL.md that day), before this part was submitted: AUTO_SEARCH_KEEPDEPTH=1
# AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1. KEEPDEPTH builds the search's structure with the base route's link depths
# (bdc's token floor lowered them, so the search's predictions failed on quadrec only: census of v10's 89 search
# structures, research/data/keepdepth/). SEARCH_OVERBUILD gives a search structure whose raise-only routes did not converge
# the late phase's overbuilt BD_SYMTRIM routes (17 of v10's 132 searches never converged). SHIFT_MASK masks a variable
# shift amount to log2(width) bits (poison above; only varshift and gcd change; research/data/shiftmask/). Local test,
# quadrec s3: the pinned structure's first overbuilt route rule-CLEAN as built, shipped at 25.98 ns vs the loop's 43.98.
# AUTO_CKPT=1 added 2026-11-22 before this part was submitted (research/JOURNAL.md 2026-11-22): final()'s full stacks
# and trim-step rule runs and the draws are memoized by content in the task's auto/ files, so a resume (from $SHARED)
# no longer redoes them; results are unchanged by construction (a memo is keyed by every input its run reads).
# Memo files stay out of OUT/auto.
# suite13t_s5a_v14_3a: seed 3, kernels 1-31 of KS
# flow v13 = flow v12 + three opt-in knobs, all general (no kernel named), each measured first (research/JOURNAL.md
# 2026-11-21 18:52 - 2026-11-22 00:02):
#   * AUTO_RACE_KAPPA=0.13: the latch-fed steer race checked at formal's split corners (research/tools/race_kappa.py:
#     request at each arc's corner minimum, condition at its maximum; = formal's ctl term, B37), its link padded below
#     0.13 (formal B32's separation: 9 of its 10 adversary failures inside 0.20 were at <= 0.125). Why: v10 sqrtsub s4
#     and v11 test_flatten_array s2 passed AUTO_RACE_Z=4.5 yet lose formal's race-only adversary at kappa 0.03 (B32 /
#     B36); 7 of the 19 adversary failures at <= 0.10 are this class (B38). Local: on both routes the check fires
#     (kappa 0.011 / 0.000 = formal's slacks) and the padded re-route is at 0.43 / 0.24; under v10's environment the
#     extra route cost sqrtsub s4 its convergence (NOT CLEAN), under v11's the late phase made test_flatten_array s2
#     clean one route later, PASS 4 / 4, at +11.6 % call latency (research/data/racek/README.md).
#   * BDC_MEM_FASTFALL=2: the memory port's setup / clock-to-out lines rise through their elements and fall in one
#     (bd_mem_ff), on every port -- =1 never reached the arbitrated host port (binary_search, mul_example,
#     test_bool_array, test_memory_1 / 2, test_stdint built byte-identical routes to v10's under it). The mff A/B
#     (v10 + =1, seeds 1-2): P ratio 0.953 over 12 clean pairs. Local =2 runs (the arbitrated port as bd_mem_ff, a
#     GLS first): test_stdint s1 / s2 PASS 4 / 4 (P 49.21 / 46.21 vs v10 53.27 / 47.89), mul_example s1 PASS 4 / 4
#     (55.77 vs 56.03), all rule-CLEAN, arrays right, no pulse under 1 ns.
#   * AUTO_TRIM_PORTS=1: the cycle-scoped trim also reaches a memory port's own lines (cycle_macros.py never mapped
#     them). Same-route tests on mff routes (research/data/trimports/): dot2 s2 -10.1 %, gather s2 -13.1 %, gather s1
#     -6.4 %, if_loop_2 s1 -14.4 % (P ratio 0.89 geomean), 16 / 16 draws PASS, rule-CLEAN; mul_example s2 (plain port)
#     unchanged.
# Control: flow v12's same (kernel, seed). PREDICTION (before any task): on non-memory kernels v13 ships v12's route
# except where a latch-fed race is below 0.13 (formal's census: about a third of the routes with such a race), with no
# kernel losing PASS; memory kernels' P lower than v12's on the geometric mean (the port is 42 % of their cycles,
# median); no draw fails.
# The GLS / rule-B patch for the second RAM port (research/data/twoport/gls_rule_portb.patch, md5 17706399: port B in
# cells/gls and cells/verify, plus the DSP48E1 constant-LUT folds of 2026-11-30) is applied HERE, in this task's own
# checkout (research/cluster/README.md: each task has a checkout of its own), not committed: those paths are memo keys
# of flow v14's resume parts, still being filed for its 720-min kernels (sobel, video_filter, gcd, digitsum, digitdiv).
# Applied once; a rerun finds it applied. Without it fasm2net refuses a RAMB18 with port B on. One-port routes are
# byte-identical with it (checked). This request has its own state dir, so no memo crosses the patch boundary.
# The same for research/data/padstall/corner_audit_padstall.patch (md5 858ca897; CA_PAD_STALL_PS, unset byte-identical).
# The toolchain: a copy of npnr's tc/a13 in research's own $SHARED space (the image's toolchain + nextpnr-xilinx-async-timing).
# $SHARED state (added 2026-11-20 15:45 UTC, before this request started; the flow is unchanged): suite13t lost ~30 % of
# its tasks to the 240-min limit (13 kernels on every seed so far), most after their loop had shipped. This task's auto/
# files also go to $SHARED/state_v16/K_S every 5 min (non-empty files only, each by rename); a later request with this
# same body (a resume part, filed with the tasks that ran out of time) finds them and goes on: AUTO_RESUME (the loop from
# its last ratchet step, then the search phase and the final stacks again) or, when the loop had finished,
# AUTO_TRIM_ONLY (the shipped route rebuilt from its sizes, seed and structure, checked by sdf md5, trimmed and timed
# again), then the draws. The trim records are dropped first (it_I.txt gets the untrimmed line back: same route, same
# sdf). A task that ends with a result line removes its state.
set -uo pipefail
for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch research/data/rulefast/walkc.patch research/data/rulefast/rule3.patch research/data/rulefast/rule4.patch research/data/rulefast/rule5a.patch research/data/rulefast/rule5b.patch; do
  if git apply --reverse --check "$P" 2>/dev/null; then :; else git apply "$P" || { echo "status=FLOW-FAILED (git apply $P)" > "$OUT/result.txt"; exit 0; }; fi
done
rm -rf research/data/eventgraph/graphs/su_*   # flow v17: no committed graph files under a flow route's name (header)
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not the binary v18 was filed for, 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
KS=(xorshift collatz collatz64 ipow gcd isprime straight countloop sqrtsub nest3 twoloops brhash lfsrfind quadrec horner fold64 varshift cmpchain nested branchloop digitsum digitdiv divmodu divmods test_divui memsum dot2 gather fill factorial iterative_division iterative_sqrt test_loop_free test_int16 test_bitint unused_arg if_loop_1 if_loop_2 sumi3_mem fir simple_example_1 while_loop_3 if_convert test_memory_1 test_memory_2 test_bool_array binary_search mul_example share_test_2 test_stdint spmv sobel test_flatten_array image_resize vector_rescale stencil_2d iir share_test_1 single_loop loop_path nested_loop video_filter)
NK=${#KS[@]}
K=${KS[$(( TASK - 1 + 0 ))]}; S=3
export CA_JOBS=4 DRAW_JOBS=4 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
echo "suite13t_s5a_v18 kernel $K seed $S (flow v18; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v18/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v18/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # flow v18: the task's time by phase (header)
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
