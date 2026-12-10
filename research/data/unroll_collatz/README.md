# Predicated unrolling of collatz on the single-loop testbed (PROGRAM, Owner 2026-12-04 16:00 UTC, item 2)

Testbed: research/data/single_loop/ (collatz with all its loop logic in one stage; flow-trimmed 13.78 ns per
iteration, 4 seeds, 12.78-14.51, against shipped v16's 14.02).

The predicated form for x2, from the owner: one exit test per trip, the second step guarded rather than tested:

    n1 = step(n); d1 = (n1 == 1); n2 = d1 ? n1 : step(n1); steps += d1 ? 1 : 2;   loop while n2 != 1

x4 is the same with three guards (d1, d2, d3, each holding the value once 1 is reached, steps += 1..4).

## PREDICTION (written 2026-12-04 15:50 UTC, by the research session, before any build)

**Per iteration, measured-band GLS, col18 (vec_slope.py), flow-trimmed as the single-loop result:**

| form | ns per iteration | per trip (ns) | per iteration / single-loop |
|---|---|---|---|
| x1 (measured) | 13.78 | 13.78 | 1 |
| x2 | **9.3** (8.5-10.5) | 18.6 | 0.67 |
| x4 | **7.2** (6.3-8.5) | 28.8 | 0.52 |

Why:
- A trip costs the handshake floor plus the chain. The single-loop note puts the floor at about 7.4 ns; PROGRAM
  says about 7.4 of 13.9 ns is not the chain. The floor does not change with the work done per trip.
- The chain grows by one step and one final mux per extra step:
  - The header mux and the exit test (n_k != 1, about 1.4 ns) are paid once per trip.
  - Each guard d_i (n_i == 1) is computed beside step(n_i), so it is off the critical path. It only selects the
    final mux.
  - A step is about 3 ns at the band: parity, the mux, and n + 2n + 1 on CARRY4.
  - With the final mux (about 0.5 ns) and the sizing guards (x 1.15), each extra step adds about 4 ns of matched
    delay. That gives a chain of 6.4 + 4.0 (k - 1) ns and a trip of 13.8 + 4.0 (k - 1) ns.
- The ranges allow for both directions:
  - Upward (to about 5 ns per extra step): k steps' logic spreads the placement, and a wider cone of 32-bit adders
    in series adds routing.
  - Downward (to about 3 ns): two ripple adders in series overlap their carries (the second adder's low bits start
    before the first's top bits settle). The bundled delay is sized on the longest STA path, though, so the
    overlap shows only as far as STA's path through both adders is shorter than twice one.
- Dynamatic's static 9.45 ns per iteration (its GLS edge about 7.6): x2 would be near its static figure, and x4
  under it, if the prediction holds.

**Per call (col18, lat_call_sum_ns):** roughly the per-iteration ratio on the loop part, plus a fixed part (entry,
exit, the bench's synchronizers) that does not shrink. That is about 0.70 x single-loop for x2 and about 0.56 for x4.
Trips are ceil(iterations / k), and the leftover steps of the last trip cost nothing extra: the guards hold the value.

**Correctness risk to watch:** the guard d_i must hold n at 1 and stop counting. steps += k only when no guard
fires. A wrong increment shows on every call whose trip count is not a multiple of k, so col18's calls (and col_wide)
cover it. The negative control below must be able to fail.

## Method (to be filled in by the build)
- Build and judge like the single-loop testbed (research/tools/single_loop/: build.sh, gls.sh, flowtrim.sh):
  4 placer seeds each for x2 and x4, flow v18's environment, nextpnr a18 (sha256 8eb763d9512916cd).
- Judge on col18 (17 calls) plus item 64's col_wide calls (research/data/ouredge/col_wide_rev.hex). Expected values
  come from the C (kernel_oracle.sh) on every call.
- Negative control: a defect larger than the harness can hide, for example the matched delay cut well below the
  chain, or a wrong steps increment. It must FAIL.

## RESULT (added 2026-12-04 17:46 UTC by the helper; worktree /tmp/bot/wt_unr, scratch /tmp/bot/runs/unr)

**Flow-trimmed, measured-band GLS, 4 seeds each: x2 runs 9.89 ns per iteration (8.81-11.23), 16983 ns per call
(15180-19164); x4 runs 8.01 ns per iteration (7.71-8.29), 14295 ns per call (13800-14760).** Against the single-loop x1
testbed, flow-trimmed (13.78 / 23169): x2 0.72 / 0.73, x4 0.58 / 0.62. Against shipped v16 (14.02 / 23616): 0.71 / 0.72
and 0.57 / 0.61. Against Dynamatic's static 9.45 ns: x2 1.05 x, x4 0.85 x; against its GLS edge (~7.6 ns): x2 1.30 x,
x4 1.05 x. Both are inside the predicted ranges (x2 9.3, 8.5-10.5; x4 7.2, 6.3-8.5) and above the point predictions.
**Every call is right against the C.** All 32 runs (2 forms x 4 seeds x {untrimmed, trimmed} x {col18, col_wide}) give
PASS 17/17 on col18 and 16/16 on col_wide, VERDICT EQUIVALENT, ANNOTATE_DONE, and 0 SDF warnings / errors.

**Where the measurement departs from the prediction, and why.** The handshake floor and the logic both came out as
predicted. The departure is how long the flow keeps the one chain.
- **The floor did not move.** The flow's event graph (cycdecomp, trimmed routes) puts the per-trip cost outside uloop's
  chain at 7.1 ns for x1 (5.9-8.0), 7.65 ns for x2 (6.9-8.1) and 7.97 ns for x4 (6.7-9.5). That is links' lines, wire
  and arcs, against the prediction's ~7.4.
- **The data grew as predicted for x2 and by less for x4.** Rule A's data peak (the sizer's last round, 0.31) is 4.45 ns
  for x1 (4.16-4.97), 8.69 ns for x2 (8.16-9.27) and 13.54 ns for x4 (12.47-14.26). That is +4.2 ns for the second step
  (the prediction said ~4) but only +2.4 ns for each of the third and fourth: the ripple adders overlap, which is the
  prediction's downward case.
- **The flow-trimmed chain is up to 2.0 x what rule A needs (x2 1.0-1.8, x4 1.5-2.0). This is the departure.** Rule A's own clean length on each route (the
  rungs below) is 25-28 elements for x2 and 41-50 for x4. The flow ended at 28-44 for x2 (mean 37) and 71-84 for x4
  (mean 78). As a result the trimmed chain is 9.5-14.8 ns for x2 (mean 12.1; predicted ~10.4) and 23.3-24.4 ns for x4
  (mean 23.7; predicted ~18.4). Per trip (P) that is 19.8 ns for x2 (17.6-22.5; predicted 18.6) and 31.7 ns for x4
  (30.5-32.9; predicted 28.8).
- **What holds the chain: rule E at the steer's select, the same row that held x1.** The row is
  `E bd_steer ucond_br0 req ... sel ... launch ulink_a.ctl`, from the sizer's and the trim's own "bound by" lines
  (flowtrim/NAME_uloop_bound.txt). After the flow's trim, 7 of 8 routes are bound by E (24-562 ps left at the tighter
  corner). Only x2 s1 is bound by rule A (28 elements, 31 / 109 ps left). x4 s1 is the odd one: E has 585 / 562 ps
  left there, about two elements, yet the trim-mode rule proposed no cut (step 2: "the rule moves no line on the
  critical cycle"). That was not investigated.
- **E's margin does not depend on the chain over this range.** Re-timed on the same route with the chain cut by LUT
  INIT, E is unchanged to the ps:
  - x2 s4: +88 / +24 at both 44 and 25 elements;
  - x2 s3: +643 / +561 at both 42 and 27;
  - x4 s1: +585 / +562 at both 82 and 41;
  - x1 s1: +432 / +362 at both 23 and 15.
- **Why the flow cannot cut it.** The in-place sizer and the trim price every chain element at its mean step against E,
  so neither can cut further than E's margin allows, re-timing after every step. Two consequences:
  - On a route where E's margin is under one element, the chain stays at the start length the build was given. That is
    44 for x2 and 84 for x4, chosen by me (start_x2.vh, start_x4.vh). The chains of x2 s4, x4 s1 and x4 s4 never
    moved: the trim cut only the ulink_c ack line on x2 s4 and x4 s1, and nothing at all on x4 s4.
  - Elsewhere the trim cut 1-2 elements a step until its step budget ran out (AUTO_TRIM_MAX, 6 steps). Round 2 then
    found no new line on the cycle: x2 s3 went 42 -> 35, x4 s2 82 -> 71, x4 s3 83 -> 74, and each was still cutting when
    it stopped.
  - So the measured figure is partly my start guess. x1's start (24, against rule A's 11-16) was held the same way;
    the starts here are a similar 1.6-2.1 x rule A's need, so the comparison with x1's 13.78 is like for like, but it is
    not the forms' floor.
