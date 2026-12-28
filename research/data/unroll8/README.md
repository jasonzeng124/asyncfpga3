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

## Dynamatic on the same x8 input (2026-12-17 20:44 UTC, research job 33458671): staged, PREDICTION before any run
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

## Countloop's row, complete on 4 seeds both sides (2026-12-18, research job 33458671, local)
countloop_row.txt. Ours: u8_v30 tasks 1 / 5 / 9 / 13 (PASS 4 / 4 draws rule-clean EQUIVALENT each), GLS edges by
edge_task.sh on specs/countloop_s1-4.spec (npnr_a18 8eb763d9512916cd; each edge's first failing rung seen to fail: d6 9 / 10
calls on s1 / s4, d5 7 / 10 on s2, d7 / d8 X on an output on s3). Dynamatic: dynedge38_u8 tasks 1 / 4 / 7 / 10 (image nextpnr
6e5d224472232d5d, negctl FAIL, flip ok each); its x4 from dynedge38_u4s.
- **Ours x8 / x4**: at ship 0.879 (-12.1 %; per seed -8.9 .. -14.9; predicted -10 .. +5), at the edge 0.897 (-10.3 %;
  -4.6 .. -14.1).
- **Dynamatic x8 / x4**: 1.375 (1.335-1.429; predicted 1.14, 0.97-1.31): its clock x1.93-2.07 for 0.691x the cycles.
- **Ratio (ratio of seed means, as table_v30s)**: form-matched (both x8) **1.018** (per seed 0.973-1.070); against
  Dynamatic's faster form (its x4) **1.400** (1.315-1.448); v30 1.560. Countloop is under 1.5x in both columns.
- Does NOT show: silicon (no board item yet); the flow choosing x8 by itself (suite_x4.sh's forms loop has no u8 form yet:
  that is the step after the other three kernels).

## u8b: x8 on the five other headline kernels with an x4 form (2026-12-18, research job 33458671) -- PREDICTION before any build
- Fixtures: fe8.sh on the 8 other kernels with a cloud/fixtures/frontend_u4 form. x8 differs from x4 on horner (x4 199 ->
  x8 223 MLIR ops), iterative_sqrt (229 -> 441), lfsrfind (207 -> 375), nested (301 -> 333), twoloops (339 -> 381) and
  xorshift (178 -> 214); brhash and nest3's x8 output is byte-identical to their x4 (no x8 form). nested is not a headline
  kernel and has no v29 control row: fixture and memo row kept, not run. Memo rows "none ... unroll8" in cache_v11.tsv.
