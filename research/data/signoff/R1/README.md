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
5. PENDING: rulefast's combined_at_a3cb.patch, after an exactness check on the stacked tree (1-4).

## Checks so far (stack 1-3, tree /tmp/bot/tmp/wtr1)
- Every patch applies in order; py_compile of the touched files.
- Constructed tests (run_constructed.sh -> constructed_RESULTS.txt): racemc_sd0 PASS; A115 Q2, Q1 floorlow /
  floorleads, Q3 delta PASS, and their NEGs FAIL (floorleads' NEG passes, as at A115's own run, since that case passes at
  head); A114 offpath / onpath / credit PASS with NEGs FAILing; cells/verify test_*.py 14/14 rc 0.
- Not yet: any route-level run of the stack (divack3's own A/B ran divack_recut alone, at CA_ACKCUT's default); the
  ixrow and rulefast parts.
- bdc/compute.py changes the divider's emitted netlist: divider kernels need re-routing (flow v34) before their rows
  reflect it. The re-judge wave after R1 judges shipped routes as built.