- **The exit trip costs a whole trip.** The loop is rotated as in x1 (the n != 1 test at the head of each trip), so
  a call takes ceil(steps / k) + 1 trips, and the exiting trip pays the chain. vec_slope's fixed part per call is 54.6
  ns for x1 (52.4-55.9), 59.7 for x2 (56.8-62.0) and 81.3 for x4 (79.2-84.2). So the per-call ratio is worse than the
  per-iteration ratio, x4 0.62 against the predicted ~0.56. The leftover guarded steps of the last trip are correct, as
  predicted, but they do not come free: they ride in a full trip.

**Diagnostic: the forms with the chain the rule asks for (rungs, NOT sizes, NOT flow output).** Each route's chain is
cut by LUT INIT only (trim_lines.py --partial; same placement, routing and SDF) to the first rung that the sizer's own
rule (size_step.sh: 0.20 and 0.31 merged, race check) re-times as CLEAN. The search goes in steps of 2 from rule A's
"tighten to" (rung_search.sh), so a rung can be one element above the minimum. Then the measured-band GLS on col18.
x2 s1 uses its flow-trimmed route, which already stopped at rule A (28). All give PASS 17/17, EQUIVALENT.

| form | rule-clean chain (s1 / s2 / s3 / s4) | ns / iteration (mean, range) | per call | / x1 rung | / Dyn 9.45 | / Dyn edge 7.6 |
|---|---|---|---|---|---|---|
| x1 (single-loop routes) | 15 / 16 / 11 / 14 | 10.951 (9.826-12.349) | 18555 | 1 | 1.16 | 1.44 |
| x2 | 28 / 28 / 27 / 25 | 8.456 (8.295-8.805) | 14616 | 0.772 / 0.788 | 0.89 | 1.11 |
| x4 | 41 / 46 / 45 / 50 | **5.589** (5.054-6.097) | 10179 | **0.510 / 0.549** | **0.59** | **0.74** |

- x1 s1's rung at 15 gives 11.517 / 19464, which is single-loop's own number for that rung, to the ns.
- These rows show what predicated unrolling gives once the chain is sized to the rule's need, not to E's pricing. With
  a rule-clean chain, x4 is under Dynamatic's GLS edge. With the flow's sizing it is not.
