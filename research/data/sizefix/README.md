# The sizer fix (unroll_collatz lead 1; owner 2026-12-04 19:00: "the sizer fix goes on beside it")

**The cause** (research/data/unroll_collatz/README.md, "What holds the chain"):
- Step 2 of corner_audit.py's CA_SIZERULE proposal is a greedy shrink, longest line first. It prices each element it
  takes off a line at a constraint's slope (the rule's nominal one, or what the line's zeroed-sensitivity run saw), from
  the line's length down, and stops at the first element a constraint's budget cannot pay for.
- A constraint whose latest input arrives another way is flat over the whole range the shrink works in. It moves only
  once the line is far shorter, and the zeroed run sees that end.
- On the predicated collatz ring, rule E at the steer's select (ucond_br0, two rows: its LUT5 and LUT6 A5 pins) stayed
  the same to the ps from 84 to 41 elements. Step 2 priced each element at about 265 ps against E's 54-176 ps of budget,
  so the chain never moved. The trim runs the same rule (CA_TRIM), so the trim could not cut it either.

**The fix, `probe2b.patch`** (research/tools/corner_audit.py, on the checked rule tree: HEAD + walkc + rule3 + rule4 +
rule5a + the two task patches + rule5b):
- A new step 2b, after step 2, for the PROBE_LINES = 4 longest lines that step 2's price stopped above the floor.
- The rows whose price stops the line at its priced length are set aside. The line is verified (step 3's verify run: the
  corner SDF with the changed lines' predicted delays, every sized constraint) at the length the other rows' prices
  allow. If every sized constraint verifies there, that length stands.
- Else, if one element off the priced length verifies, a bisection between the two (PROBE_STEPS = 4 runs; monotone
  assumed, as step 4 already assumes). Else the priced length stands. A row priced right costs 2 runs.
- The line's note in lines.tsv says what was measured: `measured: N row(s) that priced it (E) verify at 57, 84->57`, or
  `probe M: <row> <margin>`.
- The flow re-times the rebuilt route the next round as always. Nothing else changes.

## On the unroll testbed (research/tools/unroll_collatz/flowtrim.sh's own flow functions, v18's line, nextpnr a18 8eb763d9512916cd)

Flow-trim of the 8 x2 / x4 routes with the fix, against the old flow-trim, P per trip (ps), all EQUIVALENT,
ffmux-clean:

| route | old | fixed |
|---|---|---|
| x2 s1 | 17611 | 17611 (bound by rule A: unchanged) |
| x2 s2 | 20572 | 16332 |
| x2 s3 | 18477 | 16638 |
| x2 s4 | 22467 | 16526 |
| x4 s1 | 32729 | 24195 |
| x4 s2 | 30543 | 24805 |
| x4 s3 | 30594 | 26426 |
| x4 s4 | 32858 | 23985 |

**PREDICTION** (journal 20:46, before the GLS): every route PASS 17/17, EQUIVALENT, ANNOTATE_DONE, 0 SDF warnings;
ns per iteration about P / k; x2 mean 8.4 (8.1-8.9), x4 mean 6.3 (5.9-6.8).

**Measured-band GLS** (research/tools/unroll_collatz/gls.sh, col18, 17 calls, the C's values; routes copied to
/tmp/bot/runs/unr/hw/NAME_sz): every route PASS 17/17, EQUIVALENT, ANNOTATE_DONE, 0 SDF warnings.

| route | ns / iteration old -> fixed | per call (lat_call_sum_ns) old -> fixed |
|---|---|---|
| x2 s1 | 8.805 (unchanged route) | 15180 |
| x2 s2 | 10.277 -> 8.105 | 17640 -> 14052 |
| x2 s3 | 9.266 -> 8.323 | 15948 -> 14400 |
| x2 s4 | 11.225 -> 8.187 | 19164 -> 14160 |
| **x2 mean** | **9.893 -> 8.355** (-15.5 %) | **16983 -> 14448** (-14.9 %) |
| x4 s1 | 8.266 -> 6.131 | 14760 -> 11028 |
| x4 s2 | 7.713 -> 6.226 | 13800 -> 11304 |
| x4 s3 | 7.757 -> 6.679 | 13860 -> 12048 |
| x4 s4 | 8.290 -> 6.021 | 14760 -> 10860 |
| **x4 mean** | **8.006 -> 6.264** (-21.8 %) | **14295 -> 11310** (-20.9 %) |

- The prediction held, route by route, to within 0.1 ns.
- Against Dynamatic's rolled collatz at its GLS edge (7.957 ns per iteration, research/data/unroll_collatz/ dyn/): x4 is
  now 0.79 per iteration, x2 1.05.
- The rule-clean rungs (diagnostic, not flow output) are x2 8.456 and x4 5.589. The flow now reaches x2's rung. x4 is
  12 % above its rung: the bisection stops where rule A's own verify fails (56 on x4 s4: A -4 ps), above the rung
  search's 41-50.
- Rule wall on x4 s4 (one band): 7.9 -> 9.9 s.

**prjxray corners** (gls.sh GLS_CORNER=max / min, the same 17 calls) on x4 s1 and x4 s4, the two routes the fix cut
most: all four PASS 17/17, EQUIVALENT, ANNOTATE_DONE, 0 SDF warnings. ns per iteration: max 11.902 / 11.489, min
4.375 / 4.414.

**Negative control, the harness:** x4 s1's chain cut to 1 element by LUT INIT, on the same placement (the unroll work's
rung x4s1_t1), FAILS 6/17. The same cut on x2 s1 PASSes 17/17: on x2 a short chain is hidden by the latch. So the x2
rows rest on the rule's verify and the flow's draws, not on this GLS.

