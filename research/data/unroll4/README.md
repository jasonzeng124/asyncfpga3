# unroll4: counted-loop unrolling x4 instead of x2 (2026-12-06)

**Why.** On v20's partial headline (ouredge38_v20 with dynedge38_v20s, the GLS edge), four of step 4d's twelve unrolled
kernels are above 1.5x Dynamatic: fold64 1.81, xorshift 1.72, countloop 1.65 and twoloops 1.59. Each trip pays the ring's
per-token four-phase floor once (~9 ns on this fabric; research/data/single_loop). x4 shares it over four iterations
instead of two. On the collatz testbed, the predicated x4 form went 9.89 -> 8.01 ns per iteration from x2. x4 was never
tried in the flow; v15u2's A/B was x2 against rolled, -14 %.

**The knob.** bdc/frontend.sh `FE_UNROLL_N` (opt-in) sets step 4d's count; the default is 2. Unset, the script passes
fe_unroll.py the same "2" as before and prints the same line.

**Fixtures.** fe4.sh runs HEAD's frontend with FE_UNROLL_N=4, each kernel in a fresh tree (census.txt). All 12 unroll
x4 and none has an LSQ. fixtures/ holds them, with md5.txt.

**RTL** (rtl4.sh, rtl/results.txt; the flow's own vectors and oracle per kernel, as suite_one.sh picks them): 12 / 12
PASS in plain, flow (v21's knobs) and flow500.

**Prediction.** pred_rtl500.txt is the x4 / x2 call-cycle ratio at 500 ps per arc. It is crude: geomean 0.963, nest3
0.85, varshift 1.14. The routed prediction is in the A/B's header.

**A/B:** suite13t_s5a_v21u4 (48 tasks). Control: v20's x2 routes (control_v20.txt, 48 / 48, all rw=none).

## RESULT (suite13t_s5a_v21u4, farm at f51fd9d4b9; 48 / 48 tasks, done 2026-12-06 21:5x UTC): rule NOT met, x2 stays step 4d's count

- **Setup:** flow v21 with the x4 fixtures, nextpnr a18 8eb763d9512916cd. Call latency (lat_call_sum_ns) against v20's x2
  route of the same (kernel, seed), control_v20.txt.
- **All 48 in:** twoloops s4 (task 16) landed at 21:5x, PASS rule-clean, -31.4 %.

| kernel | s1 | s2 | s3 | s4 | mean (clean) |
|---|---|---|---|---|---|
| brhash | 7194 / 8256 (-12.9) | 7140 / 8022 (-11.0) | 7170 / 8322 (-13.8) | 6930 / 8868 (-21.9) | -14.9 % |
| countloop | 2418 / 3522 (-31.3) | 2454 / 3708 (-33.8) | 2412 / 3498 (-31.0) | 2358 / 3516 (-32.9) | -32.3 % |
| fold64 | 5376 / 5610 (-4.2) | 5280 / 5724 (-7.8) | 5520 / 5490 (+0.5) | 5400 / 5616 (-3.8) | -3.8 % |
| horner | 5118 / 5256 (-2.6) | 5022 / 5202 (-3.5) | 5004 / 5562 (-10.0) | 4962 / 5148 (-3.6) | -4.9 % |
| iterative_sqrt | 4266 / 4482 (-4.8) | 4260 / 4266 (-0.1) | 4224 / 4338 (-2.6) | 4314 / 4398 (-1.9) | -2.4 % |
| lfsrfind | 5850 / 6450 (-9.3) | 5466 / 6720 (-18.7) | 7794 / 6786 (+14.9) | 5676 / 6516 (-12.9) | -6.5 % |
| nest3 | 6918 / 8502 NOT CLEAN | 6516 / 8796 NOT CLEAN | 6636 / 8616 NOT CLEAN | 6636 / 8514 NOT CLEAN | - |
| nested | 5712 / 5946 (-3.9) | 5640 / 5724 (-1.5) | 5742 / 6012 (-4.5) | 5562 / 5922 (-6.1) | -4.0 % |
| quadrec | 3360 / 3906 (-14.0) | 3204 / 3954 (-19.0) | 3234 / 4944 (-34.6) | 3384 / 4092 (-17.3) | -21.2 % |
| twoloops | 3804 / 5598 (-32.0) | 3834 / 5652 (-32.2) | 4032 / 5394 (-25.3) | 3816 / 5562 (-31.4) | -30.2 % |
| varshift | 6324 / 5760 (+9.8) | 6252 / 6042 (+3.5) | 6030 / 5976 (+0.9) | 6330 / 6072 (+4.2) | +4.6 % |
| xorshift | 9864 / 15042 (-34.4) | 10110 / 15318 (-34.0) | 8700 / 14820 (-41.3) | 9798 / 14604 (-32.9) | -35.7 % |

geomean -15.0 % over 44 clean pairs (all 48 tasks in; nest3's 4 are not clean)

- **The rule** (geomean <= -5 % and no kernel's mean above +3 %) is NOT met:
  - varshift +4.6 % (+0.9 .. +9.8 on every seed). Predicted slower before any route: RTL 1.142, routed +5 .. +15 %.
  - nest3: its x4 routes pass their draws 4/4, but the sizing loop cannot make them rule-clean on any seed ("NOT
    CLEAN it=1", 20 sized constraints below slack). Its x2 routes are clean, so x4 is not shippable for nest3.
- **What x4 buys where it buys:** on the loops whose trip is mostly loop control, xorshift -35.7, countloop -32.3,
  twoloops -29.8, quadrec -21.2 and brhash -14.9 %. Elsewhere it is -2 .. -7 %.
- **A structural criterion is not claimed here.** varshift loses because its trip is one long serial data chain
  (research/data/varshift_cycle: 10 units in series, all rising), so x4 doubles the chain and shares little overhead.
  What would separate the two classes is a timed-graph measure, the share of the trip that is loop control. That
  would be fitted on these same kernels, so it needs its own A/B.

## A structural criterion (2026-12-07, a helper's analysis of the 96 routes above; in-sample) -- replication FILED as suite13t_s5a_v24u4r
**The measure:** the x2 route's own timed critical cycle (auto/cyc_I.txt of the shipped iteration). Each stage on it is
classed as O or D, all of its ps (chain, inter-wire, other) going to that class:
- **O, per-trip overhead:** the loop header's mux / control_merge / merge / source / constant; the latch exit test (the
  cmpi driving the steer that sends the control token back to its header) and the constant-step counter addi that
  feeds it; the steers that test controls.
- **D, per-iteration:** every other datapath op, including exit tests the unroller keeps in every copy (lfsrfind's
  x == k) with their steers and merges.
- **Links and forks** take the class of their channel's producer.

The fixtures back the split: from x2 to x4, the loop block keeps its mux / merge / steer counts while the datapath ops
double minus the counter and the test (countloop 7 -> 13, xorshift 14 -> 26, varshift 21 -> 41). lfsrfind is the
exception: its exits are per copy.

**The model (no free parameter):** per iteration, x4 / x2 = (O + 2D) / (2 (O + D)) = 1 - o/2, with o = O's share of P.

| kernel | o (mean, s1-4) | model x4/x2 | measured call latency x4/x2 | measured loop period |
|---|---|---|---|---|
| xorshift | 1.00 | 0.50 | 0.643 | 0.613 |
| countloop | 1.00 | 0.50 | 0.677 | 0.546 |
| twoloops | 1.00 | 0.50 | 0.698 | 0.608 |
| quadrec | 0.71 | 0.645 | 0.788 | 0.713 |
| lfsrfind | 0.44 | 0.779 | 0.935 | 0.929 |
| horner | 0.19 | 0.903 | 0.951 | 0.912 |
| fold64 | 0.20 | 0.901 | 0.962 | 0.925 |
| varshift | 0.17 | 0.916 | 1.046 | 1.035 |

- brhash, iterative_sqrt, nested and nest3: P=NA (the event graph finds no steady state), so no o can be read. brhash
  was a big winner (0.851).
- **Ranking:** Spearman 0.95 on the 8 kernels (pred_rtl500: 0.48); 0.84 over 32 routes.
- **Separation:** o >= 0.5 (the README's own "mostly", not tuned) separates the 4 big winners (lowest 0.71) from the
  rest (highest 0.44) at the kernel level. Per route it misses quadrec s4 (0.49).
- **What it does not do:**
  - Magnitudes: the model overshoots (-50 % predicted against -30 .. -36 % measured). On 12 of the 16 winner routes the
    x4 cycle moves to the data ring, which the x2 route cannot show. Call latency adds non-loop parts and x4's rolled
    remainder.
  - varshift's loss: the model cannot exceed 1. x4 lengthens varshift's per-iteration chain 1.11-1.27x (its delay
    chain and wire); only the x4 netlist shows that.
  - Where the same ring is critical in both, the mechanism holds: O4 / O2 is 1.03 on average and D roughly doubles
    (17 pairs).
- **Fitted vs a priori:** the classification was written with the outcome table in view, and one fix (lfsrfind's
  per-copy exit steers counted as D, which the op counts support) moved the kernel nearest the threshold. So this is in
  sample.
- **Hence the replication on new seeds**, suite13t_s5a_v24u4r: 4 selected kernels plus lfsrfind and varshift as
  controls that can fail, x2 and x4 at flow v24, seeds 5-8. The pass conditions are in its header.

Scripts: u4pred/. extract.sh reads origin/claude/cluster into a /tmp data dir; classify.py and analyze.py read that
dir; analyze.out holds every table, with per-route detail.

## RESULT: suite13t_s5a_v24u4r, the replication on seeds 5-8 (2026-12-08)

48 / 48 tasks PASS: 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean, flow v24 (+ BDC_STORE_LOOPTOKEN_MC=1,
which changes none of these kernels), nextpnr a18 8eb763d9512916cd, sized in place. Each pair used the same placer
seed (auto/seed_0.txt equal in all 24 pairs). Local pair t1 / t25 (countloop s5) hit the farm's sdf (6a953394 /
ffc218c2). Values are lat_call_sum_ns, x4 / x2, with (x4 / x2 - 1) in %:

| kernel | role | s5 | s6 | s7 | s8 | mean | pre-registered condition |
|---|---|---|---|---|---|---|---|
| countloop | selected | 2370 / 3624 (-34.6) | 2328 / 3600 (-35.3) | 2358 / 3558 (-33.7) | 2466 / 3534 (-30.2) | -33.5 % | mean <= -14 %, no seed >= 0: MET |
| xorshift | selected | 9576 / 14670 (-34.7) | 9936 / 14958 (-33.6) | 9708 / 14856 (-34.7) | 9474 / 16254 (-41.7) | -36.2 % | MET |
| twoloops | selected | 4002 / 5676 (-29.5) | 3966 / 5850 (-32.2) | 4158 / 5550 (-25.1) | 3984 / 5448 (-26.9) | -28.4 % | MET |
| quadrec | selected | 3306 / 5070 (-34.8) | 3306 / 3984 (-17.0) | 3294 / 3864 (-14.8) | 3276 / 3924 (-16.5) | -20.8 % | MET |
| lfsrfind | control | 7596 / 6672 (+13.8) | 7578 / 6150 (+23.2) | 7602 / 6816 (+11.5) | 5496 / 6678 (-17.7) | +7.7 % | mean above -14 %: MET |
| varshift | control | 5892 / 6390 (-7.8) | 6210 / 6012 (+3.3) | 6198 / 5844 (+6.1) | 6156 / 5478 (+12.4) | +3.5 % | mean >= 0: MET |

- **Predicted** (the request header, seeds 1-4's means): countloop about -32, xorshift -36, twoloops -30, quadrec -21 %.
  Measured -33.5 / -36.2 / -28.4 / -20.8 %. Selected geomean x4 / x2 over the 16 pairs: 0.699.
- **O share on the new x2 routes** (classify.py unchanged, auto/cyc_I.txt): countloop, xorshift and twoloops 1.00 on all
  4; quadrec 0.61 / 1.00 / 1.00 / 0.51; lfsrfind 0.43-0.45; varshift 0.15-0.17. The selection (o >= 0.5) is the same
  on every new route. Note quadrec s8 at 0.51 and s4 (seeds 1-4) at 0.49: quadrec sits near the line per route, though
  its x4 gain held on every seed (worst -14.8 %).
- lfsrfind s8 (-17.7 %) is a single-seed win on a control: its x2 route was slow (6678 against 6150-6816), not its x4 fast.
- Files: u4pred/replication_s58_table.md, u4pred/replication_s58_oshare.txt.

**Does not show:**
- Dynamatic on the x4 input. The headline compares both on the same input, so no headline ratio can move until
  Dynamatic routes the x4 fixtures to its GLS edge too.
- Our GLS edge on the x4 routes: these are ship-point call latencies, not edges.
- Silicon.
- Out-of-sample kernels: the criterion was fitted on these kernels (seeds 1-4) and is new only on seeds.

**Consequence:** flow v25 = v24 with the x4 fixture for countloop, xorshift, twoloops and quadrec (the 4 with o >= 0.5).
It needs a Dynamatic same-input edge on the 4 x4 fixtures and our edge on the x4 routes before any headline row changes.

## FLOW v25 LANDED (2026-12-08): research/tools/suite/suite_x4.sh is the flow's per-kernel step
PROGRAM's T156 section forbids a kernel list in the flow, so v25 is not "x4 for these four kernels": it is the criterion run
inside the flow. suite_x4.sh runs suite_one.sh as before (the frontend's x2 form); where the frontend has an x4 form
(cloud/fixtures/frontend_u4, the 12 kernels whose counted loop step 4d unrolls) and the x2 route PASSED from the frontend's
fixture, research/tools/unroll/oshare.py reads the shipped route's timed critical cycle, and O share >= 0.5 (with no unit
it cannot place) runs the same flow on the x4 form, shipped if it PASSES. Nothing in it names a kernel.

**End-to-end check (v25chk/, research/data/unroll4/v25chk/v25chk.sh, local, worktrees at 199616c2e5, npnr_a18
8eb763d9512916cd; conditions written in its header before the run):**
- countloop s5: x2 run = v24u4r task 25's route (sdf ffc218c2, 3624 ns); oshare 1.000; x4 run = v24u4r task 1's route
  (sdf 6a953394, 2370 ns, PASS 4/4 rule-clean EQUIVALENT); result line form=x4. **MET.**
- varshift s5: x2 run = v24u4r task 45's route (sdf 88172c11, 6390 ns); oshare 0.151; form=x2, no x4 run. **MET.**
So the in-flow choice reproduces the A/B's routes byte for byte (the SUITE_TAG route name does not reach the SDF), and v25's
routes for the selected kernels are v24u4r's x4 arm (research/data/suite/board/u4, seeds 5-8). Every other kernel's route
is v24's: suite_x4.sh's first step is suite_one.sh unchanged, and on the other 10 kernels with an x4 form the criterion
is below 0.5 on all 56 routes of seeds 1-8 (above), so they ship x2.
**From v25 on, flow requests call suite_x4.sh where they called suite_one.sh.** Cost: a selected kernel routes twice
(x2, then x4).
Does not show: the v25 headline row (needs ouredge38_u4, running, against dynedge38_u4s), silicon.
