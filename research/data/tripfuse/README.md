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

## RESULT so far (2026-12-12 20:05 UTC): seed-1 pilots, shipped -- the prediction fails; the edge is the open question

Local, worktree at 48ddba26dc, this directory's tripfuse_a.sh run as tasks 9 / 13 (npnr_a18 8eb763d9512916cd):

| route | P (ps) arm / v27 | lat_call_sum_ns arm / v27 | cycle: chain / inter-wire / other (ps), arm vs v27 |
|---|---|---|---|
| collatz s1 | 44038 / 35663 | 19410 / 15510 (+25 %) | 38718 / 4624 / 696 vs 14755 / 15424 / 5484 |
| collatz64 s1 (it 0) | 46774 / 47392 | (running) | 39656 / 6302 / 816 vs 21822 / 18620 / 6950 |

- The cycle has 4-5 units left (v27: 26), and its handshake share fell from 21-26 ns to 5-7 ns, but the trip's lines
  (region uori2 42-46 elements + the result folink 73, bound by rule E at the exit steer ucond_br7) grew by the same.
- Why the line is long (collatz64 s1, the rule at the final sizes, rule_0.31/verify.txt): rule E at ucond_br7 is timed
  from the trip's input link ulink_n9: the select (the exit bit, through all four copies) arrives at latest 14906 ps
  (data at band 0.31, CARRY4 0.48); the request's earliest is 18833 ps (lines at 0.20) and must beat 1.1 x / 0.9 x of it.
  So the shipped trip line carries about 1.9 x the trip's data path. In v27's form most of the cycle was request wire
  and cells between units, which the sizing rule does not multiply.
- Dynamatic's collatz64 (same K = 4 input) runs its whole trip in one cycle: edge 14.6-16.3 ns at the measured band
  (dyn_v26.tsv), against our v26 edge ~39-45 ns per trip (ours_v26.tsv: ship / edge 0.76-0.94).
- The edge question: at the knife edge (measured band, no guard) the arm's trip line should fall toward the data path
  (~11-12 ns at the measured band) while v26's edge removed only 6-24 %. If so, the arm is a structural gain in the
  owner's headline (both at the GLS edge) and a loss in the shipped column: the margin our sizing leaves (ship / edge)
  would grow. Next: seeds 2-4 of both (running), then research/tools/ouredge/edge_task.sh on the arm's routes.
- RTL against the C under the arm: 16 / 18 non-memory fixtures PASS (x2 and x4); ipow and sqrtsub HANG. Bisected:
  BDC_CAST_FUSE alone, the caps alone, sibling fusion alone all PASS; caps 64 + sibling fusion HANG on both. Cause
  (fixed in b8e47a3f7d, under the knob only): the ring merge left a fork whole when its readers were already in its
  producer's region, so the region waited on its own result through it (sqrtsub: addi -> fork -> cmpi in one 34-op
  region); two such forks each blocked the other's split. Such forks are now split, and _fusion_deadlocks refuses any
  build with a same-firing cycle through a region (bdc/test_trip_fusion.py). After the fix: ipow 17/17, sqrtsub 13/13
  PASS; the fix changes 8 headline netlists (fill ipow iterative_division iterative_sqrt share_test_2 sqrtsub, u4 fold64
  quadrec), not collatz / collatz64.

## 4-seed shipped result and the edge's limit (2026-12-12 ~20:50 UTC)

| kernel (seeds) | lat_call_sum_ns arm mean (range) | v27 mean (range) | change | luts arm / v27 |
|---|---|---|---|---|
| collatz (1-4) | 18740 (16368-20640) | 15501 (14874-16422) | +20.9 % | 1805 / 2665 (-32 %) |
| collatz64 (2-4) | 54310 (50628-56742) | 50358 (49782-51078) | +7.8 % | 2538 / 4131 (-39 %) |

collatz64 s1 is being rerun (the first run was killed by mistake at search iteration 2). The arm loses as shipped on
both kernels the prediction expected the most from.

The edge (research/tools/ouredge/edge_task.sh on the arm's collatz s1): the trip's long lines are the region's result
fork-output links (ulink_n94_folink 73 elements / 18.8 ns, n95 66 / 17.3 ns), which are LUT1 lines that no LUT INIT can
shorten ("trim: kept" in corner_audit's lines.tsv), so the ladder moves only the region's own line (uori2, 42) and a
few short ones. The edge this method can measure on the arm's routes is therefore capped near ship; it does not answer
whether one fused trip would be fast at the edge. Answering that needs the folinks shortened by a rebuild (a different
route, so not the ouredge method) or the sizer putting the rule-E delay on a trimmable line.

## The GLS edge (2026-12-12 20:49 UTC): negative too

edge_task.sh on the arm's collatz s1 (files in edge_collatz_s1/): EDGE = d4 (lat 18972 ns, META 0 / 1 / 2 PASS),
FIRST_FAIL = d5 (16/17 MISMATCH); edge / ship 0.995. v26's collatz s1 at its edge: 10776 (edge / ship 0.719; s1-4
10368-11232). The arm is 76 % slower than v26 at the edge, against +21 % shipped. Its cycle runs through the fork-output
links (LUT1 lines, untrimmable) bound by rule E at the exit steers; the rule's rebuild proposal at the measured band,
every guard off and every line movable (kereb_lines.tsv), keeps them at 70 / 63 of 73 / 66. The v26 form's edge slack
came from many short lines, each rounded up and guarded; one long trip line has little to give.

**Verdict:** one fused region per unrolled trip makes collatz slower in both columns. Prediction (2) fails. The farm A/B
(tripfuse_a) gives the other 33 kernels' shipped numbers and LUTs; nothing more is planned for the arm.

## Why the arm's cycle is so long, and arm B (fork-output fast fall): PREDICTION (written 2026-12-12 ~21:00 UTC, before any build)

The arm's collatz s1 critical cycle (t9's auto/cyc_0.txt) is NOT the trip ring: it is the fork-output link
ulink_n94_folink's own handshake loop -- chain 37474 ps over 146 elements, its 73-element line traversed rising and then
falling (a fork-output link has no fast request fall: BDC_FORK_OUT_FASTFALL, lever 9, never adopted), plus the exit
steer's join and the false-result link: P 44038 = chain 38718 + wire 4624 + other 696. In v27 the folinks on critical
cycles are 3-7 elements (suite_v27 cyc_0 files), so the slow fall costs ~1 ns there and is no general lever.

