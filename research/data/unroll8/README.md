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

## Local part (2026-12-17, research job): 1 of 16 tasks ended -- the rest filed as request u8_v30 (tasks 2-16)
- task 1, countloop s1: PASS 4 / 4 rule-clean EQUIVALENT, lat_call_sum_ns **2208** against v29's x4 2484 (**-11.1 %**;
  predicted -10 .. +5), P 26969 ps, lat_max_cyc 77 (x4 93), luts 6742, nextpnr 8eb763d9512916cd. One route: not a claim.
- tasks 2 (fold64 s1) / 3 (quadrec s1) hit the local runner's 6 h limit (set from the p8 tasks' 42-54 min; wrong for
  these): fold64's in-place sizer took ~35 min a round (corner_audit.py ~8 GB each, two at once) on a contended 16-CPU
  job; quadrec was in its trims. 4 / 5 / 6 stopped (could not end before the job). oom_kill stayed 0 throughout.
- research/cluster/requests/u8_v30.sh: tasks 2-16, the same body by exec, cores 2, mem 32G, time 720.

## Dynamatic on the same x8 input (2026-12-17 21:00 UTC, research job 33458671): staged, PREDICTION before any run
- Export: research/tools/dynsame/front_same.sh on the four x8 fixtures (front_u8.txt; manifest front_u8_manifest.sha256,
  231 files at $SHARED/dyn38/front_u8). dyn_vsim 0 calls differ on all four; vec.hex / vec.src are front_u4's (the same
  call sets). Dynamatic's cycles over the call set, x8 / x4: countloop 103 / 149 (0.691), fold64 102 / 139 (0.734),
  quadrec 99 / 139 (0.712), varshift 112 / 152 (0.737).
- Body: dynedge38_u8.sh (= dynedge38_p8's, 6fe013bccf, with the x8 export; diff: name, task list k_dynu8.txt, export dir,
  manifest). Run locally (2 slots, DYN38_J=4), with dynedge38_u4b's tasks 2-4 (fold64 s2-4 on the x4 input: never
  reported by the farm, so v29 / v30's fold64 row is paired on s1 only).
- **PREDICTION (Dynamatic, call time at its GLS edge, x8 / x4 on the same seed).** on-merges buffering leaves the unrolled
  body as one combinational stage, so its clock grows with the chained copies: countloop ((s + i) ^ a per copy), varshift
  (variable shifts on acc per copy) and fold64 (64-bit add, compare, select per copy) chain serially: clock x1.4-1.9
  (central 1.65); quadrec chains one 3-input add per copy (d = t of the copy before): x1.3-1.8 (central 1.5). Call time =
  cycles ratio x clock ratio: countloop 1.14 (0.97-1.31), fold64 1.21 (1.03-1.39), quadrec 1.07 (0.93-1.28), varshift 1.22
  (1.03-1.40). So on three of four, x8 is predicted SLOWER for Dynamatic than its x4: if our x8 pays, the form-matched
  ratio falls by more than our own gain (a rewrite that helps us more than a clock, PROGRAM 12-03 20:30); the sensitivity
  column (Dynamatic's faster form, x4 there) is reported beside it, never left out. Every task EDGE, negative control FAIL.
