# selab: BDC_SEL_INIT (loop-header selects from the test's fork) re-cut for flow v33, speed A/B ready to file

Helper selab, 2026-12-23 (PROGRAM 5 item 10; owner 12-22 23:16 item 6, first lead). Times from date -u.
The change and its first evidence (flow v30, npnr_a18): research/data/selfork/README.md. This directory re-bases it on
claude/research 1bc7e86ca7 (flow v33, npnr_a21 e5015ac1c00ecc25) and cuts the A/B the way heldab re-cut fofall
(research/data/fofall/README.md "Re-cut for flow v32"): v33's code check, v32_tc's nextpnr pin, kwin= at ship as the figure.

## 1. The patch (selinit_v33.patch; applies at 1bc7e86ca7)
- bdc/emit.py is unchanged since selfork's base 50388a0c84 (v33 touched only the frontend: fe_prefetch.py, fe_exitmerge.py,
  frontend.sh), so selinit.patch's emit.py / selinit.py hunks apply as they were.
- Rule hunks (memo keys): cells/verify/tighten.py (RE_UPSTREAM_BD_LINK, RE_LATCH_STOP, RE_BD_LATCH accept `gbit[N]`;
  latch_data_pins drops the reset pin) and research/tools/corner_audit.py (CA_ODD_LINKS's latch regex, 2 places) apply at the
  moved line numbers. Checked against what moved since 50388a0c84 (078d2d23c0 divack3, 61d6c3a6bd signoff, 0647ce6577
  sign-off set): the new code reads latches only through T.RE_BD_LATCH / latch_enables / latch_data_pins /
  upstream_bd_links (the patched helpers) or `.ucap.`; no new latch-name regex needs `gbit`. arc_later / later=True wrap the
  same enables (the gbit bits come in through RE_BD_LATCH like any latch). ce_return.py's C-element test and its INIT-dead
  arc cut (078d2d23c0) are reset-polarity agnostic: the holding controller (INIT FFB2) and the 00B2 one have the same live
  pins. race_find / race_kappa key on the select link's `lat.odd.u`, which the change keeps (index fork -> select link).
- One test changed: test_sel_init.py's break case was binary_search; at v33, step 4h (exitmerge v2) gives each of
  binary_search's two loops one exit and both headers convert (rtl: PASS 7/7, WRONG FAIL 0/7). The break case is now
  lfsrfind x2 (refused, byte-identical), plus a new test that binary_search converts 2 headers at reset 0.
- Tests at 1bc7e86ca7 + patch: pytest bdc 151 passed, 3 skipped = HEAD's 145 + test_sel_init's 9 (the 3 skips need
  Dynamatic's build at <repo>/dynamatic, absent from a fresh worktree: test_exitmerge x2, test_prefetch);
  pytest cells/verify 116 passed; cells/verify/test_rst_latch.py 4 passed, and 4 FAILED against HEAD's tighten.py (its NEG).

## 2. Emission census at 1bc7e86ca7 (census_raw.tsv; helper keep/census/)
232 fixtures (cloud/fixtures/frontend*, research/data/validation/fixtures/frontend*), v32_emit's environment:
- 189 compile; 43 do not, the same on HEAD (lsq 38, memory size 2, MLIR parse 3).
- knob unset vs HEAD: 189 / 189 byte-identical. v33_check passes on the patched tree (rc 0).
- knob on: 155 change, 34 byte-identical, 0 refused emissions; 246 headers converted (= the init links in the text on every
  fixture), 43 refused, 227 joins left alone.
- refused: loops with a break that 4h did not merge (iterative_sqrt, lfsrfind: every form; unroll2's per-trip exits;
  ns_search 3 of 4 headers); 3- / 4-operand headers (nest3, nested, sobel, isprime unroll2); a header test with an
  unconditional back edge (stencil_2d, sobel); single-block loops whose exit the plan's block graph does not see
  (crcu8, modul64, usqrt: "0 exit edges", refused conservatively).
- The suite's SHIPPED forms (headline38/ours_u8m.tsv = v32's base; binary_search x2 at v33; validation/table/ours_val.tsv):
  144 of 152 headline routes and 48 of 60 validation routes change. Unchanged: iterative_sqrt, lfsrfind; crcu8, modul64, usqrt.

## 3. The A/B (sel_ab.sh, tasks.txt, sel_judge.py, requests_NOT_FILED/)
6 kernels x 4 seeds x 2 arms = 48 tasks, each kernel in its v33 SHIPPED form, built alone through suite_one.sh as
suite_x4.sh builds that form; the sample by kind of selfork section 8, re-cut before any arm result:
twoloops x8 (two loops; x8 ships since v32), fill x2 (memory), collatz64 p8 (round on FALSE: swapped, reset 1),
binary_search x2 (NEW: converted at v33, replaces the built-in null), loop_path x2 (store-bound), countloop x8 (wide test fork).
- Body checks: v33_check on the checkout; v32_tc (a21, toolchain.sh BD_NPNR_REQUIRE=a21); arm: the patch committed in
  $RUNS/wt_sel, v33_check again there with the knob unset; each task's emission must equal the census's (expect column).
  NEGs (keep/starttest/body_negs.txt): wrong expect, a checkout that already has the patch, no npnr_a21, a patch that does
  not apply: all FLOW-FAILED before any build.
- Judge (sel_judge.py): kwin sel / ctl per pair, geomean per kernel, RUNAWAY screen (fofall's), BUILT test (init links per
  routed netlist = census, ctl 0). NEGs (keep/judge_negctl.txt): 1.05x pairs flag (2); 0 init links -> VOID; a FAIL -> LOST.
- Requests: selab_ab (tasks 1-32, x2 / p8, 16G, time 300) and selab_ab8 (33-48, x8, 32G, time 720 = cap). Lines 49-50
  (twoloops x4 s1) are the local start-test only.
- Other converted kernels for the later suite (not in this A/B): headline branchloop, collatz, digitdiv, digitsum, dot2, fir,
  fold64, gather, horner, if_convert, if_loop_1, if_loop_2, iir, image_resize, ipow, iterative_division, memsum, mul_example,
  nested_loop, quadrec, share_test_1, share_test_2, single_loop, sqrtsub, sumi3_mem, varshift, vector_rescale, video_filter,
  while_loop_3, xorshift (30); validation bit_count, countnegative, crc32buf, edn_fir, expint, fibcall, if_loop_3, matrix,
  ns_search (1 of 4 headers), prime, test_memory_10, test_memory_12, test_memory_18, xbingcd.

## 4. PREDICTION and decision rule: PREDICTION.txt (written 2026-12-23T11:10:23Z, before any routed result)

## 5. Start-test (local, farm-like; helper keep/starttest/)
Checkout: a worktree at 1bc7e86ca7 + research/data/selab/{sel_ab.sh, tasks.txt, selinit_v33.patch} committed (0687b7c7d5),
the body run as the farm runs it (RQ=selab_start, RUNS / OUT per task, TMPDIR short, COLUMNS=1000), tasks 1 / 2 (fill x2 s1)
and 49 / 50 (twoloops x4 s1). toolchain.sh with BD_NPNR_REQUIRE=a21: rc 0; every route by nextpnr npnr_a21 e5015ac1c00ecc25;
sim gensim@5384c269. The arm lanes checked out the arm's own local commit (t1 72bec633d5, t49 de76edb043), the ctl lanes
0687b7c7d5. CPUs: 1 (fill), 2-3 (twoloops), shared with the census early on, so the walls are upper bounds.

| task | wall (UTC) | result.txt | kwin ps | lat_call_sum ns | P | init links (every routed netlist) |
|---|---|---|---|---|---|---|
| 1 fill x2 s1 sel | 11:10:52-11:57:16 | PASS 4/4, clean, it=0, EQUIVALENT, ctl_fail / ctl_flip ok, sdf bd0a5db4 | 938345 | 1188 | 18560 | 1 (census 1); kernel.v 8c1cd17d = census |
| 2 fill x2 s1 ctl | 12:01:28-12:39:51 | PASS 4/4, clean, it=0, EQUIVALENT, ok / ok, sdf 7c4282ce | 1022624 | 1272 | 20269 | 0; kernel.v 02ae7ff1 = census |
| 49 twoloops x4 s1 sel | 11:10:50-14:56:03 | PASS 4/4, clean, it=0 (trims 1; an it=1 route was built too), EQUIVALENT, ok / ok, sdf b4285570 | 3253329 | 3768 | 14600 | 4 (census 4); kernel.v 528c7824 = census |
| 50 twoloops x4 s1 ctl | 15:02:03-15:52:40 | PASS 4/4, clean, it=0, EQUIVALENT, ok / ok, sdf 4ba0e0aa | 3167637 | 3660 | 14669 | 0; kernel.v 6730dc75 = census |

sel / ctl, one seed each (sel_judge.py --local): **fill x2 s1 kwin 0.918** (bench 0.934, P 0.916): inside the predicted
0.78-0.95. **twoloops x4 s1 kwin 1.027** (bench 1.030, P 0.995): OUTSIDE the predicted 0.78-0.95, on the slow side. One
seed is a sample: fofall's four v32 ctl routes of twoloops x4 spread 3.16-3.32 M ps (the s1 ctl here reproduces fofall's v32
s1 ctl: P 14669, kwin 3.17 M; v33 did not change this netlist), and the arm's 3.25 M sits inside that spread; a 14-22 %
gain does not. So on this seed the select change bought nothing on twoloops x4 (see section 6).
- Routed GLS of the shipped route (bench_gate GATE_ANNOTATE=1, GATE_RUNTS=1, oracle from kernels/ C), both corners:
  fill sel PASS 5/5 at SLOW_MAX (412 cyc) and FAST_MIN (212), ctl PASS 5/5 (436 / 220); twoloops sel PASS 11/11 (1235 /
  579), ctl PASS 11/11 (1197 / 562); all EQUIVALENT, runts 0. ANNOTATE_DONE on all; HEAD's annot_gate.py reports 179 (fill)
  / 153 (twoloops) SDF warnings on arm and ctl alike, all of them its own regexes refusing xray_fastmax's `/* FAST_MAX n */`
  comments (0647ce6577); with keep/annot_gate_fastmax.patch's regexes: 0 warnings on all 8 runs (section 7).
