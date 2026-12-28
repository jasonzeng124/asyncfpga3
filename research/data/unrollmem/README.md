# unrollmem: fe_unroll's memory refusal dropped where the tree (or the bank) takes the copies (PROGRAM, owner 2026-12-06 03:50 UTC)

The owner's item, after the arbiter tree (research/data/tree): "Then drop fe_unroll's memory refusal where the tree takes the
extra accessors, and A/B the kernels that change (prediction first). Measure what each tree level adds to an access; a
deeper tree on a hot port can cost more than the unroll saves, and the A/B decides." Started 2026-12-06.

## The change (opt-in: FE_UNROLL_MEMOK=1)

- bdc/fe_unroll.py: with the knob, the counted-loop unroller (frontend step 4d, x2) no longer refuses a loop whose copies
  add loads or stores. The knob was added for the bank testbed (research/data/bank).
- bdc/frontend.sh: with the knob, a kernel whose unrolled form has an LSQ (`= lsq[` in handshake_transformed.mlir; bdc
  lowers none) is made again from the start with the knob unset. So a kernel's output is either its unrolled form with no
  LSQ, or exactly what it is without the knob. Unset: nothing new runs.
- Checked (repro.sh, repro.txt): HEAD's frontend.sh with the knob, each kernel in a fresh tree, reproduces every fixture
  here byte for byte (21 of 21). The 4 kernels that get an LSQ when unrolled (fill, test_memory_1, test_memory_2,
  test_memory_10) fall back and come out byte-identical to cloud/fixtures/frontend.

## Which kernels change (census.txt, census_emit.txt; all 112 frontend fixtures, 2026-12-06)

The knob changes 65 fixtures:
- **25 emit both ways.** 21 are suite kernels, here in fixtures/ (md5.txt). matrix and sum3 are not suite kernels
  (matrix fails the RTL harness rolled too, so it is a harness problem, not the unroll; sum3 has no vectors).
  test_memory_12 and test_memory_18 first compiled today (tree_cov builds their rolled form) and are not in this A/B.
- **4 get an LSQ when unrolled** and fall back: fill, test_memory_1, test_memory_2, test_memory_10.
- **36 are refused both ways** (an LSQ or another refusal already rolled).

What the copies' accessors become (bdc's port per controller; the last number counts the bench's host slot):
- **The tree (14 suite kernels).**
  - binary_search and share_test_1: 4 loads, a two-level tree.
  - if_loop_1 / 2, iir, spmv: 3 accessors.
  - dot2, gather, memsum: a port that had no arbiter (one load) gets 3: the two copies and the remainder loop's.
  - fir, sobel, stencil_2d, sumi3_mem, test_bitint, test_flatten_array: two accessors on a two-slot port.
- **The bank (6).** image_resize, mul_example, share_test_2, test_stdint, vector_rescale and video_filter had, rolled,
  one in-place load / store pair on the RAM's two ports (BDC_MEM_2PORT). Unrolled, that pair becomes load, store, load,
  store. On a tree, all four would serialize through one RAM port. BDC_MEM_BANK=1 proves the address parity split for
  all six and gives each copy its own bank, a 2PORT pair. Among the 25 unrolled fixtures, the knob changes exactly
  these six (flow emission compared with and without it).

## What a tree level costs (research/data/tree/levelcost.py)

On matrix_power (3 accessors: the two loads at depth 2), a plain build_bench route at seeds 1-4 (flow v21's BDC_ knobs,
BD_SIZES=none, nextpnr a18 8eb763d9512916cd, toolchain.sh passed; the prjxray SDF from the bitstream), one inner
arbiter adds per access:

| column | mean | range |
|---|---|---|
| FAST_MIN | 1374 ps | 1298 .. 1460 |
| SLOW_MIN | 3116 ps | 2916 .. 3334 |
| SLOW_MAX | 3874 ps | 3504 .. 4228 |

