# m12: npnr-m11 + npnr-dack (research c2d4f478bc3's ACK CUT), 2026-12-24

The m12 branch is nextpnr-xilinx `npnr-m12`, head **71652b66**. It was built in worktree `runs/m12/npnr`, branched from
npnr-m11 (3e539126).

The patch is `repo/npnr/patches/m12/npnr-async-timing.patch`, made with `git diff e79c6b16 npnr-m12`.
- sha256 **8b97cce9211443fa7f6cff4e44003b2a685844686b9a6bc8d62afc6ebc74d75e**
- 67 files changed, 32415 insertions(+), 15 deletions(-)

| toolchain | build dir | configuration | nextpnr-xilinx sha256 |
|---|---|---|---|
| tc/m12  | build/m12  | flow | 83ce74457901ae76614b072ea97bcfb0d40f9a709bf40c749eb11dfccbdcc069 |
| tc/m12c | build/m12c | `-DRULEC_PY_COMPAT=ON` | d21822a7a986a380df7ecf153829a0fea055545160db0488eaaea0cef65b9531 |
| tc/m12t | build/m12t | compat + `-DNPNR_TEST_HOOKS=ON` | e3773eec0c071f73a7436665b9e6c656ba456e340e5afcbff881b2776b145593 |

Toolchain checks:
- `TC=<dir> cells/verify/toolchain.sh` gives rc 0 and 10 / 10 ok on all three, both from repo/ and from research's
  worktree (`runs/m12/post_build.log`).
- srcchk: upstream + the repo's patches + the m12 patch equals `git archive npnr-m12`: 1079 files, 0 diff lines.
- The first builds, of 1cf94b1c, had sha256s 21281d4b (tc/m12), 69080567 (tc/m12c) and fd916b65 (tc/m12t). They were
  replaced by the 71652b66 builds above: see "Commits".

## Commits

1. **76ee153f**: the merge of npnr-dack (16eb9da3) into npnr-m11 (3e539126). The merge base is 0951e291.
   - **No textual conflicts.** Git auto-merged family.cmake, rulec/Makefile, rulec.h, rulec_aprime.cc, rulec_ctx.h,
     rulec_round.cc, rulec_size.h and rulec_size_cli.cc.
   - Check: `diff(npnr-m11, merge)` carries the same changed lines as `diff(0951e291, npnr-dack)`. Only one context line
     differs, m11's own wording of the REV comment. `diff(npnr-dack, merge)` carries the same changed lines as
     `diff(0951e291, npnr-m11)`, compared as sorted sets of lines.
   - Kept from m11:
     - m10's corner sign-off;
     - the hold_fix model (`xray_rc::Options::v341b=false` for hold_fix only);
     - the c100d8aad5 refusal ("npnr-m10 is the build for c100d8aad5");
     - m10's residue tolerance and its ResidueLog counting;
     - `tw.swapped` and the b1_c0_i0 label.
   - The uhold$LUT5 refusal is gone from both run_so and run_band (dack's text).
2. **1cf94b1c**: the parallel-arc refusal.
   - In ack_cut's J check (rulec_ackcut.cc), the C++ counts the arcs from each distinct non-constant source into the
     joined pin. If any source has more than one, it throws `RoundUnsupported("ack-cut site %s: %d parallel arc(s) into
     the joined pin %s from %s ...")`. The round falls back to the step.
   - The ack_cut wrapper rethrows RoundUnsupported instead of turning it into a REFUSED decision. Other exceptions still
     fail closed, as in dack.
   - Test hook `RULEC_NEG_ACKCUT=P` plants one parallel arc at each site.
   - ack_cut's H test (`worst margin < 0`) and A test (`margin < max(0, bound)`) now go through `opt.below()`. So the
     flow build reads them with m10's residue tolerance (1e-6 ps), and compat reads them exactly, as before. R and A's
     bound are integers and exact.
   - Comments in rulec_round.cc, rulec.h and line_size.cc are updated.
3. **71652b66**: the flow and compat builds no longer read the debug variable or name the test hook.
   - The first literals check (`runs/m12/first/literals.txt`) found RULEC_DEBUG_FOREIGN read in tc/m12 and tc/m12c.
     dack reads it in every build. It also found "RULEC_NEG_ACKCUT=P" in 1cf94b1c's message suffix.
   - m11's flow and compat builds read no environment name beyond m10's dead strings. So `ca_debug_on()` / `ca_debug()`
     now read RULEC_DEBUG_FOREIGN only under `NPNR_TEST_HOOKS`, and the "(one planted: RULEC_NEG_ACKCUT=P)" suffix is
     compiled only there.
   - Decisions are unchanged: the variable writes diagnosis lines only.
   - line_size.cc's list of hooks names RULEC_NEG_ACKCUT and RULEC_DEBUG_FOREIGN.

**Which binaries ran what.** c2d4.sh (check 1 rows) and dack12.sh (divmodu / divui rows) ran on 1cf94b1c's drivers and
tc/m12c. These driver checks ran again on 71652b66's drivers and were byte-equal to the 1cf94b1c runs:
- research's ackcut tests;
- the synthetic parallel-arc control;
- the real-route parallel-arc control.

Everything else (post_build, the lanes, after.sh, the tests) ran on the 71652b66 binaries. The drivers are test builds,
so 71652b66 does not change them in behaviour.

## Builds

- The drivers (Makefile, -j2) built with 0 warnings.
- build/m12, m12c and m12t each have 221 warning lines: 220 in hashlib.h and 1 in pybindings.cc, upstream's (build/m11c
  has 236 of the same). **None is in xilinx/.**

