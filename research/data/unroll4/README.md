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