- The gap is a flow issue, the same one single-loop found on x1 (the sizer's and the trim's pricing against a flat E
  row, then the trim's step budget). It is not a property of the form.

### Per form and seed (flow-trimmed is the comparison; GLS at `meas`, col18 17 calls + col_wide 16 calls, expected values from the C)
| form | seed | chain sized -> flow-trimmed | P per trip untrimmed -> trimmed (ps) | ns / iter untrimmed -> **trimmed** | per call trimmed (ns) | col_wide ns / iter trimmed | PASS col18 untr / trim | PASS col_wide untr / trim | / x1 same seed (iter / call) | / v16 (iter / call) | / Dyn 9.45 | / Dyn edge 7.6 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| x2 | 1 | 36 -> 28 | 20160 -> 17611 | 10.098 -> **8.805** | 15180 | 8.829 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.659 / 0.675 | 0.613 / 0.627 | 0.93 | 1.16 |
| x2 | 2 | 42 -> 41 | 20843 -> 20572 | 10.391 -> **10.277** | 17640 | 10.344 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.711 / 0.727 | 0.731 / 0.746 | 1.09 | 1.35 |
| x2 | 3 | 42 -> 35 | 20956 -> 18477 | 10.509 -> **9.266** | 15948 | 9.222 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.638 / 0.655 | 0.669 / 0.684 | 0.98 | 1.22 |
| x2 | 4 | 44 -> 44 | 22551 -> 22467 | 11.284 -> **11.225** | 19164 | 11.230 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.879 / 0.888 | 0.812 / 0.822 | 1.19 | 1.48 |
| x4 | 1 | 82 -> 82 | 32746 -> 32729 | 8.278 -> **8.266** | 14760 | 8.354 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.618 / 0.657 | 0.575 / 0.610 | 0.87 | 1.09 |
| x4 | 2 | 82 -> 71 | 34159 -> 30543 | 8.622 -> **7.713** | 13800 | 7.793 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.534 / 0.569 | 0.549 / 0.583 | 0.82 | 1.01 |
| x4 | 3 | 83 -> 74 | 33113 -> 30594 | 8.382 -> **7.757** | 13860 | 7.818 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.534 / 0.569 | 0.560 / 0.594 | 0.82 | 1.02 |
| x4 | 4 | 84 -> 84 | 32858 -> 32858 | 8.290 -> **8.290** | 14760 | 8.354 | PASS 17/17 / PASS 17/17 | PASS 16/16 / PASS 16/16 | 0.649 / 0.684 | 0.600 / 0.633 | 0.88 | 1.09 |
| x2 | mean | 41.0 -> 37.0 (36-44 -> 28-44) | 21128 -> 19782 | 10.571 -> **9.893** (8.805-11.225) | **16983** (15180-19164) | 9.906 | | | **0.718 / 0.733** | 0.706 / 0.719 | **1.05** | **1.30** |
| x4 | mean | 82.8 -> 77.8 (82-84 -> 71-84) | 33219 -> 31681 | 8.393 -> **8.006** (7.713-8.290) | **14295** (13800-14760) | 8.080 | | | **0.581 / 0.617** | 0.571 / 0.605 | **0.85** | **1.05** |

- **Untrimmed (as sized in place):** x2 10.571 ns per iteration (10.098-11.284), 18102 ns per call; x4 8.393
  (8.278-8.622), 14961.
- "/ x1 same seed" compares with single-loop's flow-trimmed route of the same seed number. That is a different design
  and placement, not a pinned-seed A/B.
- **Reproducibility check:** x4 s4's trim changed nothing. Its fasm and bit are md5-identical to the untrimmed route
  (builds.txt), and its GLS gives the untrimmed numbers to the ps.
- **Identical col_wide rows on different routes:** x4 s1 and s4 have identical col_wide rows (3280 cycles, 8.354)
  although their SDFs differ (annot.sdf 6b4d17b0 / 4a0c6f99). The bench reports latency in 12-ns host cycles, and the
  two P differ by 0.4 % (32729 / 32858 ps), which is under one host cycle on every col_wide call. On col18 they differ
  (8.266 / 8.290).
- **x2 s1's trimmed cycle** carries ulink_a's ack line as two 1516 ps wires (C node -> uack g[0]). That is 3.0 ns of
  the 17.6 ns trip.

### All diagnostic rungs (rule re-run on the rung; GLS col18; research/data/unroll_collatz/rungs/)
| route | rung (chain, elements) | rule re-run (0.20 / 0.31: A margin; E) | GLS col18 | ns / iter | per call |
|---|---|---|---|---|---|
| x1s1 | 15 | clean 0 (A +999 / +531; E +432 / +362) | PASS 17/17 | 11.517 | 19464 |
| x1s2 | 16 | clean 0 (A +1137 / +643; E +326 / +262) | PASS 17/17 | 12.349 | 20808 |
| x1s3 | 11 | clean 0 (A +524 / +31; E +344 / +269) | PASS 17/17 | 10.114 | 17208 |
| x1s4 | 14 | clean 0 (A +714 / +227; E +201 / +179) | PASS 17/17 | 9.826 | 16740 |
| x2s1 | 1 | short 6 (A -6638 / -7656; E -2148 / -2663) | PASS 17/17 | 4.919 | 8796 |
| x2s2 | 25 | short 1 (A +859 / -116; E +337 / +311) | PASS 17/17 | 7.879 | 13668 |
| x2s2 | 28 | clean 0 (A +1672 / +697; E +337 / +311) | PASS 17/17 | 8.295 | 14364 |
| x2s3 | 27 | clean 0 (A +1265 / +251; E +643 / +561) | PASS 17/17 | 8.323 | 14400 |
| x2s4 | 25 | clean 0 (A +1609 / +593; E +88 / +24) | PASS 17/17 | 8.399 | 14520 |
| x4s1 | 1 | short 6 (A -9814 / -11301; E -1559 / -1982) | FAIL 6/17 | NA | NA (a hang) |
| x4s1 | 41 | clean 0 (A +1882 / +395; E +585 / +562) | PASS 17/17 | 5.054 | 9288 |
| x4s2 | 46 | clean 0 (A +2181 / +529; E +931 / +817) | PASS 17/17 | 5.781 | 10512 |
| x4s3 | 45 | clean 0 (A +2219 / +582; E +594 / +521) | PASS 17/17 | 5.424 | 9936 |
| x4s4 | 50 | clean 0 (A +2300 / +627; E +135 / +54) | PASS 17/17 | 6.097 | 10980 |

The short rungs (x2 s2 25, x2 s1 1, x4 s1 1) are measurements, not sizes. CLAUDE.md: the rule stays the gate until
the board-fidelity GLS reproduces the board.

### Negative controls
| control | what it is | col18 | col_wide | could it fail? |
|---|---|---|---|---|
| wrong increment, routed | ctl_x2_inc2.v (x2 with `steps += 2` on every continuing trip), built as x2 s1 (seed 1, start_x2.vh, sizer: ULOOP 44, sdf 9a588292), measured-band GLS | **FAIL 11/17** | **FAIL 10/16** | yes, and it did. The 6 wrong col18 calls are exactly the odd step counts, each one too high (0x6f -> 0x70, 0x105 -> 0x106, 1 -> 2, 0xf -> 0x10, 0xdf -> 0xe0, 0xa1 -> 0xa2). EQUIVALENT, no hang |
| chain cut to 1, x4 | x4 s1's route with uloop's chain at 1 element by LUT INIT (rule: short 6, A -9.8 / -11.3 ns) | **FAIL 6/17** (1 hang, wrong answers) | not run | yes, and it did. Four steps of data (12.5-14.3 ns at 0.31) outrun what the ring's handshake hides |
| chain cut to 1, x2 | x2 s1's route, chain at 1 element (rule: short 6, A -6.6 / -7.7 ns) | PASS 17/17 (4.919 ns / iter) | not run | yes, and it did not: as in single-loop, ulink_a's latch closes a full four-phase phase after its request (bd_link.v: it closes when its node falls), so two steps of data still land in this GLS (no scatter). The rule says short and stays the gate |
| RTL, wrong increment / no hold | ctl_x2_inc2.v, ctl_x2_nohold.v (`n2 = step(n1)` always), ctl_x4_inc4.v (`steps += 4` always), zero-delay RTL on the cells' models | FAIL 11/17, 11/17, 4/17 | FAIL 10/16, 10/16, 4/16 | yes (rtl_results.txt) |

The two timing controls bracket the testbed. At x2 the matched delay is not needed in this GLS: the ring's handshake
already covers two steps. At x4 it is needed: four steps do not fit inside the handshake. The rule-clean x4 rungs (41-50)
pass and the 1-element rung fails.

### Method as run
- **Design:** collatz_x2.v and collatz_x4.v, hand-written in collatz_single.v's style. Module bdc_collatz is
  byte-identical to collatz_single.v except DELAY_ULOOP's default. Only uloop's combinational body changes: the owner's
  predicated form with bdc's step expressions. The loop is rotated as in x1: the n != 1 test sits at the head of the trip
  on the merged n, stored in ulink_a and read by the steer. A continuing trip adds 1..k, the exiting trip adds 0, and an
  entry with n == 1 returns 0 as collatz.c's while does. cells/rtl/ is unchanged.
- **RTL first** (research/tools/unroll_collatz/rtl.sh, tb_rtl.v; the cells' models with a zero-delay datapath): x1, x2
  and x4 all PASS 17/17 on col18 and 16/16 on col_wide_rev, with expected values from kernel_oracle.sh (the C,
  compiled, with the bench's n & 0xFFFF mask).
- **Build:** research/tools/unroll_collatz/build.sh is single_loop's build.sh, copied and parameterized by form. It
  uses build_bench.sh through the BD_KERNEL_V patch, lane2.sh's board flags, NEXTPNR_SEED 1-4, --freq 83, flow v18's
  export line, and nextpnr's in-place sizer (size_step.sh).
  - The two v18 task patches (twoport gls_rule_portb, padstall corner_audit) are applied in the worktree, as
    single-loop's were. They are not committed.
  - Start sizes: start_x2.vh / start_x4.vh are start.vh with ULOOP 44 / 84. Every route ended clean in the sizer
    (routes/NAME_sizer_rounds.txt). Bench clock 86.2-97.0 MHz against the 83 MHz bar.
- **Flow trim:** flowtrim.sh is single_loop's, copied and parameterized by route name. It extracts auto_size.sh's own
  functions verbatim and runs `rule 0`, `race_check 0` (no latch-fed steer race on any route) and `final 0` under v18's
  line (flowtrim/NAME_*).
- **GLS:** gls.sh is single_loop's, copied, with a col18 / wide argument. It runs margin_gate.sh at `meas` with the
  bits-decoded netlist, GATE_ANNOTATE=1, expected values from the C, 2 runs per call and GATE_TBATCH 60 us. ns per
  iteration comes from vec_slope.py on run.log; per call is lat_call_sum_ns (latmin x 12 ns, summed).
- **col_wide** is research/data/ouredge/col_wide_rev.hex, item 64's 16 calls in reverse order (as asked). The forward
  order, which hung one ouredge rung out of reset, was not run.
- **Toolchain:** cells/verify/toolchain.sh was run before the first build: 10/10 ok, nextpnr sha256 8eb763d9512916cd
  ($SHARED/research_tc/npnr_a18; build_bench.sh runs the copy at $SHARED/npnr/tc/a18 that npnr_a18's export.sh puts on
  PATH, with the same sha256 and also 10/10; toolchain.txt).
- **Scheduling:** builds 4 at a time; GLS and flow-trim jobs through a 4-slot lock. For 30 minutes the first slot
  script let later jobs overtake the x4 GLS runs; it was replaced (by mv) with a first-come one. No result depends on
  the order.

### Not done
- Dynamatic on the unrolled source (PROGRAM item 3's second column).
- The prjxray min / max corner columns and scatter corners on these routes.
- col_wide in item 64's forward order, and col_wide on the diagnostic rungs and the chain-cut controls.
- A rebuild of each form from a start near rule A's need, which would show what the flow's own sizer and trim make of a
  better start. The rungs measure the same thing on the same placement, but they are not flow output.
- The board.

Files: research/data/unroll_collatz/ (collatz_x2.v, collatz_x4.v, the ctl_*.v controls, start_x2.vh / start_x4.vh,
rtl_results.txt, builds.txt, toolchain.txt, routes/, rules/, flowtrim/, gls/, rungs/) and research/tools/unroll_collatz/
(build.sh, gls.sh, flowtrim.sh, trim_rungs.sh, rung_search.sh, rtl.sh, tb_rtl.v, keep.sh, collect.py, table.py).
Scratch, not in git: /tmp/bot/runs/unr (hw/, gls/, ft/, sizer/, rulechk/, rtl/).

## Dynamatic on the same unrolled source (PROGRAM item 3): PREDICTION (written 2026-12-04 17:58 UTC, by the research session, before any build)

**Input:** the same predicated form, written in C (collatz_x2.c / collatz_x4.c, the owner's expression; the result
must equal collatz.c's on every call).

**Flow:** Dynamatic's own, as for the 38 (research/tools/dyn38: front, export, dynamatic_est cycles, route at 4 placer
seeds, GLS edge at the measured band).

**Model.** Dynamatic's rolled collatz runs 1.00 cycle per iteration (dynamatic_ref.tsv), so the whole body is in its
clock:
- Its GLS edge is about 7.6 ns per iteration (item 64; compare.txt: 9.45 x 0.804).
- Unrolling keeps one trip per cycle and lengthens the clock by the extra steps' logic. The helper measured that
  logic on our side (rule A's data peak, same fabric, same operators): +4.2 ns for the second step, +2.4 for each of
  the third and fourth (the adders overlap). Dynamatic's synchronous STA sees the same logic.
- Its per-trip overhead is small: flip-flop, compare and steer, about 3-4 ns of the 7.6. So it gains less than we do
  at x2, and about as much at x4.

| form | Dynamatic, ns per iteration at its GLS edge | / rolled | ours (measured, flow-trimmed) | ours / Dynamatic |
|---|---|---|---|---|
| x1 | 7.6 (item 64; dynedge38_a will re-measure it) | 1 | 13.78 | 1.81 |
| x2 | **5.9** (5.3-6.8) | 0.78 | 9.89 | **1.68** |
| x4 | **4.2** (3.6-5.0) | 0.55 | 8.01 | **1.93** |

**Reading:** if this holds, unrolling helps both sides about equally. Our ratio moves from 1.81 to about 1.7 at x2,
and back toward 1.9 at x4. The flow's trim, not the form, is what holds our x4 (rung diagnostic 5.59 ns, which would be
about 1.33). The prediction is wrong in our favour if Dynamatic's II rises above 1 cycle per trip (on-merges buffers
on the longer body), or if its 3n+1 as two adders (shli, addi, addi) grows faster than our one carry chain.

## Dynamatic on the same unrolled source: RESULT (added 2026-12-04 19:27 UTC by the helper; worktree /tmp/bot/wt_dynu, scratch /tmp/bot/runs/dynu)

**Dynamatic does not gain from the predicated source. It loses.** Built by its own flow from the same C, with 4 placer
seeds per form, at its measured-band GLS edge on col18:
- x2 runs 8.98 ns per iteration (8.37-9.69), 1.13 x its rolled collatz;
- x4 runs 12.22 ns per iteration (11.80-12.50), 1.54 x rolled;
- rolled collatz, through the same pipeline, runs 7.96 (7.46-8.37). That is item 64's dynsil edge to the ps on all
  four seeds.

**Ours / Dynamatic, both from the same input:** x1 1.73, x2 1.10, x4 0.66 per iteration. Per col18 call set the
figures are 1.77, 1.16 and 0.71. Against Dynamatic on its default (rolled) input, our x2 is 1.24 and our x4 1.01 (per
call set: 1.30 and 1.09).

The prediction was x2 5.9 ns (5.3-6.8) and x4 4.2 (3.6-5.0), giving ours / Dynamatic 1.68 / 1.93. Both
measurements are far outside the ranges: 1.52 x and 2.91 x the point predictions. The error favours us, through the
mechanism the prediction named as the risk: Dynamatic's II rose above 1 cycle per trip.

On col_wide (item 64's 16 calls, reversed, with our bench's n & 0xFFFF), the same routes give x2 9.01 and x4 12.26
ns per iteration, against 7.93 rolled. Ours / Dynamatic there is 1.10 and 0.66 again.

### Where it departs from the prediction, and why
- **Cycles: 3 per trip at x2 and 7 at x4, not 1.** The estimator gives 2.998 and 6.983 cycles per header execution
  (back-edge intervals: 3 and 7 on every trip). Per step that is 1.5005 and 1.7531 (least squares of the 17 calls'
  cycles on their steps; rolled 1.0000). The GLS judge counts the same cycles on every passing run (wrong_cycles 0).
- **Why the trips are long: one basic block per guard, and on-merges buffers every block.**
  - Dynamatic's frontend (bdc/frontend.sh, compile.sh's LLVM pass list) keeps each guard `d ? n : step(n)` as a
    branch. The loop body becomes 3 basic blocks at x2 and 7 at x4 (rolled: 1).
  - The cause is in LLVM's canonicalization, compile.sh's opt pass list. Traced pass by pass with the same opt on
    collatz_x2sel, the first simplifycfg turns each step's parity if/else into a select. It leaves the guard as a
    branch, with step(n1) moved into the guard's false arm, so the loop body has 3 blocks. Which simplifycfg rule
    makes that choice was not traced.
  - The phrasing of the C does not matter. collatz_x2sel.c / collatz_x4sel.c compute every step unconditionally and
    then select. Their clang.opt.ll and handshake_transformed.mlir are identical to the literal form's, apart from the
    function name, and so are their estimator cycles (2458 / 2878).
  - On-merges is the buffer placement of the headline's 38 kernels, dynsil and dyn38. It puts a one-slot
    DV-breaking buffer plus an R-breaking one (ONE_SLOT_BREAK_DV, ONE_SLOT_BREAK_R) at the merges of every block.
    That is 10 / 24 / 70 slots for x1 / x2 / x4, and each block of the trip costs a cycle.
- **The clock got shorter, not longer.** Each cycle still holds at most one step:
  - The critical path in Dynamatic's timing model is the same 19.52 ns for all three forms: fork, shli, addi, addi
    (3n+1), select, cmpi, cond_br, control_merge valid, mux, and the ready back. Its period estimate is 15.48 ns for
    all three.
  - Routed, the circuit is shorter where the prediction expected +4.2 ns per extra step:
    - nextpnr's period: 12.96 ns (x2) and 13.82 (x4), against 15.29 rolled;
    - STA at the GLS band: 9.44 and 9.63 ns, against 10.35;
    - GLS edge: 5.98 ns (5.58-6.46) and 6.97 (6.73-7.13), against 7.96.
  - The edge also sits further under STA: 0.633 and 0.724 of it, against 0.769 rolled.
  - The STA paths: x2 s1 is FF, 2 LUTs, 7 CARRY4 (3n+1), 2 LUTs and MUXF7/F8 (the select), then 6 LUTs of compare
    and handshake into a flop CE: one step. x4 s1's path has no carry chain. It is 8 LUTs and 2 muxes with 8.9 ns of
    routing, the handshake control of a 1684-LUT circuit (rolled 549, x2 839).
- **Per trip,** Dynamatic's x2 takes 17.9 ns (3 x 5.98) against our 19.8 (flow-trimmed P). Its x4 takes 48.7 ns
  (7 x 6.97) against our 31.7. Each of Dynamatic's guard blocks costs a full clock. Our guards are a mux inside one
  matched chain.
- **What could change this (not built here):** Dynamatic's MILP placements (fpga20 / fpl22) need Gurobi or CBC, and
  this build has neither. The estimator's lower bound for any buffer placement is 1 cycle per trip (the bb1
  recurrence). A MILP placement could reach it by chaining the steps in one longer clock, which is the circuit the
  prediction modelled. Every Dynamatic figure in this project is on-merges, the rolled 7.96 and the 38-kernel
  headline included, so this comparison is like for like. It is not a bound on what Dynamatic could do with a
  solver.

### Per route (col18, 17 calls; measured-band GLS; edge38.sh's definitions; every result against the C)
| kernel | seed | status | nextpnr period (ns) | STA at the GLS band (ps) | GLS edge (ps) | first fail (ps) | edge / STA | 0.5 x STA | flip | runs | cycles (call set, summed) | cycles / iter | cycles / trip | ns / iter at edge | ns / trip | call-set total at edge (ns) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| collatz | 1 | OK | 15.122 | 10322.8 | 7455 | 7430 | 0.722 | FAIL | ok | 47 | 1648 | 1.0000 | 1.000 | 7.455 | 7.455 | 12286 |
| collatz | 2 | OK | 15.389 | 10443.6 | 7755 | 7730 | 0.743 | FAIL | ok | 47 | 1648 | 1.0000 | 1.000 | 7.755 | 7.755 | 12780 |
| collatz | 3 | OK | 15.342 | 10335.9 | 8370 | 8345 | 0.810 | FAIL | ok | 39 | 1648 | 1.0000 | 1.000 | 8.370 | 8.370 | 13794 |
| collatz | 4 | OK | 15.323 | 10307.8 | 8250 | 8240 | 0.800 | FAIL | ok | 51 | 1648 | 1.0000 | 1.000 | 8.250 | 8.250 | 13596 |
| collatz_x2 | 1 | OK | 13.063 | 10123.3 | 6455 | 6430 | 0.638 | FAIL | ok | 58 | 2458 | 1.5005 | 2.998 | 9.686 | 19.352 | 15866 |
| collatz_x2 | 2 | OK | 13.351 | 9357.1 | 5575 | 5550 | 0.596 | FAIL | ok | 52 | 2458 | 1.5005 | 2.998 | 8.365 | 16.714 | 13703 |
| collatz_x2 | 3 | OK | 12.912 | 9208.2 | 6105 | 6080 | 0.663 | FAIL | ok | 58 | 2458 | 1.5005 | 2.998 | 9.161 | 18.303 | 15006 |
| collatz_x2 | 4 | OK | 12.509 | 9090.5 | 5790 | 5765 | 0.637 | FAIL | ok | 42 | 2458 | 1.5005 | 2.998 | 8.688 | 17.358 | 14232 |
| collatz_x4 | 1 | OK | 13.864 | 9902.0 | 7130 | 7105 | 0.720 | FAIL | ok | 34 | 2878 | 1.7531 | 6.983 | 12.500 | 49.789 | 20520 |
| collatz_x4 | 2 | OK | 13.106 | 9276.0 | 6910 | 6885 | 0.745 | FAIL | ok | 42 | 2878 | 1.7531 | 6.983 | 12.114 | 48.253 | 19887 |
| collatz_x4 | 3 | OK | 14.231 | 9583.7 | 7115 | 7090 | 0.742 | FAIL | ok | 44 | 2878 | 1.7531 | 6.983 | 12.473 | 49.684 | 20477 |
| collatz_x4 | 4 | OK | 14.079 | 9751.8 | 6730 | 6705 | 0.690 | FAIL | ok | 56 | 2878 | 1.7531 | 6.983 | 11.798 | 46.996 | 19369 |

The 0.5 x STA control FAILs on all 12 routes, and the flip check (one expected value flipped on EDGE's run) fails
exactly that call on all 12. At the first failing period the circuits fail as circuits, with the harness intact:
- x2 s2: call 2 gives 0x5c against the C's 0x76 (140 cycles against 179), and call 5 hangs;
- x4 s1: call 16 gives 0x81 against 0xa1;
- x4 s3: call 5 gives 0xa2 against 0xaa;
- x4 s2: call 16 hangs; rolled s1: call 4 hangs.
- Some routes fail only at a later META_SEED of the flop model:
  - x2 s1 (META_SEED 2): call 15 gives 0xed against 0xdf;
  - x4 s4 (META_SEED 2): call 2 gives 0x37 against 0x76;
  - x2 s3 (META_SEED 1): call 16 hangs;
  - x2 s4 (META_SEED 1): call 0 hangs.
- routes/K_sS/firstfail_*.judge has each one.

### Against the prediction, and ours / Dynamatic
| form | Dynamatic GLS edge (ps) | cycles / iter | **Dynamatic ns / iter at edge** (mean, range) | predicted | / rolled | ours, flow-trimmed (ns / iter) | **ours / Dyn, same input** | ours / Dyn rolled | Dyn call-set total (ns) | ours (lat_call_sum_ns) | ours / Dyn per call set, same input |
|---|---|---|---|---|---|---|---|---|---|---|---|
| x1 (rolled) | 7958 (7455-8370) | 1.0000 | **7.957** (7.455-8.370) | 7.6 | 1 | 13.78 | **1.73** | 1.73 | 13114 (12286-13794) | 23169 | 1.77 |
| x2 | 5981 (5575-6455) | 1.5005 | **8.975** (8.365-9.686) | 5.9 (5.3-6.8) | 1.13 | 9.893 | **1.10** (predicted 1.68) | 1.24 | 14702 (13703-15866) | 16983 | 1.16 |
| x4 | 6971 (6730-7130) | 1.7531 | **12.221** (11.798-12.500) | 4.2 (3.6-5.0) | 1.54 | 8.006 | **0.66** (predicted 1.93) | 1.01 | 20063 (19369-20520) | 14295 | 0.71 |

- Ratios are of the means. The call-set totals are the 17 col18 calls summed. Dynamatic's is cycles x edge, from the
  start token to the end token. Ours is lat_call_sum_ns, which also carries the bench's fixed part per call (entry,
  exit, synchronizers, in 12 ns host cycles), so the per-call ratios lean slightly against us.
- With our diagnostic rungs (rule-clean chains, NOT flow output; RESULT above: 10.951 / 8.456 / 5.589), ours /
  Dynamatic on the same input would be 1.38 / 0.94 / 0.46.
- The x1 reference: the prediction took the headline routes' 9.45 x 0.804 = 7.6. Like for like (the same pipeline,
  this toolchain, 4 seeds), it is 7.957. That moves the rolled ratio from 1.81 to 1.73.

