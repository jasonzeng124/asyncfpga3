# deadsel: dead-on-exit holds in fill's predicated x2 form (2026-12-06)

**Why.** fill is the headline's worst kernel (2.97x Dynamatic on v20). The two-store form (research/data/twostore,
BDC_PSTORE, A/B suite13t_s5a_v21ps) takes about 21 % off. On its local s1 route (P = 24411 ps per 2-iteration trip, 56
arcs, 1 token) the critical cycle is:
- select4, the hold `x = go ? x2 : x1`: 5421 ps of matched delay plus 1952 of wire;
- andi1, j's mask `j = (j1 + (7 & m)) & 31`.

**The observation.** When go = 0 the loop exits: i + 1 >= n, so i + 2 > n, and n <= INT_MAX, so nothing wraps. x and j
are neither returned nor read by the exit test, so their holds are dead. fill_x2d.c advances both unconditionally:
`x = x2; j = (j1 + 7) & 31`. s is returned, so it keeps its mask.

**General form, not built yet.** In a predicated form, a handed-on value that is neither returned (live out) nor read by
the exit test needs no hold select. That would be a rule in the predicated form's generator (bdc/fe_predicate.py; fill's
x2 form is still hand-written, as research/data/storepred). Before it is a rule, the testbed below shows whether the
holds cost anything.

**Checks.**
- **C** (eq.c, gcc -O1 -fwrapv): 592 / 592 cases equal to the original fill (n in -3..70, 8 x values). Negative control,
  s unmasked too: 279 / 592 differ.
- **Fixture.** fill_x2.c's recipe (bdc/frontend.sh with the C as kernels/fill/fill.c, then
  research/tools/suite/dyn_forcemc.sh) reproduces research/data/storepred/fill_x2_forcemc.mlir byte for byte (d677826d...).
  The d form, fill_x2d_forcemc.mlir (fc3b3084...), has 3 selects (5 before) and no LSQ. BDC_PSTORE takes its store pair
  (`emit: BDC_PSTORE: fill: store1 predicated ...`).
- **RTL** (rtl.sh, rtl_results.txt; against the ORIGINAL C, every array, kernels/fill/vec.hex: n = 32, 40, 7, 1, 0):
  - plain, flow (v21 + BDC_PSTORE=1, 2 runs per call) and flow500: PASS 5/5;
  - the negative control's fixture (fill_x2d_neg_forcemc.mlir): FAIL 3/5, on the odd n.

**The A/B:** suite13t_s5a_v21pd, against v21ps's arm. Its header has the prediction (P per trip -25 %, call latency
-15 %) and the rule.

**RESULT (suite13t_s5a_v21pd, done 2026-12-06 by 08:3x UTC; flow v21 + BDC_PSTORE=1, nextpnr a18 8eb763d9512916cd):
the rule is MET.** 4 / 4 PASS, 4/4 m50 draws rule-CLEAN, EQUIVALENT, ffmux-clean (rw=none, memo@deadsel). Call latency
(lat_call_sum_ns, 5 calls):

| seed | arm (sdf) | v21ps | change | v20 | change |
|---|---|---|---|---|---|
| 1 | 1182 (24c8c11d, as the local task 1) | 1476 | -19.9 % | 1884 | -37.3 % |
| 2 | 1128 (9e384e3d) | 1386 | -18.6 % | 1794 | -37.1 % |
| 3 | 1122 (1d231e8c) | 1326 | -15.4 % | 1752 | -36.0 % |
| 4 | 1152 (dea09d2d) | 1404 | -17.9 % | 1698 | -32.2 % |

Mean -18.0 % against v21ps (predicted -15 %, -5 .. -30); no seed worse. Against v20, -35.6 % (geomean ratio 0.643 of v20's
seeds). On v20's partial headline (ouredge38_v20, table38.py) fill is 2.43x Dynamatic (the 2.97x above is v16's), so
this is about 1.56x: near the 1.5x target, still above it. P per trip is NA on
every seed (cycdecomp fails on these routes, as on v21ps), so the P prediction (-25 %) is not tested.

By the rule, dead-on-exit goes into the predicated form's generator by the usual A/B. For the while-loop generator that A/B
is research/data/rawphi (FE_PRED_RAWPHI: the phis take the raw value, only values used after the loop are held, which
covers dead-on-exit and more). fill's form is still hand-written; the store-loop generator is the open step that makes
both results (two stores, dead-on-exit) part of the flow.
