# a115: formal's A115 implemented on the sign-off (helper a114, 2026-12-23)

The main session saved this report from the helper's final message (the harness refused it a REPORT.md).
MANIFEST.txt gives the md5 of every file.

**LANDED 2026-12-23**: `a115.patch` (md5 597293072916d6c81bbe133a365de342; base 0647ce6577, applies unchanged at
cbd8e3ca47). It touches cells/verify/tighten.py, research/tools/corner_audit.py (both memo keys), signoff_audit.py,
signoff_joindip.py and research/data/signoff/tests/inject_ca.py; inject_ca must land in the same commit.
research/data/signoff/a114/tests/a114_ch_test.py is retired: A115 replaces its 1x / 2x reading, and it now fails by design.

## What changed
- **Ch (A115 Q3).** `tighten.hold_delta()`: on every uco line, hold >= best + delta, where delta is the shortest walk from
  the ack to a payload pin. The 1x / 2x choice and `ff_bases` are gone. A line with no ack-to-payload path prints
  `<base>: hold not checked`, which gap_triage turns into a gating gap.
- **The credit's path conditions on every path (Q2).** `corner_audit.credit_paths_ok()`, sign-off twin only, is called
  from rule_a_joined's site() credit loop; refusals go to `dip["refused"]`.
- **The tight credit (Q1).** In signoff_joindip, the credit's D enters the capture recursion (D = D at the capture).
- signoff_audit: `hold_delta` runs at the corner's MIN; the fall walk and the "best + fall" reporting are removed.
  Rule S never read the slot that was emptied.

## Open, for formal: which graph delta is taken on
`hold_delta` on the raw arc set matches formal's table exactly on all 8 values (gather_s4 FAST_MIN 1376 / 1667 / 1695 /
1462, SLOW_MIN 2851 / 3523 / 3461 / 3091). The sign-off takes it on tighten's graph, as every other rule does.
- That graph drops each LUT input-to-output arc whose pin the routed INIT ignores.
- On it delta is larger: gather_s4 +154..+158 ps at FAST_MIN and +315 at SLOW_MIN; mul_s1 +179..+224 and +340..+504.
- The cause, on every line: the raw shortest path enters the station's udone LUT6_2 on A2 / A3 / A4 and goes straight
  to O5, but O5's INIT ignores that pin. The real path goes through O6 and back into O5 on A5.
- If formal wants the raw arc set, the fix is one line (hold_delta on an unpruned copy of the edges). On these routes it
  changes no verdict: the least Ch (a) margin under formal's numbers is +1349 ps. (results/delta_raw_vs_pruned.txt)

## Tests (tests/RESULTS.txt)
Each test FAILs at head, PASSes patched and FAILs under its NEG, unless noted.
- Q2: a constructed walk whose leading input at an interior die crosses a latch. The credit is refused at both
  corners; a control with no latch is accepted.
- Q1 floorlow: head dip 100, gate -90; patched dip 0, gate +10 (true minimum +10). floorleads is a control and passes in
  all three runs, as designed.
- Q3 delta on a constructed graph: 1376 ps to DIADI12. NEG "stops at storage" gives 2324; NEG "through CLKARDCLK" gives 970.
- Q3 gather: the raw graph equals formal's table; tighten's delta is explained arc by arc; patched Ch (a) = head Ch (a)
  + delta.
- No-path: a line with no path gates as a rule C gap.
- Regressions at patched, all PASS with failing NEGs: a114 offpath / onpath / credit / failclosed (gather, lfsr_s1);
  a113 qs1 / qs2 / qs4; stage-B ch_test.sh; icap s_route_test.
- Head's inject_ca.py on the patched tree says "injection did not apply" (FAIL). This is why it must land with the patch.
- **Main session, 2026-12-23** (trees = git archive of cbd8e3ca47, with and without the patch):
  - re-ran Q2, Q1 floorlow, Q3 delta (+ both NEGs), a114 offpath / onpath (+ NEGs) and a113 qs2 / qs4 (+ NEGs): every
    line as RESULTS.txt;
  - all 14 cells/verify/test_*.py rc 0 on the patched checkout;
  - research/data/signoff/ixrow/ixrow.patch still applies on top.

## Routes, head vs patched
The same 6 seed-1 routes as a114 (npnr_a18 8eb763d9512916cd). No new routing.
- **Verdicts:** 2 rows change (4 column verdicts), both gather_s4 FAST Ch under (a) and aj: umem_controller3 umem0
  -63 -> +1786 and umem1 -113 -> +1503. No (b) or bj change.
- Ch (b) rises by delta. mul_s1 Ch (a) at FAST goes from 408-497 to 2458-2866, still passing.
- brl_s4, lfsr_s1 and lfsr_s2 TSVs are byte-identical at head and patched; joindip output is byte-identical on all 5
  routes run at both.
- Q1 / Q2 on routes: sibling credit offered on 6/0/2/4/8/34 inputs (gather/mul/brl/lfsr_s1/lfsr_s2/horner), granted on
  0, refused by the new check on 0. Only the constructed tests exercise the credit.
- Pad-only cost unchanged (bj +12/+32/+10/+6/+11/+59). gather's failing (a) rows with no knob: 14 -> 12.
- horner_s2 was not run at head (49 min a run). Patched horner is byte-identical to a114's v2, and head = v2 on the
  other 3 non-RAM routes, so head horner is inferred identical, not measured.
- Rule S: rows identical at head and patched; s_credit_check passes at both, and its NEG fails.

## Prediction (PREDICTION.txt, 09:31:05Z)
Items 0, 1, 2, 4 and 5 held. In item 3 the verdict changes and mul_s1 staying pass held, but "gather deltas equal
formal's within 10 ps" was wrong on the sign-off's graph (+154..+315); it holds only on the raw arc set.

## What it does NOT show
- The Q2 check runs only in the sign-off twin. Plain and shipped corner_audit runs still decide the credit from each
  corner's predecessor path.
- The hold requirement is still max(T_HOLD) = 667 ps; there is no per-pin requirement.
- The route runs used a snapshot that differs from the final patch only in the wording of the never-taken no-path line
  (80 / 80 Ch lines printed a bound). The unit tests were re-run on the final code with identical results.
- One seed per kernel; no GLS; no board.
- The npnr M5b port must carry "Ch = best + delta" over.
