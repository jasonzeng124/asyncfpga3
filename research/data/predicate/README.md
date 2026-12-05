# The predicated form as a frontend transform (PROGRAM, owner 2026-12-04 16:00 UTC, item 2, second half)

Item 2 asked for the predicated form on the single-loop testbed first, then: "If it pays, it becomes a frontend
transform for data-dependent innermost loops, adopted by A/B." The testbed paid (research/data/unroll_collatz/: collatz
13.78 -> 9.89 (x2) / 8.01 (x4) ns per iteration, per call 23169 -> 16983 / 14295, 4 seeds each, every call right).
This directory is the transform and its A/B.

## The transform: bdc/fe_predicate.py, frontend step 4e (in `predicate.patch`, with step 4d's counted_only.patch)

- **Which loops:** innermost, one basic block, an exit test SCEV cannot count (the loops counted_only keeps rolled),
  and a body of pure integer operations (add sub mul shl lshr ashr and or xor icmp select zext sext trunc). A load,
  store, call or divider leaves the loop alone: a copy on a discarded path must have no effect and no fault.
- **The form, K = 4:**
  - Copies 2..K of the body are chained on the previous copy's raw back-edge values. There is no mux between the
    bodies: a copy after the exit computes garbage nobody selects.
  - Guards: go_1 = continue_1; go_k = go_{k-1} ? continue_k : false.
  - Every handed-on value is held at the copy where the source loop stopped: H_k(V) = go_{k-1} ? V_k : H_{k-1}(V).
  - One branch per trip on go_K. The phis and the uses after the loop read H_K.
  - The selects are LLVM's poison-safe form. The critical path is K bodies plus one select; the guards hang off it.
  - The owner's hand form puts a mux in each step (n2 = d1 ? n1 : step(n1)). This one holds instead, which is the
    same result and is exact for any exit test, including one that reads a phi (while_loop_3).
- **Coverage on the suite:** every data-dependent innermost loop of the 9 kernels counted_only keeps rolled, none
  refused. That is 15 loops: collatz, collatz64, ipow, sqrtsub, while_loop_3, iterative_division, gcd (4 loops), isprime
  (its 2 inner loops) and branchloop (its inner loop). The outer loops of isprime and branchloop are not innermost.
