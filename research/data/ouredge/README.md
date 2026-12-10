# Our collatz at its knife edge: flow v16's four routes, lines trimmed by LUT INIT until the measured-band GLS breaks

(research subagent "ouredge", 2026-12-03; tools in research/tools/ouredge/, scratch in /tmp/bot/runs/ouredge/; built on
research/data/dynsil/board/README.md, board item 64, whose last journal note asked for this)

**RESULT (GLS only; board item 65 queued: ITEM65.md).** On flow v16's four collatz routes (nextpnr a13
d1eac53c4368a52a), with the matched delays shortened by LUT INIT only (same placement, routing and SDF), the board's
measured-band GLS computes all of item 64's 33 calls right (col18.hex's 17 and col_wide.hex's 16), at META seeds 0, 1
and 2, down to a rung **7.3 / 17.1 / 17.0 / 14.2 % faster per iteration than shipped (s1-s4; mean 13.9 %; per call on
col18 7.2 / 16.1 / 15.9 / 13.7 %)**, and fails one rung below on every seed (hangs, and some wrong answers). col_wide
matters: s1's next rung (8.6 %) passes col18's 17 calls at every META seed and hangs on col_wide's four n = 2^k - 1
calls, each the first call out of the kernel's reset in item 64's order (in reverse order they pass); with col18 alone
s1's edge would have been called one rung too low. The sizing rule's own knife edge (measured band, every guard off)
gets only 1.2 / 5.2 / 5.2 / 8.6 % (mean 5.0 %): at the same band and with no guard the static rule
still holds lines the data never needs -- UADDI0, kept at 8 elements by rule A' j on every seed, passes all 33 calls at
5-7 -- the same max-over-paths gap as Dynamatic's STA (0.80 x STA in its GLS). **Like for like with item 64 (collatz,
ns per iteration): ours / Dynamatic 1.45 with both at margin (ours on silicon, item 63; Dynamatic at its static
period), 2.01 with Dynamatic at its silicon edge and ours as shipped, and ~1.73 with both at the knife edge** (ours =
the GLS's edge x each route's board / GLS factor 0.959-0.987, a prediction; Dynamatic 9.45 / 1.392 = 6.79 ns; 1.64
against item 64's own routes' 7.19 ns). Dynamatic sheds 28 % of its period at its silicon edge, we shed 14 % at the
GLS's edge. If both factors held suite-wide, the headline's 0.916 (both with margin) would be ~1.10 with both at the
knife edge (1.28 with only Dynamatic there). Silicon may pass a rung or two below the GLS (1-4 % pessimistic per
iteration on these routes, 5-20 % on Dynamatic's edge): item 65 runs ship / ke / edge / the next two rungs / all lines
at 1 (the negative control) on all four seeds, each on col18 and col_wide.

**Question.** Board item 64 put Dynamatic's collatz at its silicon knife edge: right up to 133-148 MHz, 1.32-1.49 x its
static frequency. The headline compares our circuits AS SHIPPED (lines sized at the rule's slow corners plus guards) to
Dynamatic at its static period: ours / Dynamatic 0.916 suite-wide, 1.49 for collatz. With Dynamatic at its silicon edge
that compares Dynamatic with no margin to ours with margin. Like for like needs OUR edge on the same die: how much
shorter can our collatz's matched delays be, on the same routes, before it computes a wrong answer or hangs?

## Routes, toolchain, judge

- **Routes**: flow v16's shipped collatz, seeds 1-4 (research/data/suite/board/v16/collatz_s{1,2,3,4}.spec), the routes
  board item 63 ran (all PASS). Each rebuilt byte for byte by research/tools/suite/board_rebuild.sh, unchanged, with
  TC=$SHARED/research_tc/npnr_a13: **nextpnr sha256 d1eac53c4368a52a** (the farm's a13 build, which routed flow v16;
  cells/verify/toolchain.sh PASS, 10 / 10 fingerprints ok: toolchain_a13.txt). sdf / trimmed fasm md5 as the specs:
  25453421 / 7401c82e, 87df9835 / 669f2a00, 7c9a0f76 / a8854e5b, b6b65022 / fbc40619 (rebuilds.txt). The two flow-v16
  task patches (research/data/twoport/gls_rule_portb.patch, research/data/padstall/corner_audit_padstall.patch) applied in
  the worktree, as in v16's own tasks and mb_v16.
- **Every rung is the same route**: the shipped route's lines set to new lengths by LUT INIT only
  (research/tools/auto/trim_lines.py --partial on the UNTRIMMED route, under the spec's ENV, exactly as board_rebuild.sh
  applies a spec's TRIMS; research/tools/ouredge/mkrung.sh), then fasm2frames / xc7frames2bit and ffmux_scan as
  board_rebuild.sh. Same placement, same routing, same SDF; a line of N built elements can be 1..N long.
- **Judge**: research/tools/margin/margin_gate.sh at `meas`, as research/tools/corner/measband.sh runs it (LUT / routing /
  chains 0.2305, CARRY4 0.365, F7 0.32, FF 0.40, RAMB18 0.30, no scatter; the bits-decoded netlist, EQUIVALENT on every
  rung), with board_suite.sh's vectors and oracle for collatz: col18.hex (17 calls, n <= 0xffff, trajectories to 30
  bits), expected values from the C (kernel_oracle.sh), 2 runs per call; and item 64's other 16 calls,
  research/data/dynsil/col_wide.hex (n to 0x22e7c53c, 44-202 steps), the same oracle (gls.sh OE_VEC; worker_vec.sh).
  GATE_TBATCH 60 us (20-25 us on rungs expected to fail, and on every col_wide run) instead of measband's 1.2 ms: the
  longest batch here is 9.8 us, a passing run's verdict and cycles do not depend on it, and a hung batch costs ~3 min
  of simulation at 60 us.
- **Reproduction check**: the shipped rung's GLS gives cycles 4202 / 4112 / 4056 / 4054, exactly mb_v16's
  (research/data/corner/measband_v16/gls_rows.tsv) for the same routes.
- **Per-call and per-iteration time**: cycles = bench_gate.sh's sum over the 17 batches (host cycles of 12 ns, both runs);
  ns per iteration = research/tools/suite/vec_slope.py on the run.log (least-squares slope of each call's latency on its
  step count, 16 calls with >= 1 step), the measure item 49 used on silicon.

## The knife-edge rule (step 3)

research/tools/ouredge/ke_rule.sh: research/tools/corner_audit.py with CA_SIZERULE=1 and trim mode CA_TRIM=1 (a
shortened line priced at its new entry exactly, as trim_route uses it), on the route as trimmed. **What differs from
flow v16's rule()** (research/tools/auto/auto_size.sh, farm request suite13t_s5a_v16_1a.sh):

| knob | flow v16 | knife edge |
|---|---|---|
| corners | two, 0.20 and 0.31 (LUT / wire), merged by the max | one: the measured band |
| delay chains (--inst-rx) | 0.20 | 0.2305 (with the LUTs: one band, as the GLS) |
| LUT / wire (--band) | 0.20 / 0.31 | 0.2305 |
| CARRY4 / MUXF7 (--cell, CA_CELL_BAND) | m36: 0.355 / 0.312 at 0.20, 0.482 / 0.431 at 0.31 | 0.365 / 0.32 (CA_CELL_BAND unset) |
| slice FF / RAMB18 (--cell) | SLOW_MAX (1.0) | 0.40 / 0.30 (CA_RAM_BAND unset) |
| rule E / J guard, skew.py + arb_fork.py GUARD_LO / GUARD_HI | 0.90 / 1.10 (AUTO_GUARD_E; skew.py's own 0.772 / 1.155) | 1.0 / 1.0 |
| rule A / A' / A'j / F / H / I / K / L guard (--a-frac / --a-min) | max(0.03 t, 50 ps) | 0 / 0 |
| BD_RAM_GUARD_PS | 400 | 0 (collatz has no RAM) |
| race pads (AUTO_RACE_Z 4.5, AUTO_RACE_KAPPA 0.13, AUTO_RACE_KEEP=1) | race-checked lines never trimmed below their size | none: every line may move |
| trim scope (AUTO_TRIM_SCOPE=cycle) | only critical-cycle lines | every line the bits can move |

Kept as the flow: CA_FAST=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 BD_SKEW_STEER_SELF=1 BD_SKEW_MUXN=1 PYTHONHASHSEED=1
--slack 0 --floor 1, CA_BENCHCAP=1 (CA_BENCHCAP_PS 19000: the bench's clocked capture of out0, a property of the harness)
and CA_PAD_STALL_PS=10 (it only UNDOES a pad that bought < 10 ps; it never adds margin, so it is not a guard).
Iteration (research/tools/ouredge/ke_iter.sh, after trim_route, which it does not call): rule -> trim every line its
proposal moves -> the rule again on the trimmed route; a step that opens a short constraint is reverted. All four seeds
converged with **no short constraint at any step** (s1 3 steps, s2 3, s3 2, s4 3: ke/sS_log.txt).

## The ladder (step 4)

Rungs, each a set of line lengths on the same route (research/tools/ouredge/ladder.py; every rung's trims in
rungs/sS/RUNG.txt):
- **ship**: the shipped trims (item 63's bits).
- **ke**: the knife-edge rule's proposal.
- **ke1, ke2**: every line ke shortened, 1 / 2 more elements shorter (floor 1) -- the task's first suggestion. It
  saturates: on s1 ke2 is no faster than ke1 (13.814 vs 13.821 ns per iteration), because the rule never shortened the
  line that matters most -- UADDI0, held at 8 on every seed by rule A' j and the verify loop's rule A rows (ke/sS_lines.tsv).
- **dN**: EVERY line the bits can move N elements below its ke length (floor 1), N = 1, 2, ...: the lines the rule kept
  (UADDI0, UADDI1, UCONTROL_MERGE1, the four ULINK_N19 acknowledge lines) move too. ship >= ke >= ke1 >= d1 >= d2 >= ...
  line by line, so this is one monotone ladder down to
- **all1**: every movable line at 1 element.

Lines the bits cannot move (LUT1 lines: ULINK_N_INDEX_11 at 6 elements, ULINK_N14__1 at 4, every _SDELAY and most
_UACK lines; "trim: kept (no entry can be set by bits)" in the rule's lines.tsv) stay at their built length on every
rung, so every edge below is an edge of THESE routes' trimmable lines, not of the circuit: a re-route at shorter sizes
could go further, and would be a different route.

**Edges** (the shortest rung passing item 64's 33 calls -- col18.hex's 17 and col_wide.hex's 16 -- at META seeds 0, 1
and 2, item 64's definition and vectors, with every longer rung of the ladder passing col18 too): **s1 d1, s2 d3, s3
d2, s4 d3.** First failing rung: s1 d2 (on col_wide only), s2 d4, s3 d3, s4 d4 (s3 d3 and s4 d4 fail col18 at META 1
too: 16 / 14 of 17 right, as at META 0).
- **col_wide moved s1's edge by one rung.** s1 d2 passes col18 at META 0, 1 and 2 (13.132 ns per iteration, 0.914 x
  ship) and hangs on col_wide's first four calls, n = 0x3ffff, 0x1ffff, 0xffff, 0x7fff -- the 2^k - 1 values, whose
  trajectories begin with k 3n+1 steps, each followed by a halving, on values whose low bits are all ones -- while its
  other 12 col_wide calls are right. **The failure depends on the order of the calls**: the same 16 calls in reverse
  order (col_wide_rev.hex) all pass on s1 d2 (16 / 16, 13.139 ns per iteration), the four 2^k - 1 calls last. In
  item 64's order each of the four is the first call out of the kernel's reset: the bench releases the reset once after
  configuration and pulses it only after a hung call (cells/hw/xsdb_bench_vec.tcl; the GLS's ps7_bench.v the same).
  The fifth call (n = 0xc0cd27) also starts out of reset and passes, and so does col18's first (n = 27). So a shortened
  line on s1 fails when a call starting out of reset has n = 2^k - 1. The path is not traced. The board starts
  col_wide the same way: board_wide.sh programs the bit again. s1 d1 passes all 33 calls in item 64's order. On s2
  d3, s3 d2 and s4 d3 col_wide passes at META 0, 1 and 2 with col18's ns per iteration (11.632 / 11.463 / 11.857
  against 11.651 / 11.491 / 11.852). With col18 alone (board_suite.sh's vectors) the edges would be s1 d2, s2 d3, s3
  d2, s4 d3 (mean 0.858 x ship); the 33-call edges give 0.861.
- s2 d4 is a band, as item 64's seed 4 was: it passes at META 0 and 1 (17 / 17, 10.763 ns per iteration, 0.766 x ship)
  and fails at META 2 (call 5, n = 0x2bf, returns 0x9e for the C's 0xaa). On col_wide it fails at META 0: on 2 of
  the 16 calls (n = 0x22e7c53c, 0x1cd0a725) the two runs return different values (the bench's repeatability latch; the
  second run's value is the C's), with no hang. So s2's edge is d3. On silicon d4 is the rung most likely to pass
  below the GLS's edge.
- How the first failing rungs fail (META 0): mostly hangs, some wrong answers. s1 d2: 4 hangs on col_wide (above);
  s1 d3 (col18): 1 hung batch and 3 batches whose two runs disagree (one run returns after 4 cycles); s3 d3: 1 hang
  (n = 0x10); s4 d4: 3 hangs; s2 d5: 4 hangs, one of them after a wrong first run (0x9e again for n = 0x2bf). Two
  rungs down on col18: 4-16 of 17 batches hang. all1 (every trimmable line at 1): 15-17 of 17 hang (s1: all 17, at
  a 20 us batch limit; its first run, at 60 us, was stopped after 7 batches: all 7 hung, the first with the bench FSM
  at x). Dynamatic's first failures on its edge were hangs only (item 64).
- **What the rule keeps that the GLS does not need**: at the edge rungs (dN: every trimmable line N below the rule's
  proposal, floor 1) UADDI0 is at 7 / 5 / 6 / 5 elements (s1-s4; the rule: 8 on every seed, "bound by A'j ... verify:
  +1 for A"). On s1 the rule's ke moved UADDI0 not at all and gained 1.2 %; ke -> ke1 -> ke2 (only the lines ke moved)
  stalls at 3.9 %; d1, which moves UADDI0 and UADDI1 too, reaches 7.3 % (d2, 8.6 %, hangs on col_wide).
- **Reproducibility of the GLS here**: META 1 and 2 give the same verdicts as META 0 on every edge rung, col18 and
  col_wide (s1 d1: cycles 3901 on col18 at META 0, 1 and 2, 4974 / 4975 / 4974 on col_wide; s2 d3, s3 d2, s4 d3:
  identical cycles; s1 d2 on col18: 3846 at META 1 / 2 against 3864 at 0). benchres/s2_ke_wide.txt and
  s1_d1_wide.txt hold the same BENCHRES lines byte for byte. They are not a copy: the routes differ (routed.json md5
  d28c1cf2 / 9935be2f in each run's provenance.txt). Their col18 slopes are 13.320 / 13.326 ns per iteration. Over at
  most 202 iterations that is under one 12 ns host cycle, so every latency the bench reports comes out the same.

The whole ladder (ladder.md / ladder.tsv; GLS at META 0 on col18 unless the column says otherwise; "hung batches":
batches the GATE_TBATCH limit stopped; ns per iteration only where every call is right; '.': not run):

| seed | rung | elements removed vs ship | GLS (meas) | hung batches | cycles | per call / ship | ns per iteration | per iteration / ship | trimmed fasm | col18 META 1 / 2 | col_wide META 0 / 1 / 2 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | ship | 0 | PASS 17/17 | 0 | 4202 | 1.000 | 14.371 | 1.000 | 7401c82e | . / . | PASS / . / . |
| 1 | ke | 19 | PASS 17/17 | 0 | 4135 | 0.984 | 14.194 | 0.988 | 45c3b7c8 | . / . | PASS / . / . |
| 1 | ke1 | 24 | PASS 17/17 | 0 | 4034 | 0.960 | 13.821 | 0.962 | 5435fcb7 | . / . | . / . / . |
| 1 | ke2 | 28 | PASS 17/17 | 0 | 4042 | 0.962 | 13.814 | 0.961 | 95d37a2b | . / . | . / . / . |
| 1 | d1 | 31 | PASS 17/17 | 0 | 3901 | 0.928 | 13.326 | 0.927 | c806c591 | PASS / PASS | PASS / PASS / PASS |
| 1 | d2 | 37 | PASS 17/17 | 0 | 3864 | 0.920 | 13.132 | 0.914 | 420f207b | PASS / PASS | FAIL 12/16 / . / . |
| 1 | d3 | 40 | FAIL 13/17 | 1 | 8040 | - | - | - | 35561a68 | FAIL 13/17 / . | . / . / . |
| 1 | d4 | 43 | FAIL 13/17 | 4 | 9067 | - | - | - | c4412de2 | . / . | . / . / . |
| 1 | all1 | 55 | FAIL 0/17 | 17 | 28225 | - | - | - | 0f65b309 | . / . | . / . / . |
| 2 | ship | 0 | PASS 17/17 | 0 | 4112 | 1.000 | 14.056 | 1.000 | 669f2a00 | . / . | PASS / . / . |
| 2 | ke | 15 | PASS 17/17 | 0 | 3903 | 0.949 | 13.320 | 0.948 | 8c81a040 | . / . | PASS / . / . |
| 2 | ke1 | 19 | PASS 17/17 | 0 | 3788 | 0.921 | 12.894 | 0.917 | 2edddb62 | . / . | . / . / . |
| 2 | ke2 | 22 | PASS 17/17 | 0 | 3674 | 0.893 | 12.468 | 0.887 | ba0ee511 | . / . | . / . / . |
| 2 | d1 | 26 | PASS 17/17 | 0 | 3668 | 0.892 | 12.416 | 0.883 | 009a7d07 | . / . | . / . / . |
| 2 | d2 | 32 | PASS 17/17 | 0 | 3530 | 0.858 | 11.966 | 0.851 | d7972971 | . / . | . / . / . |
| 2 | d3 | 38 | PASS 17/17 | 0 | 3450 | 0.839 | 11.651 | 0.829 | 1fdc0b4c | PASS / PASS | PASS / PASS / PASS |
| 2 | d4 | 42 | PASS 17/17 | 0 | 3242 | 0.788 | 10.763 | 0.766 | 9775e322 | PASS / FAIL 5/17 | FAIL 14/16 / . / . |
| 2 | d5 | 45 | FAIL 12/17 | 4 | 22203 | - | - | - | 6bf523bd | . / . | . / . / . |
| 2 | d6 | 48 | FAIL 2/17 | 15 | 24791 | - | - | - | fe9e1695 | . / . | . / . / . |
| 2 | all1 | 55 | FAIL 1/17 | 16 | 26452 | - | - | - | f07f02e1 | . / . | . / . / . |
| 3 | ship | 0 | PASS 17/17 | 0 | 4056 | 1.000 | 13.848 | 1.000 | a8854e5b | . / . | PASS / . / . |
| 3 | ke | 16 | PASS 17/17 | 0 | 3860 | 0.952 | 13.133 | 0.948 | bd0524ad | . / . | PASS / . / . |
| 3 | ke1 | 23 | PASS 17/17 | 0 | 3672 | 0.905 | 12.453 | 0.899 | f81e208e | . / . | . / . / . |
| 3 | ke2 | 27 | PASS 17/17 | 0 | 3584 | 0.884 | 12.186 | 0.880 | d8925e4b | . / . | . / . / . |
| 3 | d1 | 29 | PASS 17/17 | 0 | 3557 | 0.877 | 12.076 | 0.872 | 0f3b2d50 | . / . | . / . / . |
| 3 | d2 | 35 | PASS 17/17 | 0 | 3410 | 0.841 | 11.491 | 0.830 | 06aa6602 | PASS / PASS | PASS / PASS / PASS |
| 3 | d3 | 39 | FAIL 16/17 | 1 | 8311 | - | - | - | 0826cce3 | FAIL 16/17 / . | . / . / . |
| 3 | d4 | 43 | FAIL 1/17 | 16 | 26404 | - | - | - | 16f0e68c | . / . | . / . / . |
| 3 | all1 | 56 | FAIL 2/17 | 15 | 24999 | - | - | - | e0f775fd | . / . | . / . / . |
| 4 | ship | 0 | PASS 17/17 | 0 | 4054 | 1.000 | 13.816 | 1.000 | fbc40619 | . / . | PASS / . / . |
| 4 | ke | 17 | PASS 17/17 | 0 | 3726 | 0.919 | 12.623 | 0.914 | 7655991d | . / . | PASS / . / . |
| 4 | ke1 | 21 | PASS 17/17 | 0 | 3608 | 0.890 | 12.181 | 0.882 | 6afc5fa0 | . / . | . / . / . |
| 4 | d1 | 27 | PASS 17/17 | 0 | 3607 | 0.890 | 12.181 | 0.882 | 25a93fa8 | . / . | . / . / . |
| 4 | d2 | 33 | PASS 17/17 | 0 | 3571 | 0.881 | 12.047 | 0.872 | 1ca73488 | . / . | . / . / . |
| 4 | d3 | 39 | PASS 17/17 | 0 | 3500 | 0.863 | 11.852 | 0.858 | 4788b3f6 | PASS / PASS | PASS / PASS / PASS |
| 4 | d4 | 43 | FAIL 14/17 | 3 | 8609 | - | - | - | e07db917 | FAIL 14/17 / . | . / . / . |
| 4 | d5 | 46 | FAIL 14/17 | 3 | 17294 | - | - | - | aa5e92fe | . / . | . / . / . |
| 4 | all1 | 53 | FAIL 2/17 | 15 | 24999 | - | - | - | ae8bf213 | . / . | . / . / . |

## Ours and Dynamatic at the two edges (collatz, ns per iteration)

research/tools/ouredge/compare.py (compare.txt). ns per iteration, because that is what both edges move and what the
headline counts (Dynamatic: 1.00 cycle per iteration -- its estimator gives cycles = steps + 2 on col18's 17 calls, so
Dynamatic at a clock period T takes T per iteration). Inputs:
- **ours**: vec_slope.py slopes. As shipped, on silicon: item 63's own board logs of these four routes (claude/board
  45e1f95cde, results/2026-12-02-item63-v16-all-seeds/seedS/kernels/collatz_sS/board.log; item63/ here): 13.775 / 13.875 /
  13.524 / 13.510 ns, = 0.959 / 0.987 / 0.977 / 0.978 x the shipped rung's GLS. At the edge: the GLS's edge rung x that
  route's factor (a PREDICTION; item 65 measures it). The headline's own figure: P (the static event-graph period) at the
  measured band, median of the 4 routes, 14.10 ns (research/data/suite/headline_v16/v16final_corner_namefix.md).
- **Dynamatic** (quoted): the headline's 9.45 ns per iteration (dyn_sta.py at the measured band, 4 dyn_wrap.py routes);
  item 64's four routes: f_edge / f_STA 1.386 / 1.371 / 1.495 / 1.317 (mean 1.392), silicon edge periods 6.75 / 7.50 /
  7.00 / 7.50 ns (mean 7.19), GLS edge 8.100 / 8.010 / 8.075 / 7.900 ns = 0.804 x STA (mean). On the headline's routes:
  silicon edge 9.45 / 1.392 = 6.79 ns, GLS edge 9.45 x 0.804 = 7.60 ns (the ratio transfers, the ns do not:
  item 64's wrapper moves the placement).

| comparison | ours (ns / iteration) | Dynamatic (ns / iteration) | ours / Dynamatic |
|---|---|---|---|
| both with margin, static (the headline's form): our P at the band (median) / Dynamatic's STA at the band | 14.10 | 9.45 | **1.49** |
| both with margin, ours on silicon (item 63) / Dynamatic's STA | 13.67 | 9.45 | **1.45** |
| ours with margin (silicon, item 63) / Dynamatic at its silicon edge (headline routes: 9.45 / 1.392) | 13.67 | 6.79 | **2.01** |
|   the same, Dynamatic on item 64's own routes | 13.67 | 7.19 | **1.90** |
| ours at the rule's knife edge (ke, silicon pred.) / Dynamatic at its silicon edge (headline routes) | 12.98 | 6.79 | **1.91** |
| BOTH AT THE KNIFE EDGE: ours at the GLS's edge (silicon pred.) / Dynamatic at its silicon edge (headline routes) | 11.77 | 6.79 | **1.73** |
|   the same, Dynamatic on item 64's own routes | 11.77 | 7.19 | **1.64** |
| both at the GLS's edge (sim / sim): ours / Dynamatic (headline routes: 9.45 x 0.804) | 12.08 | 7.60 | **1.59** |
|   the same, Dynamatic on item 64's own routes | 12.08 | 8.02 | **1.51** |

**Formula (both at the knife edge, the row in bold):** ours / Dynamatic = mean_S( slope_GLS(edge rung, S) x
slope_board(ship, S) / slope_GLS(ship, S) ) / ( 9.45 ns / mean_R( f_edge(R) / f_STA(R) ) ), S our four seeds, R item 64's
four routes. When item 65 is in, the numerator becomes mean_S of the board's own slope at each seed's shortest passing
rung.

## Board item 65 (step 5): ITEM65.md

ITEM65.md is the item's text for research/BOARD-QUEUE.md (not edited here). Specs: specs/ROLE/collatz_sS.spec, one
directory per role (ship, ke, edge, fail, fail2, all1) -- not specs/collatz_sS_RUNG.spec: board_suite.sh takes the
kernel name from the spec's name minus a trailing _sS, so a rung suffix would leave it no vectors ("NOT RUN"). Each spec
is flow v16's with TRIMS = trims/collatz_sS_RUNG.txt and FASM = the rung's trimmed fasm md5; the SDF line is unchanged
(the same route). Every spec was rebuilt here by board_rebuild.sh to its sdf and trimmed fasm (verify.txt: 24 / 24 OK,
the last check of each; s1's edge / fail / fail2 were re-made when col_wide moved s1's edge, and rebuilt through
board_wide.sh itself: verify_wide.txt). research/tools/ouredge/board_wide.sh runs board_suite.sh unchanged on one spec
at a time and then the same bit (md5-checked against that rebuild's report; the check's refusal is shown in
verify_wide.txt) on col_wide.hex. research/tools/ouredge/item65_read.py reads the six output directories and prints
one line per rung and ITEM65_PASS / ITEM65_FAIL; test_read.sh checks it four ways before any board run (test_read.txt).

## What it does not show

- **No margin at all, one operating point.** Every rung below ship is judged at the board's measured band with no
  within-die scatter, no PVT, the fid flop's aperture noise at META seed 0 (1 and 2 on the edges, below). A delay line
  at its knife edge corrupts data silently under any slower-data / faster-request shift (CLAUDE.md); these rungs are a
  MEASUREMENT of where the margin sits, never a size to ship.
- **The edge is per vector set.** Item 64's 33 calls, as Dynamatic's edge. col_wide's four 2^k - 1 calls moved s1's edge
  up a rung that col18's 17 passed (above): another call that sensitizes a longer path through a trimmed line could
  move an edge up again. The board's col18 run (board_suite.sh) alone would not have seen it; item 65 runs both files.
- **Trimmable lines only** (above): what a re-route at knife-edge sizes would give is not measured.
- **The GLS's edge, not silicon's.** The measured-band GLS is 1-4 % pessimistic per iteration on these four shipped
  routes against item 63's board logs (0.959 / 0.987 / 0.977 / 0.978), and 5-20 % pessimistic on Dynamatic's clocked
  edge (item 64). Silicon may pass one or two rungs below the GLS's edge; item 65 measures that.
- **One kernel.** collatz only; the suite-wide figure in RESULT is an extrapolation from one kernel on each side.

## Files

- `ladder.tsv` / `ladder.md`: every rung judged (collect.py): elements removed against ship, GLS verdict, hung batches,
  cycles, per call and per iteration against ship, trimmed fasm md5. `benchres/sS_RUNG[_mM].txt`: each run's verdict and
  BENCHRES lines (vec_slope.py and board_vec_judge.py read them as they are); `_m1` / `_m2`: META seeds 1 / 2; `_wide`
  (`_wide_m1`, `_wide_m2`): col_wide.hex; `_widerev`: col_wide_rev.hex (col_wide.hex in reverse order, s1 d2 only);
  `s1_all1_killed_t60us`: the first all1 run, stopped after 7 batches (the full one is `s1_all1`).
- `rungs/sS/RUNG.txt`: every rung's trims (MACRO=LEN, every line that differs from the spec's SIZES), including rungs not
  run. `roles.tsv`: the rung of each board role. `prediction.tsv` (mkpred.py): item 65's prediction.
- `ke/sS_log.txt`, `ke/sS_lines.tsv`, `ke/sS_report_head.txt`: the knife-edge rule's iterations, its final per-line
  table (size, proposal, what binds it) and the corner / guards it ran at.
- `rebuilds.txt` (the shipped routes), `verify.txt` (every board spec), `verify_wide.txt` (s1's re-made specs through
  board_wide.sh, and its bit check refusing a wrong bit), `toolchain_a13.txt`, `gls_runs.log` (every GLS
  run, start / end UTC), `compare.txt` (compare.py), `item63/` (item 63's collatz BENCHRES lines), `test_read.txt`.
- Tools (research/tools/ouredge/): rebuild.sh (board_rebuild.sh as measband.sh drives it), ke_rule.sh / ke_iter.sh (the
  knife-edge rule and its iteration), trimset.py, ladder.py, mkrung.sh (a rung's bits), gls.sh / worker.sh /
  worker_meta.sh / worker_vec.sh (margin_gate.sh meas; worker_vec.sh: another vector file and META seed), collect.py,
  compare.py, mkspec.py / assemble.sh / verify_specs.sh (the board specs and their check), board_wide.sh (the board
  run: board_suite.sh, then col_wide.hex on the same bit), mkpred.py, item65_read.py, test_read.sh, finalize.sh.