### col_wide (the same 12 routes; 16 calls: col_wide_rev_m16.hex, i.e. item 64's calls reversed with n & 0xFFFF, the calls our bench ran)
| form | Dynamatic GLS edge (ps) | cycles / iter | **Dynamatic ns / iter at edge** | / rolled | ours, flow-trimmed col_wide (ns / iter) | **ours / Dyn, same input** | ours / Dyn rolled | Dyn call-set total (ns) | ours (lat_call_sum_ns) | ours / Dyn per call set, same input |
|---|---|---|---|---|---|---|---|---|---|---|
| x1 (rolled) | 7930 (7455-8370) | 1.0000 | **7.930** (7.455-8.370) | 1 | not run | - | - | 16938 (15924-17878) | not run | - |
| x2 | 6006 (5575-6405) | 1.5006 | **9.013** (8.366-9.612) | 1.14 | 9.906 | **1.10** | 1.25 | 19166 (17790-20438) | 21771 | 1.14 |
| x4 | 6974 (6490-7330) | 1.7579 | **12.259** (11.409-12.885) | 1.55 | 8.080 | **0.66** | 1.02 | 26026 (24221-27356) | 18120 | 0.70 |

- Per route (research/data/unroll_collatz/dyn/table_wide.md), every route passes both controls: 0.5 x STA FAILs and
  the flip check is ok on all 12. Every route also passed the zero-delay RTL check on these calls.