Arm B = the arm + BDC_FORK_OUT_FASTFALL=1 (RFAST on every fork-output link; tighten.py rule F audits the next rise).
Local pilots, tripfuse_b.sh (this directory), tasks 9 (collatz s1) and 14 (collatz64 s2), at HEAD after db5f80f156:
1. Correctness: PASS 4/4 rule-clean EQUIVALENT on both.
2. The folink loop stops binding (its fall is one hop: ~18.7 ns off that loop); the trip ring becomes critical: the
   region's line + the folink's rise + the steer / mux / links, about v27's P. collatz s1 P 31-40 ns (A 44.0, v27 35.7),
   lat_call_sum_ns 14-18 us (A 19.4, v27 15.5); collatz64 s2 P 38-48 ns (A 49.4, v27 47.6).
3. So B is level with v27 within -10 .. +10 % on collatz and collatz64 as shipped, not the -20 .. -40 % the arm
   predicted. If B beats v27 by more than 10 % on both, trip fusion is alive (and the folink fall was the whole story).

## Arm B result (2026-12-12 21:20 UTC): fails its prediction; the lead is closed

| route | P (ps) | lat_call_sum_ns | vs v27 | critical cycle |
|---|---|---|---|---|
| collatz s1, B | 41012 | 17946 | +15.7 % (A +25.1 %) | ucontrol_merge0_rlink's loop: 61 el rising + falling (33.4 ns) |
| collatz64 s2, B | 217922 | 241602 | 4.7x | the same rlink, padded to 402 el by the in-place sizer (210.7 ns) |

collatz64 with arm A over all 4 seeds (s1 rerun 52248): mean 53794 vs v27 50470, +6.6 %.

Fast fall on the fork-output links moves the trip's line to the next link without one (the control merge's result
link), whose loop then traverses it twice; on collatz64 s2 the sizer padded that link without bound and the rule still
called the route clean (PASS 4/4 draws, EQUIVALENT) -- a correct, terrible route. Trip fusion is closed: every arm is
slower than v27 shipped and, on the one route measured, much slower at the edge.

## The runaway pad, and arm C (CA_PAD_SLOPE): PREDICTION (written 2026-12-12 23:34 UTC, before any build)

sqrtsub s1's runaway, rebuilt here byte for byte (sdf 5c044b31) and ruled at the measured band: the binding row is rule E
at the exit steer ucond_br7, launched at the select's own fork-output link controller (ulink_n77_folink), and it
"depends on" ucontrol_merge0_rlink for 2664 ps over 205 elements (13 ps per element) and on ulink_n77_folink for 627 ps
over 3 (~210). corner_audit's pad_target pads the row's attributed knob, else the line of largest slope -- and rule E's
slope is floored at its nominal 0.97, so the weak line ties and wins on total dependency; credit() then counts its
observed 0.05 per ps and the loop adds up to 200 elements per round. collatz's n94 folink (73) is the same shape at
half the select link's slope (0.38 vs 0.77).