**Literals** (`literals_m12.sh`, `runs/m12/literals.txt`):
- All 14 columns are present in tc/m12, tc/m12c and tc/m12t. These are m11's 13, plus m12's own
  `parallel arc(s) into the joined pin %s from %s`.
- The farm fingerprints (np_build_m11.sh's eleven plus m12's own) give: tc/m12* 12 / 12, tc/m11* 11 / 12,
  tc/dack* 5 / 12, tc/a21 and the installed binary 0 / 12. m12's own literal is absent in all of tc/m11*, tc/dack*,
  tc/a21 and the installed binary.
- Hook names in the flow and compat binaries: only m10's dead strings (RULEC_TRACE, nojson, so_dip_plant, so_c_plant),
  as in tc/m11.
- RULEC_NEG_ACKCUT and RULEC_DEBUG_FOREIGN appear only in tc/m12t.

## Check 1: m11's checks at research c2d4f478bc3

- **xray SDF:** 10 / 10 SDF and arcs.tsv files are byte-equal to xray_delay.py, and the 10 stats are the same.
  The file equals m11's chk1.txt with times masked.
- **Rows** (rulec_size --signoff compat vs the Python), 12 / 12 rounds:
  - The rounds are tm_r1-4, pr_r1-6, cl_r1 and cl_r4. Each gives "0 DIFFER / 2 RESULT SAME", and each cmp file equals
    m11's.
  - In-process compat round: the statuses (short 5 / 18 / 15 / 15 / 60 / 8 / 7 / 6 / 23 / 5 / 38 / 31) are the same.
  - The round files equal m11's, except tm_r1-4 (4 lines each). Those differ only in the whitespace padding of the
    stage times: they are equal with times masked and spaces squeezed.
  - Trees against v341b's: cx has 51 differing files (27 label, 24 timing, **0 REAL**). rnd has 100 differing files
    (21 label, 79 timing, **0 REAL**).
- **Flow round** (tc/m12 semantics) on all 12 rounds: status, slow and fast verdict and negative_sized all equal compat.
  The rule's own residue decisions are pr_r1 1, tm_r1 1 and all others 0, as in m11 (`after.log`, `c2d4.log`).