- The col_wide edge equals col18's on 6 of 12 routes (rolled s1-s3, x2 s2, x2 s4, x4 s3). It differs on the other
  six: rolled s4 -110 ps, x2 s1 -50, x2 s3 +150, x4 s1 +200, x4 s2 +50, x4 s4 -240.
- Ours on col_wide: the RESULT above's trimmed col_wide column (gls/x*s*_trim.wide.txt), 16/16 PASS on every route.

### Checks
- **The C** (research/tools/unroll_collatz/dyn_ccheck.sh: gcc -O1 -fwrapv, as oracle.sh) checks collatz_x2.c,
  collatz_x4.c and both select variants against kernels/collatz/collatz.c. They agree on every call of col18 (17),
  of col_wide_rev with n & 0xFFFF (16), and on every n in 1..65535: 0 differ. On top of that, dynamatic_est.py checks
  each call against the C, exp38.py checks the C oracle against the estimator's C column, and the GLS judge checks
  every call of every run against vec.exp from the C.
- **The rolled pipeline reproduces item 64.** dyn_front.sh on collatz gives hw.mlir md5 c51ac076, the headline's
  record. bdc/frontend.sh collatz reproduces the suite's fixture (build/frontend, gitignored) byte for byte. run38.sh
  then reproduces dynsil's STA (10322.8 / 10443.6 / 10335.9 / 10307.8 ps) and edges (7455 / 7755 / 8370 / 8250, first
  fails 7430 / 7730 / 8345 / 8240) on all four seeds, including s4's three passes below its first fail (8140, 8030,
  8005).
