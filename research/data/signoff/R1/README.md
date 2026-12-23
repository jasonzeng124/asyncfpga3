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
4. PENDING: ixrow v2 (helper ixrow; formal A116 Q-IX1: drop `.udone` from the skip set, waiting-chain check).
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

## Checks so far (stack 1-3, tree /tmp/bot/tmp/wtr1)
- Every patch applies in order; py_compile of the touched files.
- Constructed tests (run_constructed.sh -> constructed_RESULTS.txt): racemc_sd0 PASS; A115 Q2, Q1 floorlow /
  floorleads, Q3 delta PASS, and their NEGs FAIL (floorleads' NEG passes, as at A115's own run, since that case passes at
  head); A114 offpath / onpath / credit PASS with NEGs FAILing; cells/verify test_*.py 14/14 rc 0.
- Not yet: any route-level run of the stack (divack3's own A/B ran divack_recut alone, at CA_ACKCUT's default); the
  ixrow and rulefast parts.
- bdc/compute.py changes the divider's emitted netlist: divider kernels need re-routing (flow v34) before their rows
  reflect it. The re-judge wave after R1 judges shipped routes as built.