- **tm s2 lane, tc/m12c:** 4 rounds in-process, 0 fell back.
  - Final sdf dbe85ae6 and fasm 5c5ebe43, the same as m11's tm_m11c and v341b's tm_cxx2.
  - All 12 `ca/rule*/sizes.vh` files equal tm_py's and tm_cxx2's.
  - routed.untrimmed with tm_cxx2's creator line is abca1247, the same as tm_cxx2's.
  - outputs.md5: 32 same and 7 differ (the routed JSONs and the .bit, which carry the creator line). That is the same 7
    m11's after.log has against tm_cxx2.
- **horner x8 s2, tc/m12:** 5 / 5 in-process, 0 fell back.
  - Final sdf 2b433cc1 and fasm d8fe3629, the same as m11's hn_m11. Shorts are 60 / 17 / 22 / 2 / clean.
  - Round times: 66.5, 53.8, 53.6, 52.9 and 51.9 s.
  - Rule stage: 61.1 / 49.0 / 47.4 / 46.7 / 46.0 s, against m11's 55.8 / 45.3 / 45.0 / 44.9 / 44.8 s from an earlier
    run under another load.
- **A/B timing,** standalone cl_r1, m11 and m12 alternated:
  - slow: m11 13.47 / 14.06 s, m12 14.33 / 13.96 s;
  - fast: m11 13.72 / 14.05 s, m12 13.99 / 13.71 s.

  No measurable slowdown. The outputs differ only by m12's ackcut.txt and the run folder's name in report.txt.
- **Hold fix on, mul_example task 152, tc/m12:** PASS. Before the fix, 13 checks are below 0 (worst -186.0 ps at
  mem_a_1/DIADI8); after it, hold_exact 0.0 ps with 0 failing. fasm 4c9d7a44fa27, the same as m11.
- **No environment** (same task, hold fix off): fasm e71f3953af2f and npsdf cae4c5558502, the same as tc/a21. The hold
  check fails at -186.0 ps, as expected without the fix.
- **Test-build faults** (tc/m12t, `XRAY_RC_NEGCTL=unresolved` + `NEXTPNR_SIZER_INPROC_FAIL=3:nojson`, tm s2):
  - Round 1 falls back (no in-process xray SDF) and round 3 falls back (routed JSON absent); 2 rounds run in-process.
  - Route: VERDICT SAME as tm_m12c's, final dbe85ae6 / 5c5ebe43.

## Check 2: dack's checks

- **divui s1:** 3 rounds in-process (no refusal), 0 fell back, with both tc/m12c (dvc) and tc/m12 (dv). Both match the
  fixture: final sdf 950e98e5, fasm 8c25f20d, the same shorts (2 / 2 / clean), VERDICT SAME. The in-process rounds take
  8-11 s against the fixture's 109-217 s.
- **divmodu, standalone** (runs/dack/du_py, KEEP), r1-r3:
  - xray_rc's arcs.tsv equals the step's.
  - rulec_size --signoff compat at both corners: 13 SAME / 0 DIFFER lines. verdict, sizes.vh, negative_sized,
    signoff.txt and ACKCUT lines are SAME. The ACKCUT line counts are 14 / 3 / 3 at both corners; every run and row
    matches (r1: 30 + 29 runs, 0 differing).
  - In-process round: 24 SAME / 0 DIFFER, status short 6 / 1 / 1.
  - Each file equals dack's cx_final / rnd_final.
  - divui r1-3 likewise: 0 ACKCUT lines, short 2 / 2 / 1, all equal to dack's.
- **divmodu in-process lane, tc/m12c:** 3 / 3 in-process, 0 fell back, 40 distinct ACKCUT lines (8 CUT). Final sdf
  de17aa27 and fasm 26f23c3b, the same as du_py (the step) and du_c (tc/dackc). VERDICT SAME.