- **Route identity is the fasm, not the .bit.** Two builds of rolled s1 have md5-identical fasm and SDF but
  different .bit md5s: the header carries the frames file's path, and the rest of the file is byte-identical.
  routes/K_sS/fasm_md5.txt records the fasm.
- **Every route:** zero-delay RTL harness check PASS, fasm_audit, VERDICT EQUIVALENT (netlist decoded from the
  bits), xray_delay nocell 0 / fasm2net lost 0, and ANNOTATE_DONE with 0 SDF warning or error lines.
- **Toolchain:** cells/verify/toolchain.sh was run before the first build: 10/10 ok on the image's
  /home/afpga/dev2/lib/fpgatoolchain/openxc7/bin/nextpnr-xilinx, sha256 6e5d224472232d5d (the one dynedge38 uses).
  build38.sh re-ran it on every build, and all 12 routes' toolchain.txt show 10/10 ok, 6e5d224472232d5d. Dynamatic's
  routes use the image toolchain, as dynsil (item 64) and dynedge38 did. Our side's RESULT above is on a18
  (8eb763d9512916cd).

### Method as run
- **Source:** research/data/unroll_collatz/dyn/collatz_x2.c and collatz_x4.c (+ .h), the owner's expressions with
  collatz.c's step() as a static function. Entry n == 1 returns 0. The select variants collatz_x2sel.c /
  collatz_x4sel.c were used only to show that the phrasing does not matter.