corner_audit.py CA_PAD_SLOPE=R (opt-in; unset, the rule's outputs are byte-identical on two routes, checked): where the
chosen line's observed slope is below R x the best candidate's, pad the best. Arm C = arm + CA_PAD_SLOPE=0.5
(tripfuse_c.sh), local pilots at the head after this commit, tasks 121 (sqrtsub s1) and 9 (collatz s1):
1. PASS 4/4 rule-clean EQUIVALENT on both.
2. sqrtsub s1: no runaway (ucontrol_merge0_rlink < 20 elements); P 27-34 ns (the arm's other seeds 28.5-32.8; arm A s1
   115.8; v28 34.4).
3. collatz s1: the exit steers' rows padded on the select's link instead of n94 / n95; P 30-38 ns (arm A 44.0, v27
   35.7), lat_call_sum_ns 14-17.5 us (A 19.4, v27 15.5).

## Arm C result (2026-12-12 23:57 UTC): a no-op -- the premise was read off the wrong route

Both pilots shipped exactly arm A's routes: sqrtsub s1 P 115752, sdf 5c044b31; collatz s1 P 44038, sdf 19e981b3 (the
same sdf ids as A). The knob never fired: no "[CA_PAD_SLOPE: not ...]" in any round's ca_*.txt. Re-running round 1's rule
(band 0.31, the sizer's environment) on the saved round-1 route of A's sqrtsub s1 rebuild (lp/diag_sq; round-1 report
identical to the sizer's but for paths), with a debug print of pad_target's candidates: every exit-steer E row has
exactly ONE candidate line --
- E ucond_br7 (LUT5/A1, LUT6/A1): ucontrol_merge0_rlink only, sens 53 ps for a 351 ps probe (observed 0.151 ps/ps;
  slope() says 0.9);
- E ucond_br8: ulink_n72_folink only (291 / 324, 0.898); E ucond_br9: ulink_n73_folink only (430 / 478, 0.900).
With one candidate, "pad the best-slope line" is the same line. The 23:34 diagnosis (n77's link at ~210 ps / element as
the alternative) came from the FINAL route ruled at the measured band (ke_rule.sh), where the row launches at
ulink_n77_folink; at round 1 the same rows launch at ulink_n10's latch (sel 11.7-12.1 ns of fused logic, req 8.8-9.7 ns
over 3-4 lines) and n77's line is not on them. Prediction (2) and (3) fail; C is closed. CA_PAD_SLOPE stays opt-in and
unused (unset, byte-identical).

What the round-1 data does show: the exit steers' select bit is the fused region's 12 ns combinational output, launched
at the trip's entry latch, and the rule has to delay every steer's joined request past it, guarded at 0.90 / 1.10 over
~10 ns paths (about 2 ns of guard per row). The cost is paid on whatever line the req side happens to cross (rlink,
fork-output links), which is what the four-phase cycle then traverses twice. Process lesson: CA_PAD_SLOPE was checked
only for unset byte-identity; checking that the SET knob changes round 1's output would have shown the no-op before the
pilots.

## Shipped A/B, final (2026-12-13 03:05 UTC): all 35 changed kernels x 4 seeds, PASS rule-clean EQUIVALENT

ab_tf.py (rows: ab_rows.tsv): the arm (tripfuse_a + tripfuse_a_r1 task 84 + local tasks 9-16 in local_a/) against flow
v28's rows (suite_v27; fold_v28a for its 28 tasks; q-half t83 / t90), same seeds, nextpnr npnr_a18 8eb763d9512916cd both
sides. lat = lat_call_sum_ns, 4-seed means; the per-seed column is arm / v28 per seed.

```
kernel     n_arm  arm_ok  lat arm/ctl (seeds both PASS)  per-seed ratios            luts arm/ctl
binary_search      4   4   0.987 (4)   1.01 0.97 0.99 0.99        0.997
branchloop         4   4   0.936 (4)   0.95 0.95 0.90 0.95        0.849
collatz            4   4   1.209 (4)   1.25 1.25 1.08 1.26        0.677
collatz64          4   4   1.066 (4)   1.03 1.09 1.14 1.01        0.611
countloop          4   4   1.236 (4)   1.20 1.17 1.24 1.35        0.950
dot2               4   4   0.941 (4)   0.91 0.88 0.96 1.02        0.958
fill               4   4   0.976 (4)   1.01 0.94 0.96 1.00        0.932
fir                4   4   0.980 (4)   0.96 1.00 1.00 0.95        0.998
fold64             4   4   0.997 (4)   1.09 0.94 0.95 1.00        0.872
gather             4   4   1.012 (4)   1.01 0.98 1.00 1.06        0.915
horner             4   4   0.952 (4)   0.93 0.94 0.99 0.95        1.304
if_convert         4   4   0.989 (4)   1.00 0.99 0.99 0.97        1.000
if_loop_1          4   4   0.980 (4)   0.95 0.93 0.99 1.05        0.862
if_loop_2          4   4   1.011 (4)   0.96 1.03 0.99 1.06        1.003
iir                4   4   0.998 (4)   1.00 0.98 0.97 1.04        1.000
image_resize       4   4   1.024 (4)   1.01 1.06 1.04 0.99        0.619
ipow               4   4   0.789 (4)   0.78 0.78 0.77 0.82        0.529
iterative_division 4   4   0.718 (4)   0.70 0.68 0.70 0.79        0.871
iterative_sqrt     4   4   0.975 (4)   0.97 0.96 0.99 0.98        0.874
lfsrfind           4   4   0.877 (4)   0.87 0.94 0.94 0.75        0.963
loop_path          4   4   1.026 (4)   0.99 1.05 1.02 1.05        0.997
memsum             4   4   1.040 (4)   1.13 0.98 1.06 0.99        0.902
mul_example        4   4   0.939 (4)   0.96 1.05 0.94 0.83        1.027
nested_loop        4   4   0.964 (4)   0.94 0.95 0.99 0.97        0.932
quadrec            4   4   0.798 (4)   0.67 0.88 0.83 0.86        1.005
share_test_1       4   4   0.938 (4)   0.93 0.96 0.91 0.95        1.004
share_test_2       4   4   1.150 (4)   1.16 1.18 1.09 1.17        0.636
sqrtsub            4   4   1.373 (4)   2.93 0.84 0.93 0.84        0.682
sumi3_mem          4   4   0.822 (4)   0.83 0.80 0.85 0.81        0.883
twoloops           4   4   0.981 (4)   0.98 1.00 0.96 0.99        0.956
varshift           4   4   0.686 (4)   0.72 0.67 0.65 0.71        0.812
vector_rescale     4   4   0.981 (4)   0.93 0.96 1.00 1.04        1.003
video_filter       4   4   0.862 (4)   0.88 0.85 0.87 0.85        0.618
while_loop_3       4   4   0.758 (4)   0.76 0.79 0.73 0.75        0.649
xorshift           4   4   0.903 (4)   0.96 0.87 0.90 0.89        0.898
tasks back 140, PASS rule-clean 140; kernels with 4/4 paired: 35, geomean lat ratio 0.958, geomean luts ratio 0.864
```

Latency geomean 0.958 (35 kernels), LUTs 0.864. Big wins: varshift 0.69, iterative_division 0.72, while_loop_3 0.76,
ipow 0.79, quadrec 0.80, sumi3_mem 0.82, video_filter 0.86. Losses: sqrtsub 1.37 (s1's runaway pad 2.93; s2-4 0.84-0.93),
countloop 1.24, collatz 1.21, share_test_2 1.15, collatz64 1.07. This is the SHIPPED column; the headline is the GLS
edge (parts tfedge_v28 / v28vf against tfedge_arm / arm2 / armvf / arm3 / arm4, research/data/tripfuse/edge_tasks.txt).

## The cast negative control, run (2026-12-13 03:56 UTC)

BDC_TRIP_FUSE_NEGCTL=1 had never been run. research/tools/unrw/rtl_check.sh (RTL against the C) under BDC_TRIP_FUSE=1
BDC_TRIP_FUSE_NEGCTL=1, frontend fixtures: varshift answers call 1 right (5bd1e995) and call 2 with 0 (C: de8ea8f7), then
hangs; collatz hangs on call 1 (no BENCHRES in 50 min; the arm without the control: 17/17 in ~7 min); iterative_division
has no trunci and PASSES 15/15, as it must. The check catches a one-bit cast error on both kernels where the control
acts. Weakness: a hang shows only as rtl_check printing no verdict when its timeout kills it.

## Audit T262 and the lap cut (2026-12-13 05:00-06:40 UTC)

Audit T262 (claude/audit REPORT.md, "ON CALL 2026-12-13") returned four verdicts.
- **Deadlock completeness: refuted.** The check missed the memory program-order chain (fuzz tf7 / tf49 / tf203 / tf227
  hung under the arm only). 66f1082df3 now walks the chain the Emitter really builds. A detected self-wait falls back to
  base fusion instead of refusing; the audit had found 41 of 259 fuzz fixtures refused.
- **Casts: confirmed.**
- **Exit-steer rule-E rows: laps, not a mis-steer.** In GLS, sqrtsub s1 with the lap pads collapsed passes 7 / 7 calls
  at 5 corners, in 740 cycles against 3156 shipped. Collapsing the region's own line as well mis-steers, which is the
  control.
- **Incidental: a pre-existing v28 hang**, an undriven channel when a fused op's operands are all literals. Fixed in
  e0c79417c5.

**The cut: cells/verify/skew.py `--gate-laps-off` / `BD_SKEW_GATE_LAPS_OFF=1`.** It is opt-in. Unset, skew.py's output
is byte-identical.
- At a bd_steer, a request walk may not leave the steer being checked.
- Nor may it take any bd_steer's select -> output arc. With only the checked steer's arc cut, sqrtsub's rows stayed at
  -2 to -3 ns: the walk lapped through a sibling steer on the same select.
- c067baa937 limits the cut to bd_steer, the part the audit's argument covers. On all 29 SDFs below, rule E is
  byte-identical to the all-select-gates version (lapcut_eqv.txt).

What the cut does at rule E (sqrtsub s1, round 1 of the arm's in-place sizing):
- 16 -> 8 violated rows.
- br6-9 now bind at the select link's C node: +789 / +1009 / +984 / +560 ps raw, the audit's own numbers. The 8 br2-5
  rows are unchanged.
- Negative control: n77's request line set to 1 ps in the SDF. With the cut on, br6-9 are VIOLATED again at -278 /
  -254 / -358 / -755 ps raw. So the cut removes the laps and keeps the real race.

Local pilots: the arm + cut, tripfuse_a's request body, npnr_a18 8eb763d9512916cd. Latency is the sum over the calls, in
ns.

| kernel, seed | arm + cut | arm | v28 | arm + cut / v28 | route |
|---|---|---|---|---|---|
| sqrtsub s1 | 3420 (P 23594) | 13488 (P 115752) | 4602 | 0.74 | new, PASS 4 / 4 draws, rule clean |
| collatz s4 | 11844 (P 25626) | 20640 (P 46024) | 16422 | 0.72 | new, PASS 4 / 4 draws, rule clean |
| collatz s1 | 10938 | 19410 | 15510 | 0.71 | new, PASS 4 / 4, rule clean (tripcut_a.sh at 792507b05b) |
| collatz s2 | 11172 | 18540 | 14874 | 0.75 | new, PASS 4 / 4, rule clean (tripcut_a.sh at 792507b05b) |
| collatz s3 | 10296 | 16368 | 15198 | 0.68 | new, PASS 4 / 4, rule clean (tripcut_a.sh at 792507b05b) |
| share_test_2 s2 | 6210 (P 37870) | 6210 | 5274 | 1.18 | identical to the arm's (sdf e9c38aca) |
| countloop s4 | 2892 (x4) | 3120 | 2316 | 1.25 | new; the exit pad is gone, the fused region ucmpi2's own line (22 el) binds |
| collatz64 s1 | 30864 | 52248 | 50808 | 0.61 | new, PASS 4 / 4, rule clean (tripcut_a.sh at 792507b05b) |
| collatz64 s2 | 29760 | 55560 | 51078 | 0.58 | new, PASS 4 / 4, rule clean (tripcut_a.sh at 792507b05b) |
| collatz64 s3 | 30546 | 56742 | 49782 | 0.61 | new, PASS 4 / 4, rule clean (tripcut_a.sh at 792507b05b) |
| collatz64 s4 | 30042 | 50628 | 50214 | 0.60 | new, PASS 4 / 4, rule clean (tripcut_a.sh at 792507b05b) |
| xorshift s1 | 8274 (x4, P 14318) | 8292 (x4) | 8616 | 0.96 | new route (sdf 7f421218), PASS 4 / 4; its x2 stage P 15306 vs the arm's 14842, one sample |

- collatz over 4 seeds, arm + cut / v28: geomean 0.713, range 0.677-0.751. The arm alone is 1.21.
- collatz64 over 4 seeds, arm + cut / v28: geomean 0.600, range 0.583-0.614. The arm alone is 1.065.
- Result lines are in local_cut/.
- "Rule clean" in this table is judged by the cut rule itself. The GLS draws are the independent check.
- share_test_2 loses for another reason, the fused region's one matched delay (journal 12-13 06:33).

Farm A/B: research/cluster/requests/tripcut_a.sh, the arm + cut on the 35 kernels x 4 seeds, compared against
tripfuse_a and v28. The audit is asked to review the sibling extension (ONCALL 83e7ab5422).

### tripcut_a, final (2026-12-13 22:17 UTC): 140 / 140 tasks, all PASS-clean; 0.906 of v28, 0.945 of the arm

cut_ab.py over all 35 kernels x 4 seeds (cut_ab_final.txt, rows cut_ab_rows.tsv). Each ratio is the geomean of the
per-seed lat_call_sum_ns ratios; every task PASS, rule clean, EQUIVALENT.
- Geomean over 35 kernels: arm + cut / v28 **0.906**, arm + cut / arm **0.945**, arm / v28 0.958.
- The cut's own gain sits on the lap-bound kernels: sqrtsub 0.530, collatz64 0.563, collatz 0.590, while_loop_3 0.732
  of the arm; iterative_sqrt 0.918, iterative_division 0.932. Elsewhere it is 0.98-1.05, i.e. routing scatter, except
  varshift 1.075 and mul_example 1.054 (its s2 is a different route, 1.29 of v28).
- Against v28, the best: while_loop_3 0.555, collatz64 0.600, iterative_division 0.669, collatz 0.714, sqrtsub 0.727,
  varshift 0.738, ipow 0.790, quadrec 0.801.
- Against v28, the losers: countloop 1.225, share_test_2 1.150 (both the arm's one matched delay per region; =3 takes
  share_test_2 to 0.62 of the arm + cut), gather 1.035, loop_path 1.030, memsum 1.024, if_loop_2 1.016, if_loop_1 1.013.
- Does not show: the edge (tfedge_cut1), any board run.

## Sink-class split (BDC_TRIP_SPLIT=1): PREDICTION (written 2026-12-13 07:58 UTC, before any routed build)

What binds the arm + cut's two remaining losers is the fused region's ONE matched delay (its longest member path):
- countloop (x4): the exit test (i + 4 < n) sits in one region with the accumulator's 8-op chain; the region's line,
  22 elements, is on the control cycle (s4: 1.25 of v28).
- share_test_2: acc = acc + i + 123456 (2 adds) sits in one region with the store value's 32 shifts / multiplies
  (1.15 of v28 over 4 seeds under the arm; the cut does not change s2's route).

The knob (bdc/emit.py `_sink_classes`, opt-in, only with BDC_TRIP_FUSE=1): every fusable node gets the first sink kind
its result reaches, forward through fusable nodes, forks, br / buffer and casts. The kinds, in order:
- S: operand 0 of a cond_br or mux (a select: the loop test, a predicate);
- C: a cond_br's data, or a mux / merge data input (a loop-carried or live-out value);
- O: anything else (a store's value or address, a load's address, the return).
The union-find refuses any union across kinds, as it refuses one past the size cap. Sibling and ring merges take only
same-kind regions. Each kind is closed under predecessors, so regions only feed later kinds: no new cycle between
regions. `_fusion_deadlocks` still runs on the result.

Unset, all 181 fixtures emit byte-identical (v28 knobs and the arm). bdc/test_trip_split.py has 5 tests.

Set, on top of the arm: 15 of the 35 kernels emit differently in some form (suite_x4.sh runs both forms where an x4
fixture exists). x2: branchloop, collatz, collatz64, countloop, fill, horner, if_convert, image_resize, ipow,
iterative_division, share_test_2, sqrtsub, while_loop_3. x4: countloop, horner, twoloops, varshift. No fallback line
(no region waits on itself). Regions, arm -> split:
- countloop: the test's region placeholder 160 -> 54. The accumulator chain (160) is its own region.
- share_test_2: acc's 4 adds (two copies, C) leave the 36-member region: placeholder 224 -> 96; the store chain (32, O)
  keeps 216.
- collatz: the step counter's 7 adds / selects and 3 exit selects leave the 55-member region (S keeps 45).
- ipow: the exponent's shifts and tests (11, S) leave the multiplies (30, C).
- iterative_division: the quotient's adds and selects (7 + 3, C) leave the 27-member region (17, S).

PREDICTION (latency sum, arm + cut + split against arm + cut, same seed, npnr_a18):
1. countloop s4: <= 1.05 of v28 (arm + cut 1.25).
2. share_test_2 s2: <= 1.05 of v28 (arm + cut 1.18).
3. The other changed kernels: each within 0.90-1.05 of arm + cut. The split adds a join and a link between a kind's
   regions, but none of those is on the loop test's cycle.
4. Over the 15 changed kernels x 4 seeds, the geomean of split / (arm + cut) is <= 0.97.
A miss on 1 or 2 means the region's delay was not what bound them. A miss on 3 means the extra links cost more on the
critical cycle than the shorter delay saves.

## Region-line margins on the 9 board_cut routes (regionmon, 2026-12-13 08:30-10:38 UTC): 45 runs, late 0

Audit T263 asked (Q4 iii) for the fused region's line margin to be measured again on the new routes. A fused region has
ONE matched delay. Its results are taken by storage stages whose latches are transparent while their request is high,
so the region's line is what keeps the result bits settled before those requests.

**OVERSTATED, corrected 2026-12-14 (audit T264):** this section first said "every result leaves through a bd_fork onto a
fork-output link `ulink_<v>_folink`". Not so, and regionmon watches only that pattern.
- The audit's count over the composition's 47 netlists: 422 storage stages take a region's result with no unit in
  between. 224 match the pattern; **198 do not**:
  - 186 bd_pipe stage-0s;
  - 12 bd_links fed through a fork alias by a single-result region (branchloop, fold64 x4, nested_loop, video_filter).
- The flow's own iterations can add more, e.g. lfsrfind s2 x2's ulink_n24__1_folink, fed by z_data with no `_zdata[` bus.
- So "late 0" below covers the pattern links of these 9 routes only.
- On other routes it does not hold. On lfsrfind s2, regionmon itself reports late > 0 at the worst corner on both the
  x2 (the arm + cut's) and the shipped x4. The x4 also has a change 22 ps inside an open latch there (the audit's
  sink-pin monitor).

research/tools/regionmon/gen_region_mon.py (b482edf3f8) is a PS_MON_GEN monitor for bench_gate.sh. At each fork-output
link it watches the request and the region's bits at their driver pins in the netlist decoded from the bitstream, and
reports per batch:
- min: the least time the bits had been stable when the request rose;
- late: bit changes while the request was high.
The runs used the same routed netlists as the corner check (checks/), whose trimmed fasm each spec carries. Sums are in
board_cut/regionmon/NAME_CORNER.txt; regionmon.sh / regmon_sum.py make them.

**Negative control** (REGMON_CTRL=1, collatz s1 worst): the same bits measured against `<region>.either`, the request
BEFORE the region's delay line. Result: min 0 and 193,379 late changes. The monitor does see a race when there is one.

Every run: late 0, and the bench PASS EQUIVALENT. The thinnest min (ps) over the route's links:

| route | worst | min (FAST_MIN) | draw:1 | draw:2 | max (SLOW_MAX) |
|---|---|---|---|---|---|
| collatz s1 | 3232 (n98) | 2953 (n95) | 4581 (n98) | 5147 (n95) | 10243 (n95) |
| collatz s2 | 3042 (n98) | 3049 (n98) | 4393 (n98) | 5781 (n98) | 9677 (n98) |
| collatz s3 | 1243 (n98) | 2390 (n98) | 2384 (n98) | 3268 (n98) | 6820 (n98) |
| collatz s4 | 2036 (n98) | 2478 (n98) | 3412 (n98) | 4014 (n98) | 8778 (n98) |
| collatz64 s1 | 4379 (n96) | 3356 (n96) | 5627 (n96) | 5988 (n96) | 12428 (n96) |
| collatz64 s2 | 3358 (n97) | 2139 (n97) | 4708 (n97) | 4590 (n97) | 10194 (n96) |
| collatz64 s3 | 5653 (n96) | 3941 (n96) | 7241 (n96) | 6945 (n96) | 14691 (n96) |
| collatz64 s4 | 5991 (n96) | 4237 (n96) | 7351 (n96) | 7338 (n96) | 13543 (n96) |
| sqrtsub s1 | **41 (n72)**; the exit select n77 204 | 1562 (n72) | 1509 (n72) | 1559 (n72) | 5777 (n72) |

- The worst corner (bench_gate.sh: delay chains 0.21, CARRY4 / F7F8 / FF 1.0, the rest 0.288, plus M scatter) is the
  adversarial one for a region line: the line's chain is fast and the region's carry logic is slow.
- sqrtsub s1's region ends in carry chains, hence 41 ps at n72 and 204 ps at the exit select n77 there. The measured
  board band for CARRY4 is near the rest, not 1.0 (item 36). At min and both draws it is 1509 ps or more.
- n72 is a steer's data, latched behind that steer's own link. n77 is the steer select that audit T262 measured at 98 ps
  (E2, at the same corner, on the arm's route before the cut).
- This does not show the silicon margin. It shows that the GLS bands the flow already gates on leave every region line
  positive on these 9 routes.

## Split pilots (2026-12-13 08:25-10:28 UTC) and modes 2 / 3

Local pilots of BDC_TRIP_SPLIT=1 on top of the arm + cut (tsreq: tripcut_a.sh's body at 02f3a8efcb, npnr_a18
8eb763d9512916cd). Latency is the sum over the calls, in ns. Result lines are in local_split/.

| kernel, seed | split | arm + cut | v28 | split / arm + cut | split / v28 | |
|---|---|---|---|---|---|---|
| ipow s1 | 2724 | 2580 | 3300 | 1.056 | 0.83 | LUTs 2153 vs 1686 |
| collatz s1 | 11664 (P 25704) | 10938 | 15510 | 1.066 | 0.75 | |
| share_test_2 s2 | 4158 (P 25136) | 6210 (P 37870) | 5274 | 0.67 | 0.79 | |
| countloop s4 (x4) | 2538 (P 17494) | 2892 (P 20634) | 2316 | 0.878 | 1.096 | its x2 form 3564 vs 4146 (0.86) |

Against the prediction above:
1. countloop s4 <= 1.05 of v28: fails (1.096). The split takes 12 % off the arm + cut, but not the whole loss against v28; what binds now has not been read.
2. share_test_2 s2 <= 1.05 of v28: holds (0.79).
3. Each other changed kernel within 0.90-1.05 of arm + cut: fails on 2 of 2 samples (ipow 1.056, collatz 1.066). Both
   kernels' split regions read each other: ipow's exponent tests feed the multiplies' steers, and collatz's step
   counter reads the parity region. The split adds a join on the trip's cycle there.
4. The 4-seed geomean: not run for =1. The farm measures =3 instead (below).

So a split helps where the two kinds do not feed each other's cycle, and costs a link where they do. Two narrower modes
follow (bdc/emit.py; bdc/test_trip_split.py has 9 tests; unset, all 181 fixtures are still byte-identical):
- BDC_TRIP_SPLIT=2 keeps kinds that read each other in one region: the kind is the least kind over the "read component",
  the members joined where one reads another's result through forks. It changes countloop, horner, image_resize,
  twoloops x4 and varshift x4. collatz and ipow emit the arm byte for byte.
- BDC_TRIP_SPLIT=3 is like =2, except that a read by an O member (a store's value, a load's address, the return) does
  not join. Off-cycle readers may split off. It changes =2's kernels plus share_test_2. On share_test_2 and countloop =3 emits
  exactly as =1, so the pilots above judge =3 there. collatz and ipow emit the arm byte for byte.
- Farm: research/cluster/requests/tripsplit3_a.sh, =3 on the 6 changed kernels x 4 seeds (24 tasks), filed 88301d149f
  after a local run of task 113.

## tripsplit3_a: BDC_TRIP_SPLIT=3 on its 6 kernels x 4 seeds (2026-12-13, farm + 2 local reruns)

The arm + cut + BDC_TRIP_SPLIT=3 (research/cluster/requests/tripsplit3_a.sh at 88301d149f, npnr_a18 8eb763d9512916cd).
Three tasks died on their nodes in 3-8 s with empty logs:
- 72 and 113 were rerun locally with the same file (local_split3/);
- 114 is the =1 pilot, whose emission =3 repeats byte for byte (local_split/t114).
Every row PASS 4 / 4 draws, rule clean, EQUIVALENT. Rows with sources: tripsplit3_a_rows.txt. v27 = v28 on these
kernels. The arm + cut column waits for tripcut_a.

| kernel | =3 / arm (geomean, range) | =3 / v28 (geomean, range) | form |
|---|---|---|---|
| countloop | 0.814 (0.795-0.855) | 1.007 (0.927-1.096) | x4 |
| horner | 1.158 (1.113-1.198) | 1.103 (1.060-1.128) | x2 (the arm: x4) |
| image_resize | 0.819 (0.791-0.873) | 0.838 (0.808-0.880) | x2 |
| share_test_2 | 0.632 (0.608-0.670) | 0.727 (0.701-0.788) | x2 |
| twoloops | 0.982 (0.967-1.003) | 0.964 (0.930-1.008) | x4 |
| varshift | 1.075 (1.003-1.161) | 0.738 (0.704-0.819) | x2 |
| all 24 | 0.896 | 0.885 | |

- **varshift's x2 emission is the arm's byte for byte**, so its rows measure the cut, not the split. s4's fused region
  uxori7 is 29 elements against 14, set by rule A on that route's data path (7.9 vs 5.5 ns).
- **horner loses through the form choice.** suite_x4.sh tries x4 only when the x2 route's critical cycle is at least
  half per-trip overhead (oshare >= 0.5). Under =3 horner's x2 cycle is 0.31-0.36, so x4 was never tried.
  - With x4 forced (local, tripsplit3_x4.sh = the same body, suite_x4.sh's x4 branch only), seed 1: 4266 ns, 0.82 of
    v28, 0.88 of the arm's x4.
  - Seed 3: 4284 ns, 0.86 of v28, 0.87 of the arm's x4.
  - Seed 2: 4500 ns (v28 5148, the arm's x4 4848). Seed 4: 4578 ns (5310, 5022).
  - Over 4 seeds, horner =3 at x4: 0.854 of v28 (0.819-0.874), 0.898 of the arm's x4, 0.775 of its own shipped x2.
    All PASS 4 / 4, rule clean, EQUIVALENT.
- **The x4 rule on fused routes**, forced x4 against the shipped x2, seed 1. Kernels emitted as by the arm:
  - lfsrfind: 6330 vs 5766 (1.10, the rule was right);
  - iterative_sqrt: 4068 vs 4470 (0.91; not tried for "no share"; 0.88 of v28).
  - fold64: 4758 vs 6144 (0.77; 0.85 of v28).
  - varshift under =3 (whose x4 emission differs from the arm's), all 4 seeds: 3360 / 3276 / 3768 / 3714 ns.
    That is 0.598 of v28 (0.547-0.656), 0.811 of =3's shipped x2 and 0.872 of the arm's x2. All PASS 4 / 4, rule
    clean, EQUIVALENT.
  So the threshold is not right on fused routes: it kept x2 on all five kernels and was right only on lfsrfind.
- **X4_ALWAYS=1** (research/tools/suite/suite_x4.sh, f8ead9bbb7, opt-in) tries x4 after every passing x2 and ships
  the faster passing form.
  - Stub test: research/tools/suite/test_suite_x4_always.sh.
  - Its farm A/B is research/data/tripfuse/x4all_a.request.sh (start-tested locally, not filed: it waits for tripcut_a
    to run).

## The GLS edge, arm against v28: level (geomean 1.000 over 140 pairs) (2026-12-13 18:05 UTC)

The parts tfedge_v28 / v28vf and tfedge_arm / arm2 / armvf / arm3 / arm4 (edge_tasks.txt) are all done.
- Every route's own lines were trimmed in GLS until the first failure (lat_edge).
- Same kernel, same seed, the arm's edge over v28's: edge_pair.py; output edge_arm_v28.txt.
- 140 pairs (35 kernels x 4). Status EDGE on all of them, except the arm's while_loop_3 s4: EDGE-AT-FLOOR (no failure
  down to the floor, so its lat_edge 1116 is an upper bound; ship_repro=different(398)).

Geomean 1.000 over all pairs, against 0.958 for the shipped latency. At the edge the arm is level with v28: its shipped
gain is the sizing's, not the circuit's. Per kernel (geomean of 4):

| edge arm / v28 | kernels |
|---|---|
| < 0.90 | varshift 0.745, ipow 0.800, sumi3_mem 0.827, quadrec 0.836, lfsrfind 0.864, video_filter 0.869, xorshift 0.881, iterative_division 0.882, nested_loop 0.892 |
| 0.90-1.10 | 20 kernels |
| > 1.10 | collatz 1.608, sqrtsub 1.558 (s1 4.08), collatz64 1.372, countloop 1.272, share_test_2 1.162, fold64 1.146, while_loop_3 1.116 |

- The losers are the kernels whose arm routes carried lap pads (collatz, collatz64, sqrtsub, countloop) or one long
  fused line (share_test_2).
- The cut and the split fixed those on the shipped side: collatz 0.71, collatz64 0.60, sqrtsub s1 0.74, share_test_2
  0.73 of v28.
- The edge of the arm + cut (+ split) has not been measured. These rows do not speak for it.

## The GLS edge, arm + cut, part cut1 final (2026-12-13 23:05 UTC): 0.909 of the arm, 0.938 of v28 over 19 kernels

tfedge_cut1 (64 routes of tripcut_a, all x2): 64 / 64 EDGE, none at the floor. edge_cut.py, edge_cut1_final.txt.
Each ratio is the geomean of the per-seed lat_edge ratios over the seeds where all three sides reached an edge (n).
- **The cut's gain holds at the edge on the lap-bound kernels:** collatz64 0.517, collatz 0.543, sqrtsub 0.587 of the
  arm. The arm's edge on those is 1.37-1.61 of v28's: the edge stops at the first failing trim, so the lap-driven pads
  were not margin it could take. iterative_division 0.899, iterative_sqrt 0.897.
- The rest 0.98-1.07 of the arm: mul_example 1.069, if_loop_1 1.063, lfsrfind 1.050, dot2 1.024, gather 1.022.
- Against v28 at the edge: fold64 1.159 (the arm 1.146; at ship 0.997), mul_example 1.070, memsum 1.047, gather 1.027,
  loop_path 1.020. Best: collatz64 0.709, ipow 0.795, iterative_division 0.795.
- tfedge_cut1's prediction (0.95-1.05 per kernel, geomean ~1.00) fails on collatz / collatz64 / sqrtsub in the cut's
  favour.
- Part cut2 (the other 76 routes, 20 x4) is filed. Its local cross-check (xorshift s1 x4) is NOT an edge.
  - ke1's GLS judge printed no verdict: its xray step timed out on the prjxray-db file lock, with many local judges at once.
  - edge_task.sh read that as a fail. d1 passes at ~0.99 of the arm's edge (journal 12-14 00:38).
  - Farm edges have no empty verdicts (407 results scanned).

## The flow v29 candidate composition, final (2026-12-14 01:16 UTC): 0.866 of v28, 0.956 of the arm + cut, 140 / 140 PASS-clean

The composition is v28 + BDC_TRIP_FUSE=1 + BD_SKEW_GATE_LAPS_OFF=1 + BDC_TRIP_SPLIT=3 + X4_ALWAYS=1. Source:
comp_ab.py, comp_ab_final.txt (rows comp_ab_rows.tsv). Each row comes from the request that ran that body:
- x4all_a / x4all_b for the 9 kernels with an x4 fixture;
- tripsplit3_a for image_resize / share_test_2 (tasks 72 / 113 / 114 from local reruns);
- tripcut_a elsewhere. On those kernels the composition emits the arm + cut's netlist byte for byte (split3_ident.txt;
  audit T264's Q4 reproduced it).

Every row PASSes 4 / 4 draws, rule clean, EQUIVALENT.
- Geomean over 35 kernels x 4 seeds: composition / v28 **0.866**, composition / arm + cut **0.956**, arm + cut / v28
  0.906.
- Where =3 / X4_ALWAYS add to the arm + cut (composition / arm + cut):
  - share_test_2 0.633, varshift 0.812, image_resize 0.821, countloop 0.822, lfsrfind 0.822, fold64 0.825, horner 0.889,
    twoloops 0.981, iterative_sqrt 0.992.
  - quadrec / xorshift: X4_ALWAYS ships the arm + cut's own x4 routes (same sdf).
  - Selection inflates the near-ties (audit T264 Q3, claude/audit e9888f1e41, res/heldout_iterative_sqrt_s3.txt): on
    iterative_sqrt s3, both routes rebuilt from clean and timed at 4 held-out draw points, x4 / x2 is 0.991, against
    0.977 at the 4 points that chose it. x4 was faster at 6 of 8 draws, tied at 2. So read |1 - r| < 0.03 as level; the
    large gains above (0.63-0.89) are not near-ties.
  - Since 22d4b841ba a clean x2 is replaced only by a rule-clean x4 (no farm PASS line was ever not clean).
- Best against v28: while_loop_3 0.555, varshift 0.599, collatz64 0.600, iterative_division 0.669, collatz 0.714,
  sqrtsub / share_test_2 0.727, lfsrfind 0.756.
- At or behind v28: gather 1.035, loop_path 1.030, memsum 1.024, if_loop_2 1.016, if_loop_1 1.013, countloop 1.007,
  iir 1.002, if_convert 1.000.
  - The memory kernels' per-seed ranges straddle 1.
  - countloop went from 1.225 (the arm + cut) to 1.007: level, not a gain.
- Does not show: the edge of all the composition's routes (tfedge_comp1 done; comp2 / comp3 / cut2 running), audit
  T264's answer, any board run.

## Flow v29 declared (2026-12-14): the composition is the code, its four knobs removed

Flow v29 = flow v28 + trip fusion + the lap cut + the sink-class split (=3's rule) + x4 by measurement, the composition
measured above (0.866 of v28 at ship, 140 / 140 PASS-clean; 0.904 at the GLS edge; audits T263 / T264; the board item is
BOARD-QUEUE 75). By PROGRAM's rule (a knob lives only while its A/B runs) the knobs are gone:
- bdc/emit.py: BDC_TRIP_FUSE (TRIP_FUSE is now a module flag only _base_fusion turns off), BDC_TRIP_SPLIT (modes 1 / 2
  deleted; the read-component rule with off-cycle O readers is the split); cast fusion, MAX_FUSE_NODES 64,
  RING_FUSE_MAX 64 and sibling fusion are the defaults.
- cells/verify/skew.py: BD_SKEW_GATE_LAPS_OFF / --gate-laps-off (the cut is the rule).
- research/tools/suite/suite_x4.sh: X4_ALWAYS (no oshare gate; oshare still reported).
Checks (v29_adopt/checks.txt): emission byte-identical to the knobs-on code on all 47 kernel-forms, top and --no-top
(94 / 94; the knob-free old code differs on 44 / 47); rule E identical on 8 routes (the knob-free old code differs on
8 / 8); suite_x4.sh's choice identical on 6 stub cases; and two v29 specs with the knobs stripped from ENV rebuilt from
the new code to their sdf and trimmed fasm (countloop s1 x4, sqrtsub s1). Older specs and request bodies that set the
knobs still rebuild the same: an unknown variable is ignored. Request bodies that CHECK for a knob in the code (e.g.
x4all_a's `grep X4_ALWAYS`) are pre-v29 and must not be copied as they are.
Knobs left on this code: BDC_CAST_FUSE / BDC_MAX_FUSE_NODES / BDC_RING_FUSE_MAX / BDC_SIBLING_FUSE (overrides of the
defaults; _base_fusion's fallback uses their pre-v29 values), BDC_TRIP_FUSE_NEGCTL (a negative control, never for a
build), BDC_FORK_DEDUP (its A/B ended "not in v29": area only; to be removed unless the owner wants the area).

## The composition's checks before a board item (2026-12-14 05:46 UTC): edge, coverage, every storage stage

**The GLS edge** (edge_comp.py, edge_comp_partial_0456.txt; fold64 s1 and video_filter s4 still out): over 35 kernels
composition / v28 **0.904**, composition / arm 0.904, composition / arm + cut 0.958. The x4 gain at the edge is the
gain at ship within 0.07 on countloop / fold64 / horner / twoloops; on varshift (0.872 against ~0.79) and lfsrfind
(0.901 against ~0.82) about 0.08 of it is not there at the edge.

**The 3 kernels no earlier part ran** (comprest_a, comprest_a_vs_v27.txt): digitdiv / digitsum s1-4 are v28's routes
(same sdf); single_loop s1-4 0.94-1.04 of v28 (geomean 1.001). All 12 PASS rule-clean EQUIVALENT, so the composition
covers the whole suite (38 kernels).

**Every storage stage** (audit T264 Q2; research/tools/regionmon/gen_stage_mon.py, stagemon_routes.sh; tables
stagemon/sm_v29s1_table.txt and the v28 control sm_v28s1_table.txt): the first latch of every bd_link / bd_pipe on the
35 seed-1 routes, at bench_gate's max / min / worst; 278 REGION (fed by a fused region) and 1140 PLAIN stages.
- The latch's own conditions hold on every stage at every corner: data stable at the close >= 2906 ps (v28 2044) and
  from the close to the next change >= 507 ps (v28 336).
- REGION stages: no bit changes while the latch is open at max or min (0 of 278); at worst 8 stages, <= 380 ps (v28:
  18, <= 881 ps). The negative controls fire: the region's request taken before its line shows LATE on 272-274 of 278.
- PLAIN stages: changes while the latch is open on 5 routes at max (<= 600 ps, twoloops n46), as in v28. By the
  library's contract (cells/rtl/bd_link.v header) a link's data may trail its request into an open latch; the close
  is what must hold, and it does (>= 23.6 ns on twoloops n45 / n46 at max).
- Bench verdicts: the farm runs printed the monitor on stdout, which split the bench's BENCHMEM lines (fixed at
  471f3870c6). A memory kernel's FAIL there needs a rerun: iir s1 PASSes at all 3 corners with the fix.
- **vector_rescale s1 FAILS at worst, v28 and v29 alike, and it is the RAM**: with only RAMB18E1 moved from y 1.0 to
  0.288 it PASSes; with CARRY4 / mux / FF moved it still FAILS; with the RAM at y 0.5 / 0.65 / 0.8 it PASSes on both
  routes (stagemon/memfix/). Rule C sizes the clock-to-out line for prjxray's SLOW_MAX (2454 ps), and worst runs the
  lines at 0.21 against the RAM at 1.0. Item 50 measured the RAM's CLK -> DO at y 0.30 on silicon, on the write-first
  path; the read path has not been timed, so these routes rely on it being under ~0.8.

## Fork dedup (BDC_FORK_DEDUP=1, opt-in, 2026-12-13 18:30-19:00 UTC): one channel per fork into a fused region

The 10:44 lead in the journal: a fused region that reads several outputs of ONE fork. For example, countloop x4's
accumulator region read 4 copies of the constant a (fork14), each copy with its own input link and its own request in
the region's bd_join.

- What the knob does (bdc/emit.py):
  - fork_dedup_rewrite splits such a fork into F -> [..., v] and F' = fork v -> the k outputs. _absorb_forks takes F'
    into the region, as it takes any fork whose whole fanout is there.
  - compute_fusion's late pass absorbs forks whose whole fanout only became one region in _ring_merge (quadrec's
    fork11; fold64 x4's fork19, region xori1's result into region xori7). It never unions regions.
  - Each rewrite is kept only if the regions' member sets are unchanged and every F' is absorbed; otherwise it is
    undone, with a note. Neither happened on any suite kernel.
  - The region joins one copy instead of k. The fork loses k - 1 outputs and their acknowledges, the region k - 1
    input links. Every member reads the same value in the same firing.
- Effect: forkdedup/sweep.sh (output in sweep.txt): 47 kernel-forms under the arm, region inputs that repeat a fork
  102 -> 0, 18 kernel-forms changed.
  - countloop x4: fork14 5 -> 2 outputs; bd_join 7 -> 4.
  - video_filter: 24 rewrites.
- Unset: all 181 fixtures emit byte-identical to HEAD (stdout and exit code, with and without the arm).
- Tests: bdc/test_fork_dedup.py, 7.
- RTL against the C (forkdedup/rtl_dd.sh = research/data/ceret/srcfork/tools/rtl.sh with tripcut_a.sh's env;
  forkdedup/rtl.txt): every changed kernel-form PASS with the knob. Cycles are equal or lower than without it (RTL
  cycles are not speed). fold64 x4 on the final code: see the journal.
- Farm A/B: research/cluster/requests/forkdd_a.sh = tripcut_a.sh + BDC_FORK_DEDUP=1 on the 12 kernels x 4 seeds (48
  tasks). Start-tested locally (tasks 20 and 77).
  - **Prediction, written before any route:** 0.94-1.00 of tripcut_a per kernel, geomean ~0.97.
- **Gap found on the first routes (20:0x UTC):** suite_x4.sh's x4 rule (research/tools/unroll/oshare.py) places each
  critical-cycle unit by its producer in the fixture MLIR. It could not place the knob's new links
  (ulink_<F>_fd<j>: "link:no-producer"), so unknown=1 and x4 was never tried. forkdd_a task 20 (countloop s4) shipped
  x2 4140 where the arm + cut ships x4 2892; its x2 is level with the arm + cut's x2 (4146).
  - Fixed after forkdd_a was filed: such a link is one more output of fork F, and is classed through <F>#0.
  - Test: research/tools/unroll/test_oshare_fd.sh. The old classifier fails it.
  - The fix is a no-op elsewhere: identical output on all 110 other cycle files under /tmp/bot/lp.
  - forkdd_a runs the old classifier. For its x4 kernels, the fair comparison is x2 against tripcut_a's
    x2_lat_call_sum_ns. x4 needs a rerun with the fix.
- **Result, forkdd_a final (2026-12-14 00:55 UTC), 48 / 48 PASS-clean: level on time, smaller.**
  - Source: forkdedup/fd_ab_final.txt. x2 forms against tripcut_a's x2, same task numbers.
  - Time: geomean **1.009** over 12 kernels. Per kernel 0.943 (fold64) to 1.075 (quadrec): fold64 0.943, varshift 0.954,
    while_loop_3 0.980, twoloops 0.982, fill 0.983, if_convert 0.989; horner 1.024, countloop 1.039, share_test_2
    1.047, iterative_division 1.050, video_filter 1.050, quadrec 1.075.
  - LUTs: 0.70 (countloop) to 0.99.
  - **The prediction (0.94-1.00 per kernel, geomean ~0.97) fails.** One channel per fork does not shorten the cycle:
    the region line grows where one latch now feeds many members (iterative_division uori2 28 -> 43 elements, 12-13).
  - Not in flow v29. The knob stays opt-in. If the owner wants area, it saves up to 30 % of LUTs at no time cost.
    The x4 rerun with the fixed classifier was not run: the x2 result gives no speed reason to.
