# unroll8: x8 unrolling of the counted loops still above 1.5x Dynamatic (research, 2026-12-17)

**Why.** After flow v30 (p8 shipped by measurement on the predicated kernels), four kernels stay above 1.5x Dynamatic at
the GLS edge, all four shipping x4 (step 4d, FE_UNROLL_N=4, cloud/fixtures/frontend_u4) on every seed: countloop 1.560,
fold64 1.626, quadrec 1.641, varshift 1.725 (headline38/table_v29s.txt; v30 leaves them unchanged). K = 8 paid on the
predicated loops (-14 .. -28 % call latency at ship, research/data/pred8v29/README.md); this asks the same of the counted
loops: does x8 pay where x4 already does? No earlier x8 attempt (JOURNAL, data READMEs, requests: none).

**Fixtures.** fe8.sh = research/data/unroll4/fe4.sh with FE_UNROLL_N=8 (the existing opt-in knob of bdc/frontend.sh step
4d), HEAD's frontend; HEAD's frontend at FE_UNROLL_N=4 remakes cloud/fixtures/frontend_u4 byte-identical for all four
(checked 2026-12-17 before 10:49 UTC, the commit that adds this file). census.txt: countloop 11 -> 58 instructions (x4: 46), fold64 24 -> 113 (77), quadrec
25 -> 81 (65), varshift 18 -> 121 (81); one loop each, none kept rolled. Memo rows "none ... unroll8" in
research/data/autorw/cache_v11.tsv (no proved rewrite, the fixture as it is), as for unroll4 / pred8.

**The A/B.** u8_v30.sh (research/data/unroll8/, a request body, run locally by the research job): flow v30 on the x8
fixture, SUITE_TAG=u8, seeds 1-4 (16 tasks). Control: flow v29's x4 route of the same (kernel, seed), the v29 adoption's
comp arm (control_v29.txt, from research/data/tripfuse/comp_ab_rows.tsv); x4 emission is the same at v30's caps
(research/data/pred8v29/v30_adopt/checks.txt). Measure: lat_call_sum_ns at ship; suite_x4.sh's rule (PASS, rule-clean
where the control is, strictly smaller).

## PREDICTION (2026-12-17 10:49 UTC, before any x8 build)
Model: call ~ N (O / n + c) (O the per-trip overhead, c the chain per copy, n the copies). x2 -> x4 cut fold64 and
varshift ~22 % (v28 / v29 x2 against x4 arms), i.e. O / 4 ~ 22 % of the x2 call; x4 -> x8 then saves O / 8, ~14 % of the
x4 call, if c holds. Against it: fold64 / varshift's x8 bodies (113 / 121 instructions) reach the fusion cap (128), so a
split adds a stage; the exit trip runs up to 7 wasted copies; countloop / quadrec's bodies grow little (46 -> 58,
65 -> 81), so less of their trip is O.
- fold64, varshift: -12 .. +3 % (central -6).
- countloop, quadrec: -10 .. +5 % (central -3).
- Every x8 route builds and PASSES its 4 draws rule-clean, EQUIVALENT.
- Consequence: at the central values, with Dynamatic's edge on its own x8 input unchanged from x4, fold64 1.626 -> 1.53,
  varshift 1.725 -> 1.62, countloop 1.560 -> 1.51, quadrec 1.641 -> 1.59: x8 alone brings none under 1.5 unless it gains
  more than ~4-13 %. A ship by measurement needs Dynamatic's edge on the same x8 input (as dynedge38_u4b / p8).