- **Frontend:** bdc/frontend.sh K, unchanged, reached through local, uncommitted worktree symlinks kernels/K ->
  ../research/data/unroll_collatz/dyn and dynamatic -> /home/afpga/dynamatic.
- **dynamatic-opt and checks:** research/tools/unroll_collatz/dyn_front.sh, a copy of dyn38/front.sh. It skips only
  the hw.mlir md5 record check (these circuits have no record) and gives collatz_x2 / x4 col18. DYNU_VEC overrides the
  vector file. hw.mlir md5: x2 5df960a9, x4 1fe66f23. dyn_vsim clean, 17 calls, 0 differ.
- **Route, GLS, edge:** research/tools/dyn38/run38.sh, used as is: build38 (--freq 250, --seed S), gls38 (fid model,
  band 0.2305, CARRY4 0.365, SELMUX2_1 0.32, FF 0.40), edge38 (ladder, refinement over META_SEED 0-2, controls). It
  was launched by dyn_launch.sh with taskset, 4 cores and DYN38_J=4 per route. The 8 unrolled routes ran at once,
  and the 4 rolled ones started as cores came free. A scratch scheduler (not committed) started the 12 col_wide
  searches the same way.
- **col_wide:** dyn_vecset.sh puts a second call set on the same route and GLS image (exp38 + a zero-delay RTL check)
  and dyn_wide.sh runs edge38.sh on it. The calls are col_wide_rev_m16.hex, which is
  research/data/ouredge/col_wide_rev.hex with n & 0xFFFF: the same calls our side's bench ran.
- **Tables:** dyn_table.py, and dyn_collect.sh copies the small files into research/data/unroll_collatz/dyn/
  (front/, routes/, table*.md / .tsv).
- **Wall time:** an x2 GLS run took about 90 s and an x4 run about 180 s, at 4 at once per route. An edge search took
  16-25 min for x2, 30-42 min for x4 and 4-7 min for rolled.

### Not done
- Dynamatic's MILP buffer placements (no solver in this build). A MILP placement is what could give it 1 cycle per
  trip from this source.
- The prjxray min / max corners, scatter, and the board for these circuits.
- col_wide in item 64's forward order. Unmasked col_wide calls are not the calls our bench ran.
- Our x1 (single-loop) on col_wide: not run, so the x1 col_wide ratio is not formed.

**Correction (research session, 2026-12-04):** the Dynamatic PREDICTION header says "written 17:58 UTC". Its commit
(fbb3261ecb) is at 17:48:50 UTC: the time in the header was estimated, not read from `date -u`. It was written before
any Dynamatic build either way (the helper's first frontend run is after 17:49).
