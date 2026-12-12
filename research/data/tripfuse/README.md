# Trip fusion: an unrolled trip's datapath as ONE fused region (BDC_TRIP_FUSE, 2026-12-12)

Research session cluster-research-32809456-1. Structure (PROGRAM 12-03 22:00: "the lever was always structural"; the
21:40 section's stage-assignment item), aimed at the 8 kernels above 1.5x Dynamatic on the v26 row.

## Why

The 8 kernels above 1.5x (v26 headline row: varshift 2.54, collatz64 2.50, quadrec 1.91, fold64 1.81, collatz 1.63,
sqrtsub 1.63, iterative_division 1.59, countloop 1.52) were filed as "the per-token handshake floor": the 12-04
single-loop test put collatz's whole loop body in one stage and gained 2 % (13.78 vs 14.02 ns per iteration), because
the one stage's own four-phase handshake (~7.4 ns) replaced about as much overhead as fusion removed.

That test was at K = 1. The flow now ships unrolled forms (x2 / x4 counted, K = 4 predicated), and bdc does not fuse a
trip: on collatz64's K = 4 fixture it makes 17 regions, each copy a 3n+1 region, a parity / select region and a compare.
v27's collatz64 s1 cycle (suite_v27 task 13, auto/cyc_0.txt): P 47392 ps, 26 units, chain 21822 + inter-wire 18620 +
other 6950. At K = 4 the one-stage handshake would be paid once per trip, and the ~16 unit boundaries inside the trip
(about 1 ns of wire and cells each, plus each unit's own guarded line) would go.

What cuts the trip, in bdc/emit.py compute_fusion:
1. the width casts (trunci / extui / extsi) are not fusable; each predicated copy's parity test is n1 -> trunci -> andi;
2. the caps: MAX_FUSE_NODES = 4, RING_FUSE_MAX = 8;
3. sibling fusion (one fork feeding several regions) is opt-in (BDC_SIBLING_FUSE; measured once, v9 countloop s1
   16.39 vs 22.22 ns; its farm A/B, sibb at v10, was never read).

## The change (one A/B knob, BDC_TRIP_FUSE=1; unset, all 123 fixtures emit byte-identical Verilog)

- BDC_CAST_FUSE: a cast is fusable where it touches a fused op (producer or consumer, through other such casts); it
  weighs 0 against the caps; inside a region it is a slice (trunci) or a zero / sign extension (extui / extsi) of its
  operand's wire. A cast with no fused neighbour stays the pass-through it was (a region of its own would add a stage).
- MAX_FUSE_NODES and RING_FUSE_MAX default to 64, BDC_SIBLING_FUSE to on (each overridable).
- A fused region's placeholder DELAY is its longest member path (sum of default_delay along it), not the sum over all
  members (collatz64's trip: 790 elements, not 1702). Only the start of in-place sizing moves; the sizer sets the line.
- Tests: bdc/test_cast_fusion.py (5). Negative control: BDC_TRIP_FUSE_NEGCTL=1 makes a fused trunci take the bits one
  above the right ones.

Regions and matched delays (bdc's count, links included) on the headline fixtures, base -> trip: collatz / collatz64
150 -> 51 (17 regions -> 2), while_loop_3 110 -> 47, ipow 185 -> 85, sqrtsub 165 -> 99, image_resize 273 -> 154,
varshift 278 -> 196 (x4 fixture 403 -> 275), iterative_division 233 -> 171, video_filter 719 -> 497, share_test_2
296 -> 190, branchloop 196 -> 138; countloop x4 285 -> 264, quadrec x4 403 -> 395 (their trips were mostly one region
already). The emitted netlist changes on 35 of the 38 headline kernels (not digitdiv, digitsum, single_loop): the caps
and the delay placeholder move every multi-member region.

## PREDICTION (written 2026-12-12 ~19:50 UTC, before any routed build of the arm)

Model: v27's cycle decomposition per unit (auto/cyc_<it>.txt); with the trip one region, the units left on the cycle
are the header mux and its links, the region, its result fork / links, the steer and its join, the back link (about 10
of collatz64's 26); each removed unit takes its inter-wire and cells (~0.8-1.0 ns); the region's line covers the sum of
the trip's data paths (about the sum of today's data-unit chains, plus some wire now inside the region).

1. **Correctness:** every task PASS 4/4 rule-clean EQUIVALENT, except farm failures (rerun) and at most 2 tasks at the
   720-min cap. No wrong value, no hang. RTL against the C on every changed fixture first.
2. **Speed, lat_call_sum_ns, kernel mean of 4 seeds vs flow v28:**
   - collatz, collatz64: -20 .. -40 % (P per trip collatz64 47.4 -> ~34 ns, collatz 35.7 -> ~24);
   - sqrtsub, iterative_division, while_loop_3, ipow: -10 .. -35 %;
   - varshift: -5 .. -25 %;
   - the x4 counted loops (countloop, xorshift, twoloops, quadrec) and fold64: -10 .. +5 %;
   - every other kernel within -10 .. +6 % (route scatter ~+-4 % per kernel mean).
3. **Suite geomean** of the per-kernel ratio over the 35 changed kernels: 0.88 .. 0.96.
4. **LUT cells** (the result line's luts=): median over tasks of arm / control -3 .. -15 % (fewer joins, links and lines;
   one long line per trip).
5. **Kernels above 1.5x** on a like-for-like reading (our ratio scaled by the arm's per-kernel change, Dynamatic as on
   the v26 row): 8 -> 5 +- 1 (collatz, sqrtsub, iterative_division leave).

If (2) fails on collatz64 (less than -10 %), the per-trip handshake floor is what the K = 1 test said it was, at K = 4
too, and the 8 kernels are the protocol question after all: say where the time went (cyc_<it>.txt of the arm's route).
