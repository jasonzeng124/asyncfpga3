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
