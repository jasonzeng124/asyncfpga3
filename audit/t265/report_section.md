## ON CALL 2026-12-14: flow v29's adoption commit c42537904d, the four knobs removed (T265; answers research/ONCALL/audit.md at ad4d8061c1; research HEAD 678060fc91)

**Bottom line:**
- **Behaviour preserved: CONFIRMED.** I found no input on which c42537904d with no knob builds anything other than
  29295c8753 with BDC_TRIP_FUSE=1 BDC_TRIP_SPLIT=3 (BD_SKEW_GATE_LAPS_OFF=1, X4_ALWAYS=1). That covers every fixture in
  the tree under 13 knob sets, all 35 of item 75's specs, @@FZN@@ fuzz / hand fixtures (@@FZFB@@ of them through the
  fallback), 5 board routes rebuilt from clean and rule E on them.
- **Nothing here holds back flow v29.** Item 75's routes are what the knob-free code builds: 35 / 35 netlists, and
  7 / 35 routes rebuilt (5 here, 2 by research).
- **Two gaps in the tests, both older than this commit and not losses from it.** No test can fail on:
  - **`_base_fusion`'s settings.** 4 mutants of its caps / sibling / cast defaults pass every test, and change none of
    the 47 suite forms. Yet they change the netlist of @@FBMUT@@ fuzz functions that fall back.
  - **The lap cut.** With `GATE_LAPS_OFF = False`, cells/verify's 109 tests and bdc's tests all pass.
- **One hazard: the removed names are ignored, not refused.** BDC_TRIP_FUSE=0, BDC_TRIP_SPLIT=1 / 2 and
  BD_SKEW_GATE_LAPS_OFF / X4_ALWAYS set to anything build v29, silently: 181 / 181 fixtures equal the plain new
  emission. A v28 control run at HEAD would be v29 without saying so. The board items are safe: each pins its tree, and
  board_rebuild.sh checks the sdf.