- **const_split (research/tools/unrw/const_split.py, the unrw helper's, unchanged):**
  - One block now holds 4 copies, and Dynamatic gives a block ONE source -> fork -> constant per value. collatz x4's
    `1` has 18 readers, and the fork's next token waits for all of them. unrw found exactly that coupling on the x2
    exit-merged route's critical cycle.
  - It is applied after the frontend: each reader gets its own source -> constant. Token for token this is the same,
    since a source fires without bound.

## Checks before any build (RTL: research/tools/unrw/rtl_check.sh, zero delay, suite_one.sh's vectors, the C's values)

See rtl.txt. Both forms are checked: the frontend's x4 output, and the same after const_split.
- **Result: every fixture PASSes, at x4 and at x4 + const_split.** collatz 17/17, collatz64 18/18, gcd 8/8, ipow 17/17,
  isprime 18/18, iterative_division 15/15, sqrtsub 13/13, branchloop 14/14, while_loop_3 7/7 (arrays).
- **The negative control FAILS:** collatz 4/17.
- bdc compiles all 9 arm fixtures under v18's export line (auto.py + emit.py, as suite_one.sh does).
- while_loop_3 runs without BDC_MEM_FASTFALL: rtl_bench.sh has no bd_mem_ff model. Its default fixture fails the
  same way with it (unrw's note).
- Negative control: fe_predicate with the hold removed (H_k = V_k: the trip exits at the right time but hands on copy
  4's values). On collatz it must FAIL.

## The A/B: suite13t_s5a_v18pr (research/cluster/requests/), fixture substitution on flow v18

- **Arm:** flow v18 exactly (the v18_1b body: a18, the task patches, the same export line), with each kernel's fixture
  replaced by fixtures/K/handshake_transformed.mlir. That file is the patched frontend at K = 4, then const_split.
- **Kernels and seeds:** the 9 kernels at seeds 1-4, 36 tasks, own state dir.
- **Proved-rewrite memo:** cache_pr.tsv is cache_v11.tsv plus one `none` row per new fixture, since formal has not seen
  them. The control's collatz and collatz64 ran with eq2_pass (proved). The arm has no rewrite. That confound works
  against the arm.
- **Control:** v18's own results for the same (kernel, seed), from parts 1a-4b. Compare call latency
  (lat_call_sum_ns), not P: P of an unrolled route is per trip.
- No flow code changes in the branch. The transform lands as a frontend step only if this A/B adopts it.

## PREDICTION (written before any route of these fixtures; the commit's time is the claim)

Evidence before this:
- (a) The single-loop testbed: x4 is -38 % per call. One stage holds all the loop logic there, so the chain grows
  and the handshake floor does not.
- (b) unrw's exit merge at x2 in this flow (v15u2cs: exit merge + const_split + the eq2 edit). collatz was level with
  rolled v15: a call sum of 24974 against about 24700, and +13.6 % against v18's 21984, a different flow.
  - So in bdc's emission, the second copy cost about as much as a whole rolled trip, unlike the testbed. The likely
    cause: the merged body is not one stage. bdc's fusion splits it, and the sizer prices each piece with its own
    handshake.
- (c) v15u2's plain unroll x2 (an exit test in every copy) still gained on the simpler bodies: ipow -22.8 %, branchloop
  -19.1, sqrtsub -12, while_loop_3 -10. It lost on collatz +23.5 and collatz64 +14.7.

Per kernel (call sum against v18, mean of the per-seed ratios; ranges are where I expect the mean):

| kernel | predicted | why |
|---|---|---|
| collatz | +3 % (-10 .. +15) | (b): x2 gave nothing here; x4 lengthens the chain further, and the arm also loses eq2_pass |
| collatz64 | +3 % (-10 .. +15) | the same, 64-bit adders |
| ipow | -25 % (-10 .. -40) | (c) gained at x2 with a test per copy; most of its calls fit in 1-2 trips at x4 |
| sqrtsub | -25 % (-10 .. -40) | one subtract and one compare per copy; about sqrt(n) iterations |
| iterative_division | -25 % (-10 .. -40) | the same shape as sqrtsub |
| while_loop_3 | -20 % (-5 .. -35) | the i chain is +1s; each copy's multiply is off the chain |
| gcd | -15 % (0 .. -30) | 4 predicated loops, short trip counts in its 8 calls |
| isprime | -15 % (0 .. -30) | the inner long-division loops only; the outer loop is untouched |
| branchloop | 0 % (-10 .. +10) | only the inner loop (0-2 iterations mostly) is predicated |

- **Geomean over the 9:** -14 % (range -5 .. -25 %).
- **PASS:** every arm task PASSes rule-clean, as its control did. The memory kernel while_loop_3 keeps its arrays
  right.
- **Area:** LUTs up 1.5-3x on the predicated loops (gcd's kernel goes from 65 to 167 instructions).
- **Wall:** the arm takes 1.2-2x its control's task time on gcd and isprime, the risk of a TIMEOUT there.
- **Decision rule (fixed now):**
  - Adopt step 4e (K = 4) plus const_split if the geomean is <= -5 % and no kernel's mean is worse than +10 %.
  - If the geomean pays but some kernel is worse than +10 %, it is not adopted as is. There is no per-kernel switch: a
    fix is just fixed. The lead then becomes why bdc splits the predicated body (b), against the testbed's one stage
    (a).

## RESULT (suite13t_s5a_v18pr, 34 of 36 pairs (complete 2026-12-05 09:45 UTC); nextpnr npnr_a18 8eb763d9512916cd; control: v18's own (kernel, seed))

Every arm task that ended with a route PASSed rule-clean (draws 4/4, EQUIVALENT, ffmux-clean). Call latency
(lat_call_sum_ns) arm / control, per seed, and the kernel's mean:

| kernel | predicted | measured mean | per seed (s1..s4) | LUTs arm / control | task wall arm / control |
|---|---|---|---|---|---|
| collatz | +3 % | **-31.0 %** | 0.697 0.688 0.672 0.705 | x2.15 | 0.97 0.86 1.14 0.61 |
| collatz64 | +3 % | **-27.9 %** | 0.781 0.691 0.705 0.706 | x2.36 | 1.93 2.01 1.42 1.16 |
| ipow | -25 % | -17.3 % | 0.836 0.858 0.810 0.804 | x2.42 | 3.13 3.27 8.38 3.94 |
| sqrtsub | -25 % | -36.8 % | 0.623 0.628 0.630 0.647 | x2.48 | 1.69 2.77 0.97 1.56 |
| iterative_division | -25 % | -39.5 % | 0.584 0.594 0.618 0.623 | x1.38 | 0.61 1.53 0.59 0.79 |
| while_loop_3 | -20 % | -16.5 % (n=4) | 0.834* 0.845 0.839 0.824 | x2.61 | 1.41 2.33 0.66 |
| gcd | -15 % | -21.2 % (n=4) | 0.784, 0.803, 0.780*, 0.784 | x1.51 | 6.19 1.20 4.50 |
| isprime | -15 % | **-35.4 %** (n=4) | 0.627*, 0.654, 0.660, 0.644 | x1.76 | 2.04 2.59 2.35 |
| branchloop | 0 % | +0.8 % | 1.065 0.960 0.981 1.026 | x1.26 | 1.31 2.15 1.34 1.33 |

- \* = on flow v20 itself (suite13t_s5a_v20pr_r, 2026-12-05, from scratch, state_v20): the three arm tasks v18pr lost (gcd s3,
  isprime s1 PNR-TIMEOUT on v18's rule; while_loop_3 s1 FLOW-FAILED before starting) all PASS rule-clean inside 720 min
  (gcd s3 343 min, isprime s1 212, while_loop_3 s1 54); predicted 0.79 / 0.65 / 0.84, measured 0.780 / 0.627 / 0.834. With
  them every (kernel, seed) of the 9 has a route: **geomean -25.9 %** over the 9 at n = 4 each.
- **Geomean over the 9: -25.8 %** (-25.7 % at 32 pairs; predicted -14 %, range -5 .. -25: just past the range's good end). No kernel's mean
  is worse than +10 % (the worst is branchloop, +0.8 %). **The decision rule says adopt.** The last two tasks (gcd s1
  0.784, isprime s2 0.654, both PASS rule-clean; walls x6.2 / x2.0 of v18's) did not change it.
- **Against the prediction:** six kernels inside their ranges. collatz and collatz64 are far outside, on the good side:
  I predicted no gain from (b), the exit-merged x2 on bdc's emission, and the predicated x4 + const_split gained ~30 %.
  So (b)'s cost did not carry over to this form. Why is not measured. isprime gained more than its range.
- **Not as predicted:**
  - PASS: two arm tasks hit PNR-TIMEOUT (gcd s3, isprime s1; 6 h of nextpnr, the in-place sizer's rule on a 1.5-1.8x
    bigger kernel: the same failure the rule patches fixed on v18's isprime s3). while_loop_3 s1 FAILED on the farm in
    5 s with an empty log, before the flow started.
  - Wall: ipow x3.1-8.4, not predicted. gcd / isprime x1.2-6.2, against the predicted 1.2-2.
  - LUTs x1.26-2.61 against 1.5-3 (branchloop below).
- **Landed as flow v20** (bdc/frontend.sh step 4e + step 9; see below). The frontend with both steps, run on all 111
  fixture kernels: the 9 come out byte for byte as fixtures/K (all six comp/*.mlir; their memo rows' md5 match), and
  100 others as their committed fixture. sum3 and test_memory_12 (not suite kernels) differ from their committed
  fixtures, and HEAD's own frontend gives the same output as the patched one there, so that mismatch is older than this
  change.

## Reproduce
- Transform: on a checkout, `git apply research/data/unroll/counted_only.patch research/data/predicate/predicate.patch`
  (sha256 5bece3275c72c6cb; it adds bdc/fe_predicate.py and frontend.sh step 4e, PRED_K=4), link dynamatic/, then
  `bdc/frontend.sh K` for each of the 9 kernels.
- Fixtures: `python3 research/tools/unrw/const_split.py build/frontend/K/comp/handshake_transformed.mlir OUT`. The
  other comp/*.mlir are the frontend's own.
- RTL: `research/tools/unrw/rtl_check.sh K MLIR WORK`. For while_loop_3, the same script with BDC_MEM_FASTFALL taken out
  of its export line.
- Negative control: the same with fe_predicate.py's `held[v] = h` replaced by `held[v] = val[c][v]`.
