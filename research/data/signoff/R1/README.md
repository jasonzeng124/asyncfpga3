# Batch R1: one rule-code move for the held rule changes (research, 2026-12-23; NOT LANDED)

PROGRAM 5 item 4: land the held items as ONE rule-code change, then one re-judge wave. Stack order, each applied with
`git apply` on claude/research 94f45315d6 (rule code 6ad3ba5224b9):
1. `divack_recut_noknob.patch` (md5 37584dd149d00f2eb971bcfcbf5cc1b6): research/data/divack3/divack_recut.patch (07358728, judged ADOPT in
   e6d7cce663) with its rule knob removed. `ACKCUT = os.environ.get("CA_ACKCUT", "1") != "0"` becomes `ACKCUT = True`, and
   two comments and one reason string no longer name the knob. Behaviour = the measured default (CA_ACKCUT unset). The
   new prints under CA_DEBUG_FOREIGN stay: that env pre-exists in corner_audit.py as a diagnosis-only file (already in
   CA_FAST's key tuple). Files: bdc/compute.py (the divider's uhold as one LUT6_2), research/tools/corner_audit.py.
2. research/data/signoff/racemc_sd0/racemc_sd0.patch (md5 b1fa0f6f26d53c65a2c908bcf2d1e943): race_mc.py, sd = 0 no longer passes.
3. research/data/signoff/a115_raw/a115_raw.patch (md5 1955e5b68d0e08e07ebc8ccdd87af52a): tighten.py's hold_delta on the raw arcs.
4. DONE (helper ixrow, recorded 12-23 after 15:40Z): `ixrow_v2/ixrow_v2.patch` (md5 c9c2969f0ffc95e348ce13ae939a94eb;
   corner_audit.py + research/data/signoff/tests/ix_onedge_test.py). Both of A116's changes: `.udone` no longer skipped;
   each leg's chain must wait at every step, else that leg falls back to the old walk (fail closed, said in the row).
   Unit test PASS with v2, FAIL without (v1 fails the udone / s / c_next cases); 8 mutants all fail; R1's constructed
   tests same 30 exit codes; real-route NEG (sqrtsub ack leg as a forward rise) still rejected. Exactness on 7 shipped
   routes x 2 bands: verdict files byte-identical stack vs HEAD and stack+v2 vs HEAD+v2; v2 moves no non-Ix row. Corpus
   (HEAD -> v2, npnr_a18 8eb763d9512916cd / a21): digitdiv s1, if_loop_3 s1, sqrtsub s2 p8, ipow s4 p8, v33b prime s1,
   fofall_a1 samples -> CLEAN; prime s1-4 stay NOT-CLEAN on n_index_31 / n_index_29 (control_merge arbiter R0: the check
   fails closed; formal Q-IX2). fold64 s3 x4 (-7 ps) not run. REPORT_v2.md.

**LANDED 2026-12-23 as the v34 rule set** (research/data/signoff/v34/README.md; rule code 8775aff33888): 11 parts plus
main's F4-F6. divack_recut (item 1) is not in it; it is held for formal Q-DIV1.

## DECISION 12-23 (after ixrow v2): v34's rule set lands WITHOUT item 1 (divack_recut)
ixrow found that on rulefast's two R1-built divider routes the ack cut makes the sizer leave the divider's request lines
short (umux3 6 elements vs 441 shipped; ucmpi4 50 vs 420), while rule I's data leg through that same ack path reads
-92..-105 ns. Nothing unsafe ships either way (Ix gates: those routes are NOT CLEAN), but the two rules disagree about one
path, and CLAUDE.md says take the longer number. Item 1 waits for formal Q-DIV1 (research/ONCALL/formal.md).
Stack without item 1, checked at 990f17e0a7 in a scratch worktree: 2 racemc_sd0, 3 a115_raw, 5 rulefast as
`rulefast/combined_at_a3cb.patch` (the pre-R1 cut, same added / removed lines as combined_at_R1.patch, which needs item
1's context), 4 ixrow v2, 6 benchclk: all apply; py_compile ok; ix_onedge_test.py PASS. sosize_B_v34_combined.patch
(sosize v3) also applies on top: v34's whole rule set can land as ONE rule-code change (PROGRAM 5 item 4), with sosize v4
and racehole's fixes if they are ready. Helper land34 runs the full test set on that stack before it lands.
5. DONE 14:14Z 12-23 (helper rulefast; recorded 14:14Z): `rulefast/combined_at_R1.patch` (md5 b7e561b9bbf5465913de590b38c0626c), the
   re-cut of combined_at_a3cb.patch onto stack 1-3 (one corner_audit.py hunk's context moved; added/removed lines
   byte-identical). EXACT on stack 1-3 vs 1-3 + it: binary_search / mul_example / memsum s1 SAME in modes S, J, K;
   if_loop_3 s1 SAME S/J/K; prime s1 SAME S/J (K not run); only CA_DEBUG_FOREIGN's line order differs (concurrent
   appends; same sorted). The ack cut fired on both divider routes (if_loop_3 184 cuts, deciding umux3's row; prime
   142 site + 30 + 142 wrapper cuts, all 172 walk digests equal). NEGs (+1 ps RAM clock arc; +1 ps launch arcs) all
   DIFFERENT. CPU new/old: S 0.60 (0.44-0.73), J 0.78 (0.46-1.00), K 0.68 (0.38-0.84). npnr_a18 8eb763d9512916cd.
   Divider routes rebuilt with R1's bdc (not the shipped sdfs). rulefast/REPORT_R1.md. ORDER NOW: 1, 2, 3, 5, then 4
   (ixrow v2 stacks on 1-3 + 5).