- NEG (the arm's own bitstream, only the init links' latch reset bits inverted: wrong_bits.py, fasm2frames / xc7frames2bit,
  same SDF): fill 2 latch cells / 2 FASM lines: FAIL 1/5 MEMORY wrong at both corners; twoloops 8 cells / 8 lines: FAIL 2/11
  (hang, ~900k cycles) at both corners. The reset value of the init links is load-bearing, and the GLS sees it.
- Body NEGs (keep/starttest/body_negs.txt): FLOW-FAILED before any build on a wrong expect, a patched checkout, no npnr_a21,
  a patch that does not apply. Judge NEGs (keep/judge_negctl.txt): 1.05x flags, 0 init links VOIDs, a FAIL is LOST.
- Not start-tested: an x8 task (the 16 GB budget; the x8 path is the x4 path with tag u8) and a p8 task (collatz64).

## 6. Why twoloops x4 s1 did not gain (start-test routes only; one seed; helper keep/starttest/twoloops_diag.txt)
- Per vector (kwinlog, mean of 4 draws x 2 calls, sel / ctl): loop 2 alone (a = 0x7fffffff, n = 0: 255 trips of loop 2)
  0.994; vectors dominated by loop 1 LOSE: n = 30 (0 trips of loop 2) 1.053, n = 128 (+56) 1.080, n = 20 (+15) 1.045;
  short calls 0.98-0.99. So the predicted gain on loop 2 (selfork: -19..-27 % per main iteration; reviewer -25..-30 %) is
  -0.6 % on this route, and loop 1 costs ~1.3-2.0 ns more per x4 iteration (selfork: 0..+0.3 ns).