**Reach on the suite** (suite61.sh, suite61_rows.tsv): the fixed rule on the 61 shipped routes' inputs of the rule5 check
(/tmp/bot/runs/rv5/*/in, ruleval.sh's environment, both bands), against the checked tree's own outputs there.
- **10 of 61 routes change, none ends with a negative row.**
  - Seven move one line by one element at one or both bands: digitdiv, digitsum, divmods, gcd, iterative_division,
    share_test_1, sqrtsub.
  - test_flatten_array: 2 lines, -8 at 0.31.
  - spmv: 2 lines, -15.
  - iterative_sqrt: 4 lines, -115. Four fork-output links into steer selects (ULINK_N13 / N11 / N9 FOLINK,
    UCONTROL_MERGE0_RLINK) go 45-52 -> 19-22. Each was held by a flat E row and fails at the floor by 4.1-4.8 ns, so the
    bisection is doing the work. The same pattern as the predicated collatz.
- **Rule wall:** 6532 against 5677 s summed over the 61 (1.151), median per route 1.120. npnr's v18 tally puts the
  rule at 29.8 % of task wall, so this is about +4 % of a task, before the rule patches' 0.39.
- Whether these cuts move P (they are not all on the critical cycle) is the A/B's question.

**Not yet:**
- A flow A/B (P, call latency, PASS, rule time) on the farm. It lands with the rule patches (landing (a)), as flow
  code, by that A/B.

## Reach on flow v20's routes (2026-12-05, research/data/sizefix/szreach.sh, rows reach_v20_rows.tsv)
The study above ran the fixed rule on v18-era rule inputs; v20 adds 9 predicated and 12 unrolled kernels, where the testbed's
big case lives. szreach.sh rebuilt the 20 seed-1 routes of those kernels (isprime s2: its s1 had no v18pr route; twoloops s1
not in yet) to their farm sdf at bc6ae9838d on npnr_a18, then reran the FINAL sizer round (size_step.sh on the shipped route's
routed.json / nextpnr.sdf) in v20's tree (ctl) and in HEAD + probe2b.patch (fix), plus 4 v18 routes as controls. Columns:
route, last round, status ctl / fix, lines whose proposal differs, elements ctl / fix, rule seconds ctl / fix, the lines.
- **2 of 24 routes change:** iterative_sqrt s1 (the unrolled route): 4 lines, 568 -> 480 elements (the same four lines as on the
  v18 route above: UCONTROL_MERGE0_RLINK 45 -> 24, ULINK_N11 / N13 / N9 FOLINK 53 / 46 / 49 -> 29 / 28 / 24); fill s1: one
  line, 12 -> 11. Both proposals clean.
- **The predicated collatz / collatz64 do not change**: v20's frontend form of the predicated loop is not the testbed's hand
  ring (research/data/unroll_collatz), and its sizer leaves no flat-row-held line there. Nor do spmv and test_flatten_array
  (changed in the study above, on other rule inputs).
- Rule time of one round (the last): 1.05-1.26x per route, summed 4359 -> 4857 s (1.11).
So the fix's reach on the flow as it now is: iterative_sqrt (and one element on fill). Its A/B: suite13t_s5a_v20sz (8 tasks).

## The flow A/B on v20: suite13t_s5a_v20sz (filed 2026-12-05 15:42, done 17:37 UTC) -- PARKED
v20 + probe2b.patch against v20's own route of each (kernel, seed); 8 of 8 PASS 4 / 4 draws rule-CLEAN, EQUIVALENT.
Call latency (lat_call_sum_ns) arm / control:

| kernel | s1 | s2 | s3 | s4 | mean |
|---|---|---|---|---|---|
| iterative_sqrt | 4464 / 4482 = 0.996 | 4266 / 4266 = 1.000 | 4338 / 4338 = 1.000 (the same route: sdf 6e23c1e0 both) | 4398 / 4398 = 1.000 | **-0.1 %** |
| fill | 1878 / 1884 = 0.997 | 1794 / 1794 = 1.000 | 1752 / 1752 = 1.000 (sdf bb27424f both) | 1698 / 1698 = 1.000 | -0.1 % |

- **Predicted iterative_sqrt -5 % (-2 .. -10): wrong.** The four lines the fix shortens (fork-output links into steer selects)
  are not on the path that sets a call's latency on these routes; on s3 the fixed rule did not even change the route.
- **Decision (rule in the request header: adopt if iterative_sqrt <= -3 % and no task worse than +2 %): PARK.** probe2b.patch
  stays in this directory, unlanded. Its one large gain was on the hand-built predicated collatz ring (8.006 -> 6.264 ns per
  iteration), which the flow does not build; on the flow it reaches 2 of 24 seed-1 routes and moves neither.