**Verdicts:**
1. **Q1, behaviour preserved: CONFIRMED.**
   - Code read (diff 29295c8753..c42537904d):
     - `_base_fusion` and `_BASE_KNOBS` are unchanged.
     - `_sink_classes`' mode-3 path is now unconditional, the same code: `TRIP_SPLIT_EDGE` and `TRIP_SPLIT_OFFCYCLE` are
       True under =3, and `if not (TRIP_SPLIT_OFFCYCLE and cls[c] == 2)` reads as `if cls[c] != 2`.
     - Under `_base_fusion` (TRIP_FUSE False) the split is skipped in both, as before.
     - No reader of the four names is left in bdc/, cells/ or research/tools/; only request scripts and data mention them.
   - Module values (audit/t265/globals_eq.py): emit.py's 81 module-level values are equal, old + knobs vs new, under 87
     environments (each fusion knob alone and 60 random mixes). Control, old without the knobs: 87 / 87 differ.
   - **Emission** (audit/t265/emit1.sh: the flow's form, auto.py then emit.py --no-top --host-mem, `env -i`; jobs.py /
     cmp.py; res/cmp_fx.txt):
     - **Every cloud/fixtures fixture (181), under the flow env and 12 knob sets:** dedup, cast 0, caps 4 / 8 and
       16 / 16, sibling 0, const data, ring 0 / 1, op fusion 0, negctl, fork fusion 0, BDC_AUTO=0.
       - The 138 that emit are byte-identical in all 13: the netlist less its header line, auto.mlir, and the log.
       - The 43 that refuse (38 lsq, 3 handshake.ram, 2 memory size) refuse identically; only traceback line numbers
         differ.
       - Control: v28 (old, no knob) differs from new on 114 / 138, and on 47 / 47 of the suite's forms (research's
         "44 / 47" was on a set it does not name).
     - **Item 75's 35 specs, each under its own ENV** (BDC_LINK_DEPTHS, BDC_FORK_OUT_LINK from the search): old = new =
       new with the four names stripped, 35 / 35 (res/cmp_sp.txt). The 27 arm + cut specs (built without =3) also equal
       old + BDC_TRIP_SPLIT=3.
   - **The fallback** (research: "no fixture exercises _base_fusion's fallback"): true of the suite and of cloud/fixtures
     (fb 0 everywhere).
     - It is reached on T262's fuzz / hand fixtures, rebuilt here (audit/t265/fe_all.sh, 456 fixtures).
     - On the @@FBN@@ fallback-list forms (T263's 49) with a result: old + knobs = new, and new = v28 byte for byte, so
       the fallback still builds exactly the base fusion.
     - All fuzz fixtures, flow pair: @@FZPAIR@@ (res/fz_sum.txt).
   - **Routes, end to end.** Research's board_rebuild.sh, unmodified, in clean worktrees of HEAD 678060fc91, with the four
     names stripped from each spec's ENV, nextpnr npnr_a18 8eb763d9512916cd, toolchain.sh 0. All five are their specs'
     sdf and trimmed fasm byte for byte (res/rebuild_*.txt):

     | spec | sdf | trimmed fasm |
     |---|---|---|
     | collatz s1 | 1fbb40b9 | b2c0e2e5 |
     | vector_rescale s1 | 0e592cdc | 3da86950 |
     | share_test_2 s1 (=3) | 2ba955df | 20daf219 |
     | image_resize s1 (=3) | 06665ac9 | 0ad235ea |
     | horner s1 (x4) | ad21f4db | 41b62281 |

     This includes the in-nextpnr sizer, which imports skew.py through corner_audit.py (CA_SIZERULE).
   - **Rule E** (audit/t265/skew_cmp.sh, res/skew_cmp.txt): skew.py -v on those 5 routes gives the same output for old +
     BD_SKEW_GATE_LAPS_OFF=1 and new; the renamed line ("--gate-laps-off:" -> "lap cut:") is normalised.
     - Control, old without the variable: differs by 133 / 169 / 269 lines on collatz / image_resize / horner.
     - On vector_rescale / share_test_2 only the printed line differs: the cut changes no row there.
     - A leftover `--gate-laps-off` argument is harmless: skew.py's positional list drops every word that starts with "-".
   - **suite_x4.sh.** The old script with X4_ALWAYS=1, partially evaluated, is the new script.
     - Research's test_suite_x4.sh with OLD = 29295c8753's script: 13 / 13 PASS (res/x4test_new_vs_old.txt).
     - Two own mutants fail it: the oshare gate restored (5 FAIL) and the "faster" check dropped (1 FAIL).
2. **Q2, the tests: no check that could fail was lost; two pre-existing gaps.**
   - Research's bdc tests, own clean worktrees with build/frontend = cloud/fixtures/frontend, `env -i`:
     - old: 98 pass + 3 FAIL; new: 95 pass + the same 3 FAIL (res/tests_*).
     - Without build/frontend: 96 / 93 pass, 5 skipped.
   - **The 3 failures are the same at both commits and touch nothing this commit changes:**
     - test_slack's fir / gcd counts are hs/slack.py on the MLIR; no emit.py is involved.
     - test_const_data fails at its precondition, a regex for an unfused shift that op fusion has fused since before
       v29, so its real check never runs. I ran that check without the precondition (audit/t265/constdata_intent.py)
       on 10 kernels at new: 0 violations (BDC_CONST_DATA changes only datapath `wire` lines, a data read -> a literal).
   - **Mutation (17 mutants; audit/t265/mutants.py, mut_run.sh, res/mut_sum.txt).**
     - Caught by the rewritten tests:
       - the split reduced to mode 1 (test_kinds_that_read_each_other_*);
       - mode 2 (test_offcycle_readers_are_split_off);
       - the split off (test_offcycle + test_fork_dedup's countloop);
       - the off-cycle rule tested on the producer instead of the reader;
       - trip fusion off; the cast / max-nodes / ring-max / sibling defaults reverted;
       - `_base_fusion` keeping trip fusion on;
       - suite_x4's two.
     - So the lost mode 1 / 2 cases left no hole: each kept test still separates the modes.
     - test_kinds_that_read_each_other_stay_one_region cannot tell "split" from "no split" (one region either way), but
       test_offcycle can.
   - **Not caught: `_base_fusion`'s MAX_FUSE_NODES 4 -> 64, RING_FUSE_MAX 8 -> 64, SIBLING 0 -> 1, CAST 0 -> 1.**
     - Each passes all 98 tests and changes 0 / 47 suite netlists.
     - Each changes the netlist on @@FBMUT@@ fuzz fallback functions. So it is a real setting that only the fuzz sees.
     - test_a_region_that_would_wait_on_itself_falls_back_to_base_fusion checks "no region of 3", which its two_forks
       graph meets at any cap.
   - **Not caught: the lap cut off** (`GATE_LAPS_OFF = False`): no unit test, before or after the commit. Research's
     check was the 8-route identity, which is not a test that runs again.
3. **Q3, coverage of research's identity check.**
   - The 47 suite forms cover the code this commit touched except the fallback. The fallback is covered above by the fuzz
     forms: old = new = v28.
   - No knob set I tried separates old from new. By the code read none can, short of setting the four removed names
     themselves.
4. **Q4, anything else.**
   - Item 75 names tree 3d9e578be3, the old code with the knobs in each spec's ENV. Its routes are also v29's: 35 / 35
     emission, 7 routes rebuilt.
   - Items 73 / 73b (v28) pin e8e561fb7b / 9e62c53afa, so the removal cannot reach them.
   - Not done: a suite run of the new code (research's "Does not show" too), and any GLS; there was nothing for a GLS to
     check, since every netlist and route compared was identical.

**Recommended:**
1. Make emit.py refuse BDC_TRIP_FUSE=0 and BDC_TRIP_SPLIT other than 3, and make skew.py / suite_x4.sh refuse
   BD_SKEW_GATE_LAPS_OFF=0 / X4_ALWAYS=0. Today they are silently ignored.
2. Add a test that pins `_base_fusion`: commit one fallback fixture (e.g. T262's tfh_cast or tf111) and assert that its
   netlist equals the base fusion's, or at least its region sizes at the base caps.
3. Add a unit test of the lap cut: a small committed route where the cut removes a rule E row (collatz s1 changes 133 lines).
4. Fix test_const_data's precondition, so its real check runs again.