That is 2 x (request LUT + net to the parent + the parent's grant-ack net + the C-element), because the return to zero
pays the same arcs. The flow's own s1 route (tc1) gives 2810 ps SLOW_MIN, inside that range. For scale, image_resize's
load ring is 21.4 ns per iteration on v20.

## RTL (rtl/; rtl_bench.sh against the ORIGINAL C, every array, 1 run per call)

- **Tree kernels and dot2 / gather / memsum** (rtl1.sh: plain, flow v21's knobs at 0 ps, at 500 ps): all 15 PASS in all
  three modes, with no order, exclusivity or collision line.
- **The six banked** (flow v21's knobs + BDC_MEM_BANK=1, 0 and 500 ps): all PASS.
- **Negative controls.**
  - BDC_MEM_BANK_NEG=keepbit FAILS on all six (memory wrong in every batch).
  - BDC_TREE_NEG=nochain on the unrolled trees fires the order monitor on 9 kernels (image_resize, mul_example,
    share_test_1, share_test_2, test_memory_12 / 18, test_stdint, vector_rescale, video_filter). The arrays stay right:
    these are elementwise or load-only kernels, where order does not change a value. pivot and test_memory_6 in
    research/data/tree are the controls whose values change.
- Vectors: research/data/suite/vec/K.hex, or kernels/K/vec.hex where the flow uses it (dot2, gather, memsum: their first
  run read a missing file and was refused, "no expected values", not passed).

## The prediction (pred_rtl500.py, pred_rtl500.txt; written before any route)

The only predictor run is RTL call cycles at 500 ps per arc, unrolled (banked for the six) over rolled. It is crude: one
delay per arc, no routing.

**Correction, before filing.** I first subtracted the 0 ps run's cycles as "host fills" (research memory says those
dominate on memory kernels). The data say otherwise: image_resize's 0 ps cycles are 7200 on the tree, 3584 banked and
4679 unchained. The 0 ps run is mostly kernel time, so the raw 500 ps ratio is the predictor used.

Ratios:
- **Banked:** 0.50-0.52. Without the bank (the tree alone), the same five would be 0.78-1.64, and four of them slower.
- **Tree:** 0.65-0.89, except gather 1.30, memsum 1.29 and spmv 1.07.

Routed prediction, as filed:
- the banked five -35 % (-20 .. -50) call latency;
- the tree kernels geomean -12 % (0 .. -25), with gather, memsum and spmv slower (+5 .. +30 %);
- all 20 geomean -18 % (-8 .. -30).

## The A/B: suite13t_s5a_v21um_a (seeds 1-2) and _b (seeds 3-4), 40 tasks each

- **Arm:** flow v21 + the unrolled fixture (md5 checked) + BDC_MEM_BANK=1, with the memo row "none" (as every control's
  rw=none).
- **Control:** flow v20's (= v21's) route of each (kernel, seed), control_v20.txt (from research/data/suite/board/v20's
  spec sources; 83 of 84, sobel s4 still on the farm).
- **image_resize** is not refiled: its arm is suite13t_s5a_v21bk byte for byte. Its local task 1 here: seed 1 PASS 4/4
  draws rule-CLEAN, EQUIVALENT, ffmux-clean, call latency 22704 ns against v20's 40212 (-43.5 %).
- **Decision rule:**
  1. The lift lands (frontend FE_UNROLL_MEMOK=1 and BDC_MEM_BANK=1 as the flow's) if the geomean over all pairs is
     <= -10 % and no kernel's mean is worse than +5 %.
  2. Otherwise, the banked class alone, by the same rule, with image_resize's v21bk pairs included. The class is
     structural: bdc banks the unrolled controller.
  3. Any tree kernel that lost then gets a structural reason before any rule is written for it.

## Not shown yet

Any routed number for the 20, the draws, silicon; whether a deeper tree on a hot port costs more than the unroll saves (the
three slower predictions are where to look).

## A structural criterion, and a prediction for the tasks still out (written 2026-12-06 14:23 UTC, 50 of 80 tasks in)

The decision rule's part (2) asks for a structural reason for the tree kernels that lost. ports.txt gives each memory
controller's kernel accessors, rolled -> unrolled (`%addressResult` operands in each mem_controller), from
cloud/fixtures/frontend and fixtures/ here. On the 50 tasks back (36 pairs at 13:30, all PASS rule-clean):
- **at most 2 accessors on every unbanked controller** (fir, stencil_2d, sumi3_mem, test_bitint, test_flatten_array:
  each 1 -> 2): faster on every seed, -17.7 .. -29.9 % per kernel;
- **banked** (mul_example, share_test_2, test_stdint, vector_rescale: 2 -> 4, both pairs banked): faster on every seed,
  -36 .. -47 %;
- **a single-load port that becomes a 3-way tree** (dot2, gather, memsum: 1 -> 3, the copies and the remainder;
  if_loop_1 / 2: 1 -> 3): slower on every seed, +7 .. +53 %.

  A tree level costs 3.1 ns per access, paid on the way up and on the way down (research/data/tree). The copies still
  share one RAM port, so the unroll buys no memory parallelism to pay for it.
- **2 -> 4 unbanked** (binary_search, share_test_1, a two-level tree) and spmv (1 -> 3 on three controllers): within
  +-10 %, mixed.

**Criterion C:** fe_unroll lifts its memory refusal for a loop only if every controller the unrolled loop reaches is
either banked by bdc or has at most 2 kernel accessors. That is, the unroll may add one arbiter level, never a tree.

**PREDICTION for the 30 tasks not yet in** (written before their results; each against its v20 control):
- C-included, each FASTER: fir s3 / s4, stencil_2d s3 / s4, sumi3_mem s3, test_flatten_array s4, sobel s1-4 (every
  controller <= 2), share_test_2 s3 / s4, vector_rescale s3 / s4, video_filter s1-4 (banked);
- C-excluded, 1 -> 3, each SLOWER: if_loop_1 s3 / s4, if_loop_2 s3 / s4;
- not predicted: iir s1-4 (1 -> 2 and 2 -> 3), spmv s4, binary_search s4, share_test_1 s3 / s4.

If every predicted sign holds, C is the rule for the next flow version's A/B. A sign that fails is reported, and C
does not land.

## RESULT (suite13t_s5a_v21um_a / _b, 78 of 80 pairs; 2026-12-06 18:3x UTC): rule (1) NOT met, rule (2) MET; criterion C's predicted signs 20 / 20

- **The parts:** um_a ran at 90bc0329a0, um_b at 4983081b16. um_b comes after the storegen / bank adoption, whose
  flow-mode emission with BDC_MEM_BANK=1 + BDC_MEM_2PORT is byte-identical (research/data/storegen/adopt.txt).
- **Farm failures:** um_b tasks 20-23 (if_loop_1 s4, if_loop_2 s3 / s4, iir s3) failed on the farm in 8 s. They were
  rerun locally in worktrees at 4983081b16 (results_local/b20-b23).
- **Still running:** sobel s3 / s4 (um_b 29 / 30).
- **Quality:** every route PASS, draws 4/4 rule-CLEAN, EQUIVALENT.
- **The table:** um_check.py prints call latency against v20's route of the same (kernel, seed) (control_v20.txt) and
  checks each prediction:

```
binary_search        s1 -2.5 s2 -9.0 s3 -1.7 s4 -6.3  mean -4.9
dot2                 s1 +6.3 s2 +7.8 s3 +10.3 s4 +13.1  mean +9.4
fir                  s1 -30.8 s2 -29.1 s3 -26.9 s4 -35.0  mean -30.4
gather               s1 +36.4 s2 +33.2 s3 +34.6 s4 +32.9  mean +34.3
if_loop_1            s1 +27.1 s2 +9.6 s3 +15.3 s4 +14.2  mean +16.5
if_loop_2            s1 +13.3 s2 +7.8 s3 +19.4 s4 +24.4  mean +16.2
iir                  s1 -3.5 s2 -4.5 s3 +14.0 s4 -6.9  mean -0.2
memsum               s1 +61.2 s2 +44.6 s3 +59.5 s4 +52.9  mean +54.6
mul_example          s1 -47.0 s2 -30.2 s3 -42.4 s4 -32.0  mean -37.9
share_test_1         s1 +2.6 s2 -4.1 s3 +8.4 s4 +5.0  mean +3.0
share_test_2         s1 -46.0 s2 -39.0 s3 -42.9 s4 -42.2  mean -42.5
sobel                s1 -22.5 s2 -20.0  mean -21.3
spmv                 s1 -6.4 s2 -3.2 s3 -7.4 s4 +2.7  mean -3.6
stencil_2d           s1 -24.2 s2 -27.6 s3 -24.7 s4 -27.2  mean -25.9
sumi3_mem            s1 -20.4 s2 -17.8 s3 -11.8 s4 -20.0  mean -17.5
test_bitint          s1 -19.5 s2 -17.9 s3 -15.8 s4 -17.5  mean -17.7
test_flatten_array   s1 -33.2 s2 -21.8 s3 -25.1 s4 -27.6  mean -26.9
test_stdint          s1 -50.3 s2 -43.4 s3 -37.0 s4 -37.8  mean -42.1
vector_rescale       s1 -29.8 s2 -44.5 s3 -40.7 s4 -35.2  mean -37.5
video_filter         s1 -41.4 s2 -40.8 s3 -36.8 s4 -35.1  mean -38.5
geomean -14.2 over 78 pairs
not PASS/clean: []
sobel s1 -22.5 predicted faster: HOLDS
sobel s2 -20.0 predicted faster: HOLDS
video_filter s1 -41.4 predicted faster: HOLDS
video_filter s2 -40.8 predicted faster: HOLDS
share_test_2 s3 -42.9 predicted faster: HOLDS
share_test_2 s4 -42.2 predicted faster: HOLDS
vector_rescale s3 -40.7 predicted faster: HOLDS
vector_rescale s4 -35.2 predicted faster: HOLDS
video_filter s3 -36.8 predicted faster: HOLDS
video_filter s4 -35.1 predicted faster: HOLDS
fir s3 -26.9 predicted faster: HOLDS
fir s4 -35.0 predicted faster: HOLDS
if_loop_1 s3 +15.3 predicted slower: HOLDS
if_loop_1 s4 +14.2 predicted slower: HOLDS
if_loop_2 s3 +19.4 predicted slower: HOLDS
if_loop_2 s4 +24.4 predicted slower: HOLDS
stencil_2d s3 -24.7 predicted faster: HOLDS
stencil_2d s4 -27.2 predicted faster: HOLDS
sumi3_mem s3 -11.8 predicted faster: HOLDS
test_flatten_array s4 -27.6 predicted faster: HOLDS
```

- **Rule (1) is NOT met.** The geomean is -14.2 % over 78 pairs, but five kernels' means are above +5 %: memsum +54.6,
  gather +34.3, if_loop_1 +16.5, if_loop_2 +16.2, dot2 +9.4.
- **Rule (2) is MET:** the banked class alone, with image_resize's v21bk pairs. mul_example, share_test_2, test_stdint,
  vector_rescale, video_filter and image_resize: 24 pairs, geomean -41.0 %, the worst kernel -37.5 %, every pair faster.
  So fe_unroll lifts its memory refusal where bdc banks the unrolled controller (BDC_MEM_BANK is already code).
- **Criterion C** (written at 14:3x, 0f5a7744f0, before 30 of the 80 tasks were in): of its 22 predicted signs, 20 are
  in and all 20 hold. Pending: sobel s3 / s4.
  - C's at-most-2-accessor class (fir, sobel, stencil_2d, sumi3_mem, test_bitint, test_flatten_array): 22 pairs,
    geomean -23.7 %, every pair faster (the worst -11.8 %).
  - C overall (banked + at most 2): 46 pairs, geomean -33.3 %.
  - What C keeps rolled (binary_search, dot2, gather, if_loop_1 / 2, iir, memsum, share_test_1, spmv): 36 pairs,
    geomean +12.4 %.
  - As written before the results, C is the unroll's rule in the next flow version, whose own run is its A/B.

## ADOPTED as code (2026-12-06 19:0x UTC): criterion C, no knob

- **bdc/fe_unroll.py:** the memory refusal is lifted. Its line says "memory accesses added (m0 -> m1)".
  FE_UNROLL_MEMOK_FALLBACK=1 restores the refusal; it is frontend.sh's own switch, not a knob.
- **bdc/fe_unroll_check.py (new):** C on the handshake MLIR.
  - bdc/emit.py runs with the flow's memory knobs, so the form must emit.
  - Every controller has at most 2 accessors, or it has 4 and bdc's BDC_MEM_BANK lines say it is banked.
  - On the 21 A/B fixtures it gives exactly C's split: 12 hold, 9 fail.
- **bdc/frontend.sh:** where accesses were added, the unrolled form is kept only if C holds and no LSQ appeared.
  Otherwise the kernel is made again rolled.
- **Census (census_C.txt, cenC.sh; all 111 fixtures, this tree):**
  - the 12 C kernels change, each byte-identical to its A/B fixture in fixtures/: fir, image_resize, mul_example,
    share_test_2, sobel, stencil_2d, sumi3_mem, test_bitint, test_flatten_array, test_stdint, vector_rescale,
    video_filter;
  - the 9 C refuses come out byte-identical to cloud/fixtures, unchanged;
  - fill and the other LSQ fallbacks are unchanged;
  - matrix changes too. It is not a suite kernel, and its harness fails rolled as well; this form is not measured;
  - sum3 and test_memory_12 differ as they did before this change (storegen/census.txt), for reasons unrelated to 4d
    or 4e.
- **Fixtures:** cloud/fixtures/frontend for those 13 is regenerated. research/data/autorw/cache_v11.tsv gets their
  "none" rows (label unrollmem, as the A/B wrote them at task start).
- **Evidence:** the routed evidence is this A/B's routes (the same bytes). The RTL against the C is rtl1.sh's 21 / 21
  PASS.
- **22:33 UTC:** sobel s3 came in at -23.9 %, predicted faster. That makes 21 / 21 predicted signs held and 79 / 80 pairs
  (geomean -14.3 %). Only sobel s4 (um_b task 30) is still running.
- **2026-12-07 01:59 UTC (read 04:3x from the farm's req folder; the runner had not collected it yet):** sobel s4 (um_b task
  30): PASS 4/4 rule-clean EQUIVALENT ffmux-clean, sdf b42f97be, lat_call_sum_ns 173160 against v20's 223956
  (suite13t_s5a_v18_4b_r1_r2/21): -22.7 %, predicted faster. **All 80 / 80 pairs in; criterion C's predicted signs 22 / 22
  held; geomean over the 80 pairs -14.4 %.** sobel's four seeds: -23 % mean.
