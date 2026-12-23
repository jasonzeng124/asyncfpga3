# T274 C5: selab's judge and the BDC_SEL_INIT adoption (auditor helper c5)

Status: FINAL (20:58Z). The local v34 pair finished at 20:57Z.

Trees:
- research 9fe13b205c (own worktree rs);
- farm results claude/cluster 4a0286d5ff (/tmp/bot/t273/cl/results);
- selab_ab ran at 2f6cb8163e (pre-v34) and is done (32 / 32 COMPLETED). selab_ab8 is "submitted", with no result in 4a0286d5ff (as of 18:09Z).

Scratch (not committed anywhere):
- /tmp/bot/t274/c5/fe = git archive 2f6cb8163e + `patch -p1 < selinit_v33.patch` + a dynamatic symlink (frontend.sh);
- /tmp/bot/t274/c5/clone = a PRIVATE `git clone --shared` of the repo at 9fe13b205c, for the local v34 pair. selab's own
  sel_ab.sh commits the patch there in its private wt_sel, as on the farm. No existing repo or worktree was committed to.
- My worktree rs was checked out at 2f6cb8163e and patched only to run rule_code.sh. It is restored to 9fe13b205c and
  clean.

## Verdict table

| id | claim quoted | verdict | evidence | note |
|---|---|---|---|---|
| C5-1 | PREDICTION.txt "written 2026-12-23T11:10:23Z, BEFORE any routed result"; the decision rule "fixed before any arm result" | **CONFIRMED** | The keep copy ($SHARED/helpers/selab/keep/PREDICTION.txt) has mtime 06:10 -05:00 = 11:10Z, before the start-test (11:10:50Z). md5 7fe49c5d = committed copy. First commit 60a72275f0 at 16:06:37Z; request filed 16:06:19Z. Farm checkout 2f6cb8163e (16:22Z) contains it unchanged; selab_ab finished 17:57:44Z. Since 60a72275f0, `git diff --stat` on research/data/selab/ shows only judge_selab_ab_part1.txt added, so sel_judge.py is the filed version. | The stamp before the start-test rests on file mtime plus the helper's word. Git proves only "before the farm results". |
| C5-2 | "Does sel_judge.py pair, read and decide as PREDICTION.txt says?" | **OVERSTATED** (the letter is right; the verdict line can never say DEFAULT) | Rule (1) maps to sel_judge.py:125-127 (lost only if BUILT ok, :126). Rule (2): kwin geomean per (kernel, form) :128, :135-142; fewer than 4 pairs UNDECIDED :139-140; NA kwin is None at :115-116 and :136. Rule (3): built() :70-83 called at :109-114; VOID gets no ratio (:116) and is never read. Verdict :146-147. **Defect D1:** tasks.txt task lines 49-50 (twoloops x4 s1, start-test only, in no request) are judged as kernel "twoloops x4" with at most 1 pair, so they are always UNDECIDED and :146 can never be true. NEG (out/judgeneg/): 48 fabricated passing pairs give "NOT YET"; the same without lines 49-50 give "DEFAULT (rule holds)". **D2:** pairing is by tasks.txt adjacency (:101-103) and result-dir number (:32-42); task.txt's kernel / seed / form are never read. NEG: ctl dirs 4 and 6 swapped. sel_judge pairs fill s2 sel with s3 ctl (0.881 / 0.959) and flags nothing; my judge flags "task.txt says task 6". **D3:** built() ignores built_from's "compiled kernel.v md5" and any re-emission after the guard (C5-7). | D1 fails closed. But as committed, "if selab_ab8 passes, BDC_SEL_INIT becomes the default" cannot come out of the judge: it will be read by hand, or after an edit made once the results are in. Fix before x8 lands: drop the start-test lines (SEL_TASKS) and commit that. On the real data D2 does not bite: 32 / 32 task.txt match their tasks.txt line. |
| C5-3 | "16 / 16 x2 / p8 pairs keep PASS / EQUIVALENT / clean" | **CONFIRMED** (pre-v34 rule, see C5-8) | Own judge out/scripts/myjudge.py: pairs on task.txt content; recomputes kwin from kwinlog_*.txt; checks draws.txt, ctl_fail / ctl_flip, lanes, emission and init links. Output out/myjudge_selab_ab.tsv. 16 / 16 pairs: both arms PASS, EQUIVALENT, rule=clean; 4 / 4 draws PASS n/n and EQUIVALENT; ctl_fail=ok ctl_flip=ok. BENCHRES vectors and outputs (op0 / op1 / sig / odata) are identical across the 4 draws and both arms in every pair. 32 distinct sdf; same nextpnr e5015ac1c00ecc25 and fixture md5 per pair. ctl lanes are at 2f6cb8163 (SEL_INIT-line 0). sel lanes are at their local commit (SEL_INIT-line 1), patch md5 a723aec2 = the committed patch. No row skipped, no unpaired task. | "clean" is the run's own token. No rule code is recorded in result.txt. |
| C5-4 | "kwin sel / ctl: fill 0.919, collatz64 p8 0.973, binary_search 0.945, loop_path 0.899 (4 seeds each)" | **CONFIRMED** (figures); see C5-5 / C5-6 for what is inside them | Recomputed geomeans: 0.9186 / 0.9726 / 0.9449 / 0.8992, ranges 0.913-0.926 / 0.912-1.006 / 0.935-0.963 / 0.824-0.935. These equal part1. Recomputed kwin = result.txt kwin per task to within 0.5 ps: the median of 4 draws, truncated by %d. | Per call (out/pervec_all.txt): fill's zero-trip call (op0=0) is SLOWER under sel on every seed (1.084 / 1.005 / 1.108 / 1.114, geomean 1.077), hidden by the call-set sum. loop_path's figure is ONE call per route (nvec=1). collatz64's short call op0=1 ranges 0.877-1.045. |
| C5-5 | PREDICTION ranges and mechanism | **OVERSTATED** as reported ("above: less gain" / "below: more gain") | collatz64 0.973 >= 0.97 meets PREDICTION's own falsifier ("twoloops, fill or collatz64 geomean >= 0.97 ... no gain where the control ring was measured critical"). loop_path 0.899 is below 0.93-1.02, and the PREDICTION says a gain above 3 % there "would mean the control ring was second-critical". | Neither is in the decision rule (no gain is required). But the journal does not say a falsifier was hit. Only fill and binary_search fell in their ranges. |
| C5-6 | loop_path 0.899 at ship | **CONFIRMED as a figure, but half of it is the flow's search** | All 4 loop_path sel tasks (25 / 27 / 29 / 31) shipped it=1, built under the search's BDC_LINK_DEPTHS=ulink_n6__3=2 (auto/*.txt). Of the ctl tasks only 32 (s4) shipped it=1. P sel / ctl at it=0 (auto/it_0.txt): 25041/26645, 25133/27507, 24983/25756, 26797/27252 = 0.940 / 0.914 / 0.970 / 0.983, geomean about 0.951. At ship about 0.899. | PREDICTION's figure is "kwin at ship", so this is allowed. |
| C5-7 | "the census guard refuses a changed emission" / rule (3) "the request built what it says" | **CONFIRMED** for the hashed text; **OVERSTATED** for the shipped routes | out/census_check.txt. Recompute at 2f6cb8163e: 7 forms x (ctl, patched with knob off, sel) = 21 / 21 md5s equal to tasks.txt and census_raw.tsv; knob off = head on all 7. All 32 farm tasks: "emits X (census X)" and compiled md5 = emission check. The guard (sel_ab.sh:80-81) is one md5 of the whole kernel.v. NEGs, all REFUSED on fill, collatz64 p8, binary_search and twoloops x8: init link N=3; SDELAY default +1; BDC_SEL_INIT_WRONG; the unmutated compiler is accepted. BUT: (a) md5_on is "whatever the patched compiler emits". Nothing checks that ctl -> sel is only the intended change, and it is not only that: 28 header-mux select links in the 7 forms drop from a 2-stage bd_pipe to a 1-stage bd_link (DELAY 8 -> 4), a consequence of the ring floor that the README and selinit.py do not mention. (b) The routed netlists are re-emitted by auto_size.sh. loop_path's 4 sel routes and ctl task 32 shipped a different emission (8d344527 vs the guarded 74c129cd), which the guard refuses when run on it. The judge passed them as "built ok" because it counts only init links. | (a) is consequential, not stray: every one of the 28 links sits between the init link's fork and one mux. The ring floor still holds (4 >= 3). |
| C5-8 | Journal 17:58Z: '"clean" is under rule code 6ad3ba5224b9' | **OVERSTATED** (true for the ctl arm only) | research/tools/static/rule_code.sh. At 2f6cb8163e: rule_code=6ad3ba5224b9, code_dirty=0 (ctl). At 2f6cb8163e + selinit_v33.patch, i.e. the sel arm's tree: **c045ec76f867**. The patch edits bdc/emit.py, cells/verify/tighten.py and research/tools/corner_audit.py and adds cells/verify/test_rst_latch.py, all under RULE_PATHS. HEAD 9fe13b205c = 8775aff33888 (v34); HEAD + patch = c14eb543ac8a. | The sel arm is judged by a rule it amends: tighten.py's 3 latch regexes accept lat.gbit[i].u, latch_data_pins drops the reset pin, and corner_audit's 2 odd-link regexes. That is necessary: unpatched, a gbit LUT reads as a controller. The amended rule is unit-tested only (13 passed at 2f6cb8163e+patch and at HEAD+patch). No test feeds it a broken init link on a routed netlist. |
| C5-9 | "Would v34 (8775aff33888) call them clean? Does the adoption rule need v34?" | **UNVERIFIED** for the 32 farm routes (no route files in results/). On ONE own v34 pair: the sel route is CLEAN at v34 | The patch applies at HEAD (`git apply --check`). Its tests pass there. v34's diff of RULE_PATHS since 2f6cb8163e adds no latch-name regex except `ustate\|ugrant`. v34's new users of latches (ixrow v2's lat_ctl, corner_audit.py:891-894) go through T.latch_enables, which the patch makes gbit-aware. So the name coverage carries over. Journal 17:08Z: every sampled pre-v34 shipped route is NOT-CLEAN under the corner rule. Under v34 both arms of these pairs would therefore very probably be NOT-CLEAN, and test (1) becomes vacuous: there is no ctl "clean" left to lose. | The decision rule as written does not need v34. But the default would land in v34's refresh, and before my pair no sel netlist had been sized or judged by v34's corner sign-off (SLOW / FAST, ixrow v2, sosize). Own local v34 pair: binary_search x2 s1, selab's own sel_ab.sh at 9fe13b205c, rule code ctl 8775aff33888 / sel c14eb543ac8a. Both arms: PASS, draws 2/2 (v34's two vertices), EQUIVALENT, rule=clean, so_slow=CLEAN, so_fast=CLEAN, ctl_fail / ctl_flip ok. The corner sizer converged with "refused 0" in every round (sel 251 elements, ctl 237). kwin sel / ctl = 0.948 (farm v33 s1: 0.963). This is one kernel and one seed, the kernel with 2 init links. It is not the 6-kernel rule. |
| C5-10 | selinit's change itself is safe: "loop-header select taken from the test's fork" | **CONFIRMED at RTL level** on own shapes; refusal is load-bearing (NEG); **UNVERIFIED** on silicon and in own routed GLS | What it changes is described in plain words below. Own kernels went through the v33 frontend; it reproduces countloop's and prime's committed fixtures byte for byte. RTL bench (rtl_bench.sh, zero wire delay; out/rtl_*.txt), each with ctl / sel / wrong: nested loop whose inner loop is entered with 0 trips; while loop whose test decrements n (a side effect) with n used after exit; do-while with a combined test inside an if; inner loop with a break merged by 4h (side 1, swapped, reset 1); two sequential loops whose second trip count may be 0. Result: sel PASS 11/11 on all, = ctl; wrong FAIL 3-4 / 11 on all. Nested shape at 250 ps per arc: sel PASS, wrong FAIL. Breaks 4h did not merge (for+break, early return x2, while(1)+break) are REFUSED, so the emission equals ctl. **NEG:** an env-gated mutation of selinit.py that skips the exit-edge refusal (out/shapes/selinit_force_mutation.diff) converts the early-return loop aud_ret, and RTL then FAILS 5/13 (hangs), against PASS 13/13 unmutated. prime (validation; its early `return 0` is merged by 4h, the header converts with side 1, swapped, reset 1): on 12 small vectors (even, 1, 0, small primes, composites that leave early: out/shapes/prime_small_vec.hex), sel PASS 12/12 = ctl, and wrong FAIL 4/12. The suite's own prime vectors (n up to about 1e6) did not finish in 10 min under the load. | Plan soundness, by reading selinit.py: cfg() misses an exit edge only if that control token is sunk, or read by a node with no handshake.bb. In crcu8 the sunk exit is the only edge into the single-predecessor end block (end takes start's control). A loop with a second exit would make that block multi-predecessor (a control_merge), so the edge would show. Such single-exit loops are refused as "0 exit edges". This is an argument from Dynamatic's lowering, not a check the plan makes: none of my 4 break shapes or the fixtures I read hides an exit. Timing (rule E / H) is argued below. No own routed GLS of a shape: load average 60-67 on 16 cores. The farm's 16 routed pairs (4 m50 draws each) and the start-test's corner GLS + reset-bit NEG are the routed evidence. A link that comes out of reset holding a token has had no board run (selfork README: "No board run"). |
| C5-11 | "If selab_ab8 (x8) passes, BDC_SEL_INIT becomes the default": does x8 add anything the rule needs? | **CONFIRMED that the rule needs it; the judge cannot deliver it (C5-2 D1)** | Rule (2) needs 4 kwin pairs for each of the 6 kernels. Without twoloops x8 and countloop x8 both are UNDECIDED, which "is not counted as a pass". Substance: x8 is where (2) can bite. The start-test twoloops x4 s1 was 1.027. The RTL predicts only -1.5 % (twoloops x8) and -1.0 % (countloop x8). 15 of the 28 select links that lose a stage are in these two x8 forms (8 + 7). | x8 adds nothing to (1) / (3) beyond more pairs. Risk: time=720 is the cap and twoloops x8 has run up to 6:45 (helper), so a TIMEOUT makes it UNDECIDED and forces a rerun. The A/B samples 6 of the ~45 kernels whose shipped routes change (census: 144 / 152 headline and 48 / 60 validation routes). The rest are first seen in the refresh. |

## What BDC_SEL_INIT changes in the emitted netlist (plain words)
Conversion criteria: a loop header (a two-operand control_merge on a cycle) is converted when all of these hold:
- the loop leaves only through its back-edge test (every exit edge is a steer on the same condition, on the exit side);
- its index feeds only mux selects;
- every such mux's back-edge input is steered by that same condition.

For each converted header bdc:
1. Gives the test's fork one more output. That output feeds a new 1-bit, 2-stage link, `bdc_pipe_init`. Its last stage's
   C-element comes out of reset HOLDING a token (LUT INIT FFB2), and its latch bits are `bd_latch_rst` at the entry's index.
2. Feeds the header muxes' select fork from that link instead of from the control_merge's index. The index goes to a new
   sink. The control_merge stays and still carries the control token.
3. When the loop goes round on FALSE, swaps the muxes' two data inputs and resets the link to 1 (collatz64,
   aud_innerbrk).
4. Re-runs the ring floor. As a side effect, some per-mux select links behind the new link lose a stage (28 in the 7
   A/B forms).
5. Adds the rule hunks: tighten.py and corner_audit.py learn the gbit latch name, and that its reset pin is not data.

The select of iteration k+1 is then test k's value. The link holds exactly one token between two header executions, so
after an exit it again holds the entry index, the same state as after reset.

Rule E / H, argued by reading. A mux select site after the change is either a per-mux select link (bd_link) or the init
link's holding stage (one mux). In both cases s is a latch output and the mux request is the rdly output of the same C
node: an ordinary rule-E site, measured from that C node.
- First token after reset: s = the reset value and the request is already high. Both are static from reset, so there is
  no race to check.
- After an exit: the token is the exit value travelling through the stages like any bd_pipe token.
- Stage 0 cannot open while the holding stage is full (C0 = C(req, ~ack1)), so the holding stage's transparent latch
  shows a constant until the select is taken.
- The ack-fall hold between the stages is the standard bd_pipe DACK row (rule H), with the reset pin excluded from data
  pins.
- Residual, not checked by any rule or by me: the behaviour at configuration / reset release of a link that holds a token
  at reset, on silicon.

## Local v34 pair (binary_search x2 s1, tasks 17 / 18, selab's own sel_ab.sh at 9fe13b205c, private clone)
- Run: out/scripts/v34_task.sh, started 19:07Z. The process trees were pinned to 3 CPUs (61-63) from 19:40Z. Wall time:
  ctl 1:14, sel 1:50.
- Guards: both arms passed sel_ab.sh's own guards at v34.
  - v33_check ok; nextpnr e5015ac1c00ecc25.
  - Emission = census (sel a4682c5c, ctl b59c170f): v34 did not move the emission.
  - sel lane e118c1a450c (HEAD + patch a723aec2), SEL_INIT-line 1, init links 2 on all 5 routed netlists. ctl 0 on all 3.
- v34 sign-off sizer (signoff_size.py at SLOW / FAST), "refused 0" in every round:
  - sel: rounds short 2 / 10 / 2, then clean (final).
  - ctl: clean / short 2 / short 3, then clean (final).
- Result lines (out/v34/t17_result.txt, t18_result.txt; out/v34_pair_myjudge.tsv):

| arm | status | draws | bits | rule | so_slow | so_fast | ctl | P | trims | kwin ps |
|---|---|---|---|---|---|---|---|---|---|---|
| sel (17) | PASS | 2/2 | EQUIVALENT | clean | CLEAN(a7/-1259,b0,c0,g0,dip0) | CLEAN(a7/-709,...) | ok / ok | 21387 | 3 | 21750926 |
| ctl (18) | PASS | 2/2 | EQUIVALENT | clean | CLEAN(a8/-552,b0,c0,g0,dip0) | CLEAN(a7/-476,...) | ok / ok | 23411 | 1 | 22954174 |

- kwin sel / ctl = 0.948. Per vector 0.932-0.972. Vectors and outputs are equal between the arms.
- Caveat: v34's suite_one judges 2 corner vertices instead of 4 m50 draws, and its kwin is about 1.8x v33's on the same
  kernel, so do not mix v33 and v34 kwin rows (as research already says for kwin_ship_x8r).
- What this shows: under v34's corner rule, a sel netlist with 2 init links can be sized to clean and judged clean. The
  ctl stays clean too, so rule (1) is not vacuous for this pair.
- What it does not show: the other 5 kernels; x8; seeds 2-4.

## Files here
- scripts/myjudge.py (own judge) -> myjudge_selab_ab.tsv; scripts/pervec.py -> pervec_all.txt
- census_check.txt, scripts/guard.sh, scripts/vdiff.py (census guard, done by a fork of this helper; re-read by me: the
  loop_path it=1 and P figures were re-checked from auto/*.txt)
- judgeneg/: judge_all48_pass.txt (NOT YET), judge_all48_pass_nox4.txt (DEFAULT), judge_swapped_ctl_4_6.txt (silent),
  myjudge_swapped_ctl_4_6.txt (flagged)
- scripts/rtl_arm.sh, shapes/ (C sources, vectors, fixture md5s, the force mutation), rtl_shapes.txt, rtl_force.txt,
  rtl_route250.txt, rtl_prime.txt
- scripts/v34_task.sh, v34/ (result / task / built_from / draws / sizer summary of both arms), v34_pair_myjudge.tsv

## Bottom line
1. The numbers hold. I recomputed them from the raw farm files: 16 / 16 pairs PASS / EQUIVALENT / clean on both arms, kwin
   geomeans 0.919 / 0.973 / 0.945 / 0.899, pairing right, nothing skipped, and PREDICTION.txt was fixed before any result.
   But half of loop_path's gain is a search-chosen extra stage, the sel arm is 7.7 % slower on fill's zero-trip call, and
   collatz64 hits PREDICTION's own falsifier (0.973 >= 0.97).
2. sel_judge.py encodes PREDICTION's rule but can never print DEFAULT: the start-test lines 49-50 are always UNDECIDED.
   It also trusts dir numbering and never checks the shipped emission. Fix and commit this before selab_ab8 is read, or
   the adoption is read by hand.
3. "clean" is pre-v34 and comes from two rule codes: ctl 6ad3ba5224b9, sel c045ec76f867 (a rule the patch amends). The
   farm routes cannot be re-judged at v34. My own v34 pair (binary_search s1) is CLEAN at SLOW / FAST on both arms, ratio
   0.948. That is one pair, not the rule.
4. The census guard refuses any change to the text it hashes (3 NEGs x 4 kernels). It does not bound the change (28 select
   links lose a stage, undocumented) or the shipped re-emission (loop_path it=1, passed on its init-link count).
5. The change is sound by reading and in RTL on 5 own converted shapes plus countloop and prime: sel = ctl and wrong FAILs
   on all. 4 unmerged-break shapes are refused, and forcing one through makes RTL FAIL. x8 is still pending and is where rule (2) can bite (twoloops x4 s1 was 1.027). There is no
   board run of a link that holds a token at reset.