- Loop 2's ring (the P graph: pc/u4_twoloops_1_0_meas/eventgraph, auto marker cond_br47 over 61 equal intervals of the
  255-trip call; research/tools/eventgraph/cycdecomp.py): ctl P 14333 ps = cond_br47 -> trueResult_90 (the control token)
  -> control_merge9 (rlink, f, olink) -> the 4-way select fork -> ulink_n186__2 -> mux14 -> cmpi7 -> test folink -> cond_br47.
  sel P 14271 ps (-0.4 %) = cond_br45 -> ulink_n_trueResult_86 (3-stage pipe into ANOTHER header mux's data) ->
  ulink_n186__1 (that mux's select link: its ack) -> ufork45 (the select fork's ack join) -> ulink_n213__5 (the init link)
  -> ulink_n186__2 -> mux14 -> cmpi7 -> folink -> cond_br45. The control merge left the ring, as designed, but the ring
  closed again through the select fork's acks: mux14's next select waits until every header mux has taken the current one,
  and one of them waits for its data from the previous trip's cond_br. Cond_br -> mux14's select: ctl ~4.6 ns, sel ~4.2 ns.
- Loop 1's extra cost is not traced (no event graph of a loop-1 interval was built). Routing scatter between two seeds is
  several % per kernel (fofall's four v32 ctl routes: kwin 3.16-3.32 M), so one seed cannot separate structure from
  placement. The RTL (zero delay, a crude predictor, which PREDICTION.txt did not weigh) already said "small" for twoloops:
  at v33 twoloops x4 sel 1238 / ctl 1256 cycles (-1.4 %, the same as v30), twoloops x8 1208 / 1226 (-1.5 %), countloop x8
  588 / 594 (-1.0 %), against binary_search x2 1602 / 1710 (-6.3 %) and fill x2 (v30) 308 / 326 (-5.5 %; routed -8.2 %).
- What this does to the prediction: PREDICTION.txt stays as written (before any result). Read against it, the start-test
  is one in-range pair (fill 0.918) and one out-of-range pair on the slow side (twoloops x4 1.027, falsifier "twoloops
  >= 0.97" hit on one seed of the non-shipped form). Twoloops x8 has the same 4 init links and the same select forks; if
  the x8 pairs follow x4 s1, twoloops x8 sits near test (2)'s 1.03 line. A lead, untested: a 2-stage select link per mux
  (capacity, not delay) would let the select fork run one trip ahead of the slowest header mux.