6. LANDS WITH R1, not rule code (recorded 12-23 after the R1 record; helper benchclk): research/data/benchclk/benchclk.patch
   (md5 fe64048a51558fba34ad067431aeaa13; cells/gls/ps/bench_sta.py new, cells/gls/ps/kwin_sum.py,
   research/tools/eventgraph/bench_gate.sh, research/tools/suite/suite_one.sh). The GLS bench runs at the period its own
   static check meets at the corner (12 ns if every bench path meets it, else ceil(1.1 x worst) ns), and lat = latmin x
   that period. Outside rule_code.sh's paths, but bench_gate.sh and cells/gls are AUTO_CKPT memo keys: land in the same
   commit as R1, with no AUTO_CKPT resume part in flight. Applies at HEAD and on 1, 2, 3, 5 in order (checked
   15:23Z). Test: research/data/benchclk/test_benchclk.sh (about 7 min, twoloops s1 x8 hardware from board_rebuild.sh,
   BQ_FASM_REPORT=1): HEAD check FAIL 9/11, patched PASS 11/11, NEG (forced back to 12 ns) FAIL, hold NEG caught.
   **6b. benchclk v2 (research/data/benchclk/v2/, benchclk_v2.patch c406dc13, on top of benchclk.patch; recorded 12-23
   16:40Z):** audit A1-3b (gsplit's edge-read hole) and A1-3c (a) (one period for the split's checks, the model and the
   bench). gsplit.py: an edge-read and a half-drive check in one fixed point with the half read, failing closed;
   gs_half0 = PERIOD / 2. bench_gate.sh: GENSIM-FAILED (exit 3) when gsplit fails or the split / a BENCHRES line is not at
   the bench period. test_halfread.sh's arms turn the two new checks off. Helper evidence (npnr_a18): pert2 (audit's
   plant) now caught and the split = whole netlist; tl1 / xs1 / xs2 / f64 splits = whole netlist on BENCHRES / KWIN /
   KWTAIL at 12000 and the bench period (8 / 8); test_halfread PASS 11/11, NEG FAIL 7/11; test_bc2.sh TEST PASS. The edge
   check moves 2 cells per route (one flop whose D reads an async source). Not covered: A1-3c (b)-(d). Applies at
   26ab27ce75 after benchclk.patch (checked). Part 5b of land34's stack.

## Checks so far (stack 1-3, tree /tmp/bot/tmp/wtr1)
- Every patch applies in order; py_compile of the touched files.
- Constructed tests (run_constructed.sh -> constructed_RESULTS.txt): racemc_sd0 PASS; A115 Q2, Q1 floorlow /
  floorleads, Q3 delta PASS, and their NEGs FAIL (floorleads' NEG passes, as at A115's own run, since that case passes at
  head); A114 offpath / onpath / credit PASS with NEGs FAILing; cells/verify test_*.py 14/14 rc 0.
- Not yet: any route-level run of the stack (divack3's own A/B ran divack_recut alone, at CA_ACKCUT's default); the
  ixrow and rulefast parts.
- bdc/compute.py changes the divider's emitted netlist: divider kernels need re-routing (flow v34) before their rows
  reflect it. The re-judge wave after R1 judges shipped routes as built.