- Body u8b_v30.sh (u8_v30.sh with the 5 x 4 task list), control control_u8b.txt (v29's comp arm: x4 on 16, x2 on 4 routes).
- **PREDICTION** (lat_call_sum_ns at ship, x8 / control; model call ~ N (O / n + c), calibrated on countloop's -12.1 %):
  - xorshift (wire-bound, a short chain per copy, like countloop): -12 .. -3 % (central -7);
  - lfsrfind (x4 paid -25 % over x2 on s2-4; s1 ships x2): -18 .. +2 % (central -9; s1 against x2 larger);
  - twoloops (two loops, each a short body): -12 .. +3 % (central -5);
  - horner (x8 adds only 24 ops: a short trip count; each copy a DSP multiply-add, chain-heavy): -10 .. +5 % (central -3);
  - iterative_sqrt (x8 nearly doubles the body; x4 paid only on s1 / s3): -8 .. +8 % (central 0).
  - Every route builds and PASSES 4 / 4 draws rule-clean, EQUIVALENT. If >= 3 of 5 kernels gain on >= 3 seeds, suite_x4.sh
    gets a u8 form (tried by measurement after x4, as x4 and p8 are) in the next flow version.
- **OUTCOME (2026-12-20, journal 13:46): the rule FAILS.** iterative_sqrt x8 BUILD-FAILED on s1 (local: nextpnr's DSP48E1
  legaliser at 48 / 80) and s3 (farm, same signature), so it can gain on at most 2 seeds; horner (+3.2 / -7.2 / +2.2 % on
  s1-3) and lfsrfind (+2.0 / +30.3 % on s1-2) cannot reach 3; at most xorshift (-35.8 / -37.3 % at ship, s1 / s2) and
  twoloops (-10.1 %, s1) remain. Every route that built PASSED 4 / 4 rule-clean EQUIVALENT. Remaining u8b tasks run on
  the farm (u8b_v30, filed 12-20) as data, not as a decision.

## u8b on Dynamatic's side: the same x8 input (2026-12-19, research job 33458671) -- PREDICTION before staging or any run
- Why now: xorshift x8 gained -35.8 / -37.3 % at ship on s1 / s2 (u8b tasks 5 / 10), so its form-matched pair needs Dynamatic
  built from the same x8 fixture (PROGRAM 12-03 20:30). Dynamatic's xorshift today is dynedge38_u4s (the x4 input): 550 cycles
  over the 19 calls, edges 11845 / 10685 / 11155 / 10940 ps.
- Plan: front_same.sh on the five u8b x8 fixtures (export only; cheap) into $SHARED/dyn38/front_u8b, manifest
  front_u8b_manifest.sha256; body dynedge38_u8b.sh (= dynedge38_u8.sh with that export, manifest and task list
  k_dynu8b.txt); xorshift s1-4 queued locally first; the other four only if our x8 ships on them.
- **PREDICTION (xorshift, Dynamatic at its GLS edge, x8 / x4 on the same seed):** on-merges buffering leaves the body one
  combinational stage, as at x4. xorshift's body is GF(2)-linear, so eight chained copies flatten to an XOR tree one or two
  LUT levels deeper than four (our own P rose only x1.07): clock x1.05-1.25 (central 1.12). Cycles: the trips halve, the
  call's fixed cycles stay: x0.55-0.62 (central 0.58). Call time x8 / x4: 0.58-0.78 (central 0.65), i.e. Dynamatic gains
  about as much as we do, and the form-matched xorshift ratio stays near v30's 1.165 (0.95-1.35), while against Dynamatic's
  x4 (its faster form if this prediction fails on the slow side) ours x8 would be ~0.75. Every task EDGE, negctl FAIL, flip ok.

## u8m: x8 tried by measurement (a flow v31 candidate) -- PROPOSAL and PREDICTION (2026-12-20 15:11 UTC, research job 33829571; commit 552d88a10d)
Written after the u8b rule failed and before these land: xorshift s3 / s4 x8 (u8b 15 / 20, local), twoloops s2-4, horner s4,
iterative_sqrt s4 (u8b_v30, farm), quadrec s4 x8 (u8 15, local; the farm's TIMED OUT at 12 h), our edges on varshift s3 / s4
and quadrec s2 / s3 (u8edge_u8f / u8fm, farm) and xorshift s3 / s4, quadrec s4 (local), Dynamatic's x8 edges on quadrec
s2-4, varshift s3 / s4, xorshift s3 and twoloops (local).
- **The proposal.** suite_x4.sh's forms loop gains u8 (cloud/fixtures/frontend_u8: step 4d at FE_UNROLL_N=8), tried after
  x4 the way x4 and p8 are: shipped only if it PASSES, is rule-clean where the route shipping so far is, and has a strictly
  smaller lat_call_sum_ns. Nothing names a kernel. The u8b rule asked whether x8 pays broadly; it does not (lfsrfind loses
  on every seed, iterative_sqrt fails placement on 2 of 4). By measurement it only needs to pay somewhere and to fit the
  time: those are the two things this tests.
- **Time is the cost to bound.** x8 tasks ran 1-10 h on the farm (varshift 5.7-9.9 h, quadrec 7.5-9.3 h and one TIMEOUT at
  12 h, fold64 never finishes: PNR-TIMEOUT at 6 h on s1, TIMEOUT at 12 h on s2-4). x2 + x4 + x8 in one farm task does not
  fit 720 min on varshift / quadrec / fold64, so a v31 suite request runs one (kernel, seed, form) per task and the
  assembly applies suite_x4.sh's rule to the per-form lines (the routes are the same: the farm and this node give the
  same route for a seed, 5 / 5 checked on 12-20). A form that ends PNR-TIMEOUT / TIMEOUT / BUILD-FAILED does not ship.
- **PREDICTION, at ship (x8 / v29's control, lat_call_sum_ns):** xorshift s3 / s4 -28 .. -40 %; twoloops s2-4 -14 .. +4 %
  (x8 ships on 2 of the 3); horner s4 -6 .. +6 %; iterative_sqrt s4 BUILD-FAILED or -4 .. +4 %; quadrec s4 -1 .. -9 %. Every
  route that builds PASSES 4 / 4 rule-clean EQUIVALENT.
- **PREDICTION, at the GLS edge (ours x8 / our x4 edge of v30):** varshift s3 / s4 -6 .. -18 %; quadrec s2 / s3 -2 .. -11 %;
  xorshift s3 / s4 -28 .. -38 %; each lat_edge / lat_ship 0.90-0.98.
- **PREDICTION, Dynamatic x8 / its x4 (edge call time):** quadrec s2-4 1.25-1.42 (s1 1.329); varshift s3 / s4 1.28-1.42 (s1 / s2
  1.370 / 1.328); xorshift s3 0.90-1.06 (s1 / s2 / s4 0.916 / 1.042 / 1.016); twoloops 0.95-1.25 (its cycles x0.81, its clock
  up by more than ours, as on every kernel so far).
- **PREDICTION, headline (form-matched, both at the edge, table_v30s's method):** countloop 1.018 (known), varshift
  1.05-1.25, quadrec 1.08-1.30, xorshift 0.74-0.88; v30 geomean 0.829 -> 0.78-0.81; kernels above 1.5x 4 -> 1 (fold64,
  which x8 cannot build in the time). Against Dynamatic's faster form (its x4 on every kernel above, except xorshift s1):
  countloop 1.400, varshift 1.40-1.65, quadrec 1.45-1.62, i.e. most of the ratio's move is Dynamatic's x8 slowing down,
  which the headline names as such (PROGRAM 12-03 20:30: a rewrite that helps us more than a clock does).
- **Rule (adopt as flow v31 if all hold):** (1) every x8 route that would ship PASSES 4 / 4 rule-clean EQUIVALENT; (2) on
  every (kernel, seed) where x8 would ship and both edges exist, our x8 edge < our x4 edge on at least 80 % of them (so a
  ship gain that is not an edge gain is the exception); (3) the form-matched headline drops at least 3 % (0.829 -> <= 0.804)
  with every x8-shipping kernel's Dynamatic side on the same x8 input. If (2) or (3) fails, the u8 form stays out and the
  data stays as a finding. What it will not show: silicon (no x8 board item yet), and whether a faster x8 compile changes
  the cost side.

## Resume gap: three resumed Dynamatic x8 edges are verified (2026-12-21 22:32 UTC, research job 33829571)
- Found by the edge-search replay (research/data/speed/search/): 8acc13adfc's DYN38_RESUME=1 kept every saved row and
  re-entered the refinement loop with edge_of() over them, a half-finished iteration's included. The window it
  re-derived was narrower, so runs of the interrupted window were never made. dynedge38_u8r/8 (varshift s3), u8rr/6
  (quadrec s2), u8rt/9 (quadrec s3) lack 17 / 18 / 5 of the uninterrupted search's runs (META 1 / 2 at or above the
  recorded EDGE). Each recorded EDGE is right if all of them pass and too LOW if one fails; never too high.
- Fix: research/tools/dyn38c/edge38_cache.patch (header there), applied by dynedge38_u8.sh and validation/vdyn.sh
  after the tree-id check, only when DYN38_RESUME=1. The saved rows are a cache and the search replays from the ladder.
  Optional seeding: DYN38_SEED_ROWS + DYN38_SEED_STA, used only if the rebuilt route's five STA columns are equal.
- Tests (local, /tmp/bot/scratch/e38, not kept):
  - Stub harness: the real edge38.sh with sweep38.sh / judge38.py / dyn_sta.py replaced by a deterministic verdict table
    (a META-0 threshold, META 1 / 2 offsets, 4 % sporadic failures above it, 25 % passes in a 400 ps band below it).
  - Without resume, the patched script equals 8acc13adfc's on 8 / 8 tables (same sweep.tsv byte for byte, same edge.txt).
  - Resumed from the first k rows of the uninterrupted run, and also killed twice more: equal to the uninterrupted run
    on **62 / 62 kill points** over 9 tables (61 / 61 after 3 starts; one 3-start case unfinished at the 30-min
    limit), in run set and edge.txt row. **8acc13adfc's resume differs on 35 / 62**, so the control can fail.
  - Real (fibcall s1 x2, a local Dynamatic build whose sweep had stopped mid-window at 30 rows):
    - resumed: 39 rows asked for, 30 from the cache, 9 run; run set, rows and edge.txt row (but sim wall) equal to the
      uninterrupted reference's (EDGE 6880, FIRST_FAIL 6855, 39 runs).
    - Seeded from the reference's sweep_sorted.tsv: 0 runs; the flip rerun equals its row; edge.txt row equal.
    - A seed with one STA column 0.1 ps off: refused, 0 runs.
- Verification: request dynedge38_u8v (tasks 6, 8, 9), seeded from dyn_farm/u8_K_sS; J = 8 as recorded. Its result
  replaces those three dyn_farm rows (the old ones stay in git history).
- **Result (2026-12-22 04:4x UTC): all three recorded EDGEs stand.** dynedge38_u8v tasks 6 / 8 / 9 (nextpnr
  6e5d224472232d5d; seeds accepted, so each rebuilt route's five STA columns equal the earlier ones; fasm_audit PASS,
  EQUIVALENT, ANNOTATE_DONE with 0 SDF warnings) ran the missing runs, every one PASS: quadrec s2 EDGE 21385 / FIRST_FAIL
  21360 (runs 40 -> 58), varshift s3 23905 / 23880 (54 -> 71), quadrec s3 21620 / 21595 (47 -> 52; its one pass below
  FIRST_FAIL in the resumed row is gone). The .bit md5s differ from the earlier rows' (the bitstream file, not the
  route: the STA columns and every edge row field but runs / sim wall are equal). dyn_farm/u8_quadrec_s2,
  u8_varshift_s3, u8_quadrec_s3 now hold these rows. The u8m verdict still waits for dynedge38_u8ru / u4bc.
- **dynedge38_u8ru (2026-12-22 10:32 UTC): Dynamatic quadrec s4 x8 OK, EDGE 21830 / FIRST_FAIL 21805, exactly the
  replay's PREDICTION** (third start, under edge38_cache.patch; nextpnr 6e5d224472232d5d; negctl FAIL, flip ok, 112 runs,
  8 h wall). dyn_farm/u8_quadrec_s4 holds the row. The u8m verdict now waits for dynedge38_u4bc and for our own quadrec s4
  x8 edge. That edge is a local task: rungs d7 / d8 have been in vvp for 11.75 h at 10:4x UTC, while the earlier rungs took
  ~2 h each, so they are probably HANGs running to their batch limits. The task's 24 h timeout falls at ~15:40 UTC.
  [CORRECTED 2026-12-22 15:2x: the task started 2026-12-21T10:43:07Z, so its 24 h limit killed it at 10:43 UTC on 12-22,
  not ~15:40. See the u8m RESULT below.]
- **dynedge38_u4bc (2026-12-22 12:36 UTC): Dynamatic fold64 x4 s2 / s3 / s4 all OK** (nextpnr 6e5d224472232d5d; negctl
  FAIL, flip ok; 107 / 121 / 209 runs, 7.8 / 6.8 / 10.5 h). EDGE / FIRST_FAIL 20095 / 20070, 17680 / 17655, 16990 / 16965 ps.
  Every task says resume=route-differs: the farm's rebuild did not have the local runner's fasm / sdf md5, so each
  search started over, which is the safe path. So the replay PREDICTION (19970 / 17580 / 16965) was made on another
  route and is not tested by these rows; all three edges are at or above it.
  [CORRECTED 2026-12-22 15:4x, helper dynroute (research/data/dynsame/dynroute/REPORT.md):
  - The farm rebuilt the SAME routes. fasm is identical, the sdf is identical once the build directory in yosys's
    compare-cell names is replaced, and sta.txt is byte-identical to the farm's for all three seeds.
  - So the replay PREDICTION was made on these routes and is TESTED, not contradicted: 20095 / 17680 / 16990 against
    19970 / 17580 / 16965, each at or above it, as a resume gap can only make an edge too low.] Why the local and farm Dynamatic
  rebuilds differ was not chased. assemble_v29.sh now also collects results/dynedge38_u4bc, and the v29 / v30 tables
  were re-assembled: fold64 4 / 4 routes, table_v30s 1.670 (1.478-1.855; was 1.626 on s1 alone), geomean 0.829 -> 0.830;
  table_v30best fold64 1.744, 0.840 -> 0.841. The u8m verdict now waits only for our local quadrec s4 x8 edge.

## u8m RESULT (2026-12-22 15:1x UTC): ALL THREE RULES HOLD -> the x8 form is ADOPTED for the next flow version (CORRECTED 23:4x: most of the headline's move is Dynamatic's x8 slowing down)

**CORRECTION (2026-12-22 23:4x UTC; afpga session 23:16 item 3, re-derived by helper x8land from table_v30s.txt and
table_u8ms.txt, the "at edge" columns of the 37 kernels).** The 0.830 -> 0.782 drop below is mostly NOT our speed-up:
- Geomean over the 37, u8m / v30: **ours x0.981, Dynamatic form-matched x1.041** (their quotient is the headline's
  x0.942). About two thirds of the move (in log terms) is Dynamatic getting slower on the x8 input it was given.
- Only 7 kernels moved (countloop, horner, iterative_sqrt, quadrec, twoloops, varshift, xorshift). On them, ours x0.902
  and Dynamatic x1.234. Per kernel, ours / Dynamatic: countloop 0.897 / 1.375, horner 0.963 / 1.023, iterative_sqrt
  1.024 / 1.058, quadrec 0.951 / 1.329, twoloops 0.919 / 1.550, varshift 0.927 / 1.439, xorshift 0.676 / 0.988.
- Rule (3) cannot tell the two apart, and its threshold (<= 0.804) was written on 12-20 with Dynamatic's countloop x8 row
  already known ("countloop 1.018 (known)" in the PREDICTION above). The proposal said most of the ratio's move would
  be Dynamatic's x8 slowing down; the RESULT did not say how much.
- **What stands:** x8 is kept. Rules (1) and (2) are about OUR side only and hold: every shipping x8 route PASSES 4/4
  rule-clean EQUIVALENT, and our x8 edge beats our x4 edge on 22 of 23 shipping pairs.
- **What changes:** a flow version's progress is reported on OURS ALONE (ours new / ours old, same kernels and seeds).
  The ratio to Dynamatic is a separate figure, with Dynamatic on its own best form (afpga 23:16 item 3: the same menu
  of forms, including its rolled C, each side's best by its own static time). Under the owner's 22:38 method that ratio
  is static on both sides; the edge figures here stay as records.
- Not re-derived here: the static (22:38) version of these two numbers; the 0.825 "against Dynamatic's faster form" row
  below picks Dynamatic's form per (kernel, seed) on the same vectors (in-sample, item 3).

The last missing row was our quadrec s4 x8 edge (edge_local/quadrec_s4/, STOPPED.txt):
- The local edge_task hit its 24 h limit at 10:43 UTC with d7 / d8 unfinished. Their vvp logs hold HANG batches, so
  d7 is the first failure.
- qfinish.sh judged d6 at META 1 and 2 as judge() would (same margin_gate.sh at e4d77653bd, TBATCH 36384, meas).
  Both PASS 10/10, 512 cycles, EQUIVALENT.
- So EDGE d6, lat 2472 against ship 2676 (0.9238). Our x4 edge there is 2664.
research/tools/headline38/assemble_u8m.sh, rerun 15:13:38Z (u8m_rule.txt, table_u8ms.txt, table_u8mbest.txt):
- **Rule (1) holds.** x8 ships on 23 (kernel, seed), each PASS 4/4 rule-clean EQUIVALENT. It does not ship on:
  - fold64 (no result / FLOW-FAILED: x8 does not fit the time);
  - horner s1 / s3 (slower);
  - iterative_sqrt s1 / s3 (BUILD-FAILED) and s4 (FAIL: the start-up X class, journal 12-22 03:08);
  - lfsrfind s1-s4 (slower).
- **Rule (2) holds:** our x8 edge < our x4 edge on 22 of 23 shipping pairs (96 %; need >= 80 %). The exception is
  iterative_sqrt s2, 3732 against 3396.
- **Rule (3) holds:** form-matched, both at the GLS edge, **0.782** (need <= 0.804; v30 0.830 since fold64's 4/4 rows).
  The prediction was 0.78-0.81. Against Dynamatic's faster form (not the headline): 0.825 (v30best 0.841).
  Kernels above 1.5x at the edge: 4 -> 1. v30 has countloop, fold64, quadrec and varshift; u8m has fold64 only, as
  predicted.
- The table is PARTIAL by ONE row, our digitsum s1 (MISSING). v30 lacks the same row: that edge ran out of time; it
  is not an x8 row. Dynamatic: 0 rows missing.
- quadrec form-matched 1.174 (4/4 routes; predicted 1.08-1.30). xorshift 0.797 (predicted 0.74-0.88). varshift and
  countloop are in table_u8ms.txt.
- **What adoption means:**
  - suite_x4.sh's forms loop gains u8 (cloud/fixtures/frontend_u8 from step 4d at FE_UNROLL_N=8), tried after x4 by
    measurement, as x4 / p8 are.
  - x2 + x4 + x8 do not fit one 720-min task on varshift / quadrec / fold64. So the suite request runs one (kernel,
    seed, form) per task, and the assembly applies suite_x4.sh's rule to the per-form lines (this README's proposal).
  - That landing is flow work for the next version (the v32 layout, helper retime); it is not done here.
- **Not shown:**
  - Silicon: no x8 board item yet.
  - The compile cost: x8 builds take 1-10 h a task, and fold64 never fits.
  - iterative_sqrt s2's x8 edge is slower than its x4 edge (rule 2's one exception), although x8 ships there.
  - Whether ifconv (adopted) changes any frontend_u8 fixture (to be checked at the landing).