- **prime s1** (x2 spec, research worktree at c2d4f478bc3 + prime's fixture frontend):
  - The tc/m12t lane with `NEXTPNR_SIZER_XRAY_KEEP=1` (compat semantics) ran 4 rounds in-process with 0 fallbacks:
    shorts 24 / 2 / 10 / 6, final sdf 15760e55 and fasm e650e8aa, the same as pr_py and pr_c. Each round took 14-19 s;
    pr_py took 333-636 s.
  - Per round r1-4: routed.json (with pr_py's creator line), arcs.tsv and the xray SDF are md5-equal to pr_py's
    outputs.md5 and the fixture's xray_delay.py SDF.
  - rulec_size --signoff compat against the step at both corners, 4 / 4 rounds: verdict.tsv (the same as pr_py's own),
    sizes.vh (124 defines), negative_sized, signoff.txt and ACKCUT lines (14 / 3 / 3 / 3) are SAME.
  - Merged sizes.vh is SAME on r1, r2 and r4. **r3's merged file differs in one define:** ULINK_N50_FOLINK is
    `2 pad:` in the step and `1 slow` in the standalone run. This is the step's race pad, which only the lane's race
    check adds. dack recorded the same difference: scratch/dack/README.md, "pr_r3 merged c".
  - Walk cut off (`RULEC_NEG_ACKCUT=C`) on r1: sizes.vh DIFFERS. uori0 is 632, against 151 in the reference and in the
    C++. So the walk cut acts.
- **Research's ackcut tests** on m12's ackcut_cli: 17 / 18 agree (the one difference is NEG-EXC, by the exception's class
  name only), and ix D12 4 / 4. Both files are byte-identical to dack's t2.txt and t2ix.txt, on 1cf94b1c's drivers and
  on 71652b66's.

## Check 3: the parallel-arc negative control

**Synthetic case** (`parallel_synth.py`, `runs/m12/pa_synth.txt`):
- Research's Python with routed_graph's set-valued `back` (ackcut_decisions) gives CUT.
- With install_ackcut's list-valued `bk` it gives REFUSED: "J at top.udiv: the joined pin top.udiv.uhold$LUT5/A2 has
  drivers [x, x], not one". So the divergence inside the Python is real.
- C++ on the plain route: CUT, rc 0.
- C++ with the duplicated INTERCONNECT line: rc 1 with the m12 refusal. The C++ graph keeps the parallel arc.
- C++ with hook P: rc 1, the same refusal with "(one planted)".

**Real route, divmodu r2** (`pa_route.sh`):
- The xray SDF's line into `udivui0.uhold$LUT5/A4` was duplicated, which gives rc 1: "ack-cut site bridge_i.udut.udivui0:
  2 parallel arc(s) into the joined pin ... npnr-m12 does not match it"; verdict.tsv not written.
- Hook P on the unedited route gives the same refusal.
- The plain route gives rc 0, and verdict.tsv equals the step's.

**Lane** (divmodu s1, tc/m12t, `RULEC_NEG_ACKCUT=P`): every round logs "IN-PROCESS ROUND FAILED (not supported: ack-cut
site bridge_i.udut.udivui0: 2 parallel arc(s) ...)" and falls back, so 0 ok and 3 fell back. The step's route is
de17aa27 / 26f23c3b, the same as du_py; VERDICT SAME.

## Check 4: m11's test suite, fixed (`tests_m12.sh`)

**jstate's lost inputs.** jstate rv_t0-2's routed.json now points to `runs/m5c2/ref1a/cl_r4/round/routed.json`
(a7067caa). That file is cl_sdf r4, a rebuild of cl_fk. Its 53400 / 53400 INTERCONNECT pin pairs equal rv_t0's corner
SDF, with backslashes ignored.

Results:
- jstate: 21 PASS and 0 FAIL, with 0 "no routed netlist" lines (m11 had 3), identical to fix2's "after".
- stepcmd: 35 PASS, identical to fix2's "after".
- ut/jstate, ut/stepcmd and both negctl files (rc 1, as designed) are identical to m10's. m11's outputs were deleted,
  so the comparison is against m10's.

**review's ackcut case.** Under m12 it gives rc 0, status clean 0. review_m12.sh expects this, and it is the right
result: m11's rc 3 was its uhold$LUT5 refusal ("ACK CUT ... not ported"). dack ports the ACK CUT, so the site is now
decided by the rule instead of refused. Against m10's review.txt the only difference is the line review_m12 adds
("ackcut decision lines: 0").

The other review cases are unchanged: ok 0, wrongpip 3, selfcheck 3, linkdc 3, noswitch 0.

The suite ran twice, both times on the 71652b66 binaries, with identical output.

## Predictions (PREDICT.txt, written before any result): 27 hit, 1 missed (of 28)

- **P0:**
  - P0a, P0b, P0c, P0d and P0f hit.
  - **P0e missed** (85 %): 1cf94b1c's flow and compat binaries read RULEC_DEBUG_FOREIGN (from dack) and named
    RULEC_NEG_ACKCUT in a message. 71652b66 fixed both.
- **P1:**
  - P1a-P1f, P1h, P1i and P1j hit.
  - P1g hit: horner's rounds take 52-66 s.
- **P2:**
  - P2a hit, and P2b hit (the flow build also equals the fixture).
  - P2c hit.
  - P2d hit: byte-equal on 4 / 4 per corner, and uori0 632 vs 151. One deviation from the prediction's wording: r3's
    merged file has the race-pad difference dack already recorded. The inputs came from a tc/m12t lane, not tc/m12c:
    the same compat code plus the XRAY_KEEP hook.
  - P2e and P2f hit.
- **P3:** P3a, P3b and P3c hit.
- **P4:** P4a, P4b and P4c hit. P4c was checked against m10's outputs, because m11's are gone.

## Open

- **prime r3's merged sizes.vh in the standalone check** differs by the race pad (ULINK_N50_FOLINK 2 vs 1). This is
  inherited from dack and standalone-only: the lane's round 3 equals pr_py's.
- **The ds staging's front_same.sh** reports est.txt and export.log of front_v22/mul_example as not matching the
  manifest. These are frontend logs. Both d lanes are status=OK, and their fasms equal m11's (hold fix on) and tc/a21's
  (off). Not investigated.
- **review's ackcut case** prints no ACKCUT line in what review_m12 greps. Whether the site was decided CUT or had no
  candidate was not checked.
- **No check plants a residue at ack_cut's H or A bound.** So 1cf94b1c's tolerance change has no positive control; every
  round equals the step and m11.
- **The farm request is not written.** np_build_m12.sh is not filed; its 12 fingerprints are listed in literals_m12.sh.
- **runs/m12/npnr** (the npnr-m12 worktree, 730 MB) is kept. runs/m12 is 850 MB and runs/ is 19 GB.
  - Lanes pruned with prune_lane.sh: tm, hn, dvc, dv, du, pr, e4, pa. Their outputs.md5 files are kept.
  - d's results are in runs/m12/d_keep.
  - runs/m12/res and runs/holddyn/rtree were removed with `git worktree remove --force`, and runs/holddyn (made by this
    run's staging) was deleted.

## Files (scratch/m12)

- **The runners:** build_m12.sh, builds.sh, run_m12.sh (stopped at 1cf94b1c before its lanes), run2_m12.sh (the final
  runner), finish_m12.sh.
- **Check scripts:** c2d4.sh, chk1.sh, cmp341.sh, round341.sh, cmp_tree.py, classify_trees.py, dack12.sh, xray12.sh,
  cmpdack12.sh, rounddack12.sh, prime12.sh, pa_route.sh, parallel_synth.py, lanes_m12.sh, lane_m12.sh, cmp_lanetree.py,
  ab_time.sh, after.sh, post_build.sh, literals_m12.sh, srcchk_m12.sh, tests_m12.sh, review_m12.sh.
- **Predictions:** PREDICT.txt.
- **Logs** (runs/m12, not backed up): c2d4.log, dack12.log, post_build.log, literals.txt, srcchk.txt, lanes.log,
  after.log, prime12.txt, pa_route*.txt, pa_synth*.txt, tests.out, run.log, builds.log, and first/ (1cf94b1c's).
