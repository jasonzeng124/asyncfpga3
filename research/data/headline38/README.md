# The headline in the owner's form (PROGRAM 2026-12-03 20:30 UTC): ours / Dynamatic, both at the GLS edge, through one model

Written 2026-12-05 07:42 UTC by research from the farm requests' result lines (nothing pasted by hand):
- **ours:** ouredge38_a / _b / _c and the 8 timed-out tasks refiled as ouredge38_a_r1 / _b_r1 (research/tools/ouredge/edge_task.sh on the **flow v16 headline's shipped routes**, one per (kernel,
  seed); every line on the route shortened together by LUT INIT trims, no re-route, until a call of the kernel's call set fails;
  measured band; collected by research/tools/ouredge/collect38.sh -> ours.tsv, per-kernel summary ours_summary.txt);
- **Dynamatic:** dynedge38_a1..a3, b1..b4, c (research/tools/dyn38/run38.sh: Dynamatic's own flow, on-merges buffering, its exported
  Verilog routed on the image's nextpnr 6e5d224472232d5d at 4 seeds; the clock period lowered until a call fails, in the same
  bits-decoded GLS at the same measured band; collected by research/tools/dyn38/collect38.sh -> dyn.tsv, dyn_summary.txt);
- the table: research/tools/headline38/table38.py ours.tsv dyn.tsv > table.txt.

**Result: ours / Dynamatic, per call set, both at the GLS edge, measured band: geomean 1.084 over 36 kernels** (1.094 before
the 8 refiled edges came in, 2026-12-05 14:3x UTC)
(digitsum counted once, as digitdiv; share_test_2 has no Dynamatic edge, below). 12 kernels are above 1.5x (branchloop, 1.506 before, is now
1.449 with its fourth seed): collatz, collatz64, countloop, fill, fold64, image_resize, lfsrfind, quadrec, sqrtsub, twoloops, varshift, xorshift -- the
tight single loops, as PROGRAM 12-03 22:00 expected. The memory and multi-block kernels are where we lead (mul_example 0.41,
sumi3_mem 0.42, digitdiv 0.47, horner 0.51, iterative_sqrt 0.53).

| column | geomean | what it is |
|---|---|---|
| **ours / Dynamatic, both at the GLS edge** | **1.084** | the headline (same model, same margin, same input) |
| ours less the bench's fixed 36 ns per call | 1.036 | diagnostic (our call includes the host handshake; Dynamatic's edge x cycles does not) |
| shipped: ours as shipped / Dynamatic at nextpnr's period | 0.712 | what the flows deliver; NOT the headline |
| ours ship / our edge | per kernel 1.03-1.43 | the margin our sizing leaves (table column) |
| Dynamatic nextpnr / its edge (edge / STA mean 0.790) | per kernel 1.41-2.52 | the margin nextpnr's SLOW_MAX period leaves |

**Each side's model error (silicon checks the model; it never sets the figure):** Dynamatic's collatz on the board runs to
1.05-1.20 x past its GLS edge (item 64, 4 routes): the GLS is PESSIMISTIC for Dynamatic. Ours: item 65 (claude/board
07f85790ac; flow v16's four collatz routes, a ladder of trims by LUT INIT, the same 33 calls): the measured-band GLS's edge
rung passes on silicon on s1 and s2 (12.717 / 11.610 ns per iteration, within 1 % of the GLS's prediction) and FAILS on s3
and s4 (one call each, a hang in 1 of 2 runs, 16 / 17): the GLS is one rung OPTIMISTIC for ours on 2 of 4 seeds, right on
2. So the two sides' model errors point opposite ways, and on collatz the GLS-edge figure understates ours / Dynamatic.
At both silicon knife edges (ours: the last all-right rung, s1 / s2 edge 12.717 / 11.610, s3 / s4 ke 12.912 / 12.475,
mean 12.43 ns per iteration; Dynamatic: 6.79 ns, its headline 9.45 / item 64's 1.392; 7.19 on item 64's own routes),
**ours / Dynamatic for collatz = 1.83 per iteration (1.73 on item 64's own routes)**; item 65 predicted 1.73 +- 0.04 on
the first. This table's collatz row (1.549, per call set, both at the GLS edge) is the model's figure; the bias is stated
here, not folded in. One kernel, four routes: whether it holds suite-wide is not measured.

**Inputs (PROGRAM: say which):** both sides from the default (rolled) source. Flow v16's routes, not v18 / v19's: v18's in-place
sizing (call latency 0.905 of v17t8 in its A/B) and v19's counted-loop unrolling (12 kernels, -40 % on xorshift s1 locally) are
not in this table; each flow that becomes the flow gets the same table, re-running only our side.

**Not in the mean:**
- share_test_2: Dynamatic's GLS failed on all 4 seeds (status=GLS-FAILED, empty tail). Reproduced locally on
  dynedge38_c's tree 8acc13adfc (run38.sh share_test_2 1): the bits decode (cells/gls/fid/fasm2net.py) refuses 2 of
  Dynamatic's 9 DSP48E1s, so gls38.sh stops under `set -e` before fasm_equiv and the simulation, with nothing in gls.log.
  The two are a 32-bit multiply split over a B cascade (DSP48_X0Y14 BCOUT -> X0Y15 BCIN, X0Y15 OPMODE=1010101: P = M +
  PCIN >> 17) on registered DSP48E1s (fasm2net report.txt). cells/gls/dsp_model.py models the B cascade with every register off only (its check S8).
  A gap in the model, not a Dynamatic failure. Closing it is a cells/gls change (a memo key): it waits until no flow
  that resumes on today's tree is in flight, and needs its own routed-GLS check against the C. Ours has 4 edges.
- Missing routes, by side: ours none (the 8 tasks that timed out in ouredge38_a / _b -- a 3, 9, 10; b 55, 64, 65, 78, 79 --
  came back EDGE from ouredge38_a_r1 / _b_r1 on v19's exact GLS) and 2 at the trim floor (fold64:
  the edge is a bound); Dynamatic nested_loop s3 BUILD-FAILED. A kernel's ratio is over the routes each side has.

**Not yet:** the SLOW_MAX column (PROGRAM: "one column at the measured band, one at SLOW_MAX") -- a second, smaller edge
search; v18 / v19's own rows (v20's now: the predicated form changes 9 kernels, 4 of them above 1.5x here).

## Flow v20's row (2026-12-06 12:1x UTC): geomean 1.017, 12 kernels above 1.5x

Files: ours_v20.tsv, ours_v20_summary.txt, dyn_v20.tsv, table_v20.txt. Rerunning table38.py on the two TSVs reproduces
table_v20.txt byte for byte.
- **ours:** research/tools/ouredge/collect38.sh over ouredge38_v20_a..e (edge_task.sh on flow v20's shipped routes,
  research/data/suite/board/v20 specs, nextpnr a18 8eb763d9512916cd), 152 rows.
  - One task timed out: xorshift s3's edge search, at 6 h (ouredge38_v20_d task 36), so xorshift has 3 / 4 routes.
- **Dynamatic:** two sources.
  - The 16 kernels whose fixture v19 / v20 changed, i.e. the counted loops unrolled x2 and the predicated form x4,
    use dynedge38_v20s_a..d: Dynamatic on the SAME input as ours, its own flow, at its GLS edge (the request's header).
  - The rest use dyn.tsv above (v16's rolled input, unchanged for them).
  - The merge: dyn.tsv's rows for kernels not in dynedge38_v20s, plus collect38 over dynedge38_v20s_a..d.
  - share_test_2 has no Dynamatic row, so it is not in the geomean.
- **Result: ours / Dynamatic at the GLS edge, geomean 1.017 over 36 kernels** (v16: 1.084). The shipped column is
  0.625.
- **Above 1.5x (12):**

  | kernel | ratio | kernel | ratio |
  |---|---|---|---|
  | collatz64 | 2.50 | xorshift | 1.72 |
  | fill | 2.43 | countloop | 1.65 |
  | varshift | 2.42 | sqrtsub | 1.63 |
  | quadrec | 2.09 | collatz | 1.63 |
  | image_resize | 1.82 | twoloops | 1.62 |
  | fold64 | 1.77 | iterative_division | 1.53 |

  while_loop_3 is 1.40 with its 4th route, at the floor.
- **Already measured against these, on later flows (flow A/Bs, not this table):**
  - fill: v21sg, -30.2 % against v20;
  - image_resize: v21bk, -45.9 %;
  - collatz / collatz64 / iterative_division / sqrtsub: K = 8, -10.0 / -14.4 / -14.2 / -10.2 %. The p8 rule is not
    met, because the short loops lose.
  - In flight: um_a / um_b (the unroll and the bank), u4 (x4 unroll: xorshift, countloop, fold64, quadrec, twoloops,
    varshift).

## Flow v22's row (2026-12-07 09:0x UTC): geomean 1.012, 10 kernels above 1.5x

Files: ours_v22.tsv, dyn_v22.tsv, table_v22.txt, made by research/tools/headline38/assemble_v22.sh (rerunning it reproduces
them; table38.py on v20's two TSVs reproduces table_v20.txt byte for byte, so the table code is unchanged).
- **ours:** flow v22 changes the netlist of 8 headline kernels. Their rows are ouredge38_v22: edge_task.sh on v22's routes,
  research/data/suite/board/v22 specs, nextpnr a18 8eb763d9512916cd, 32 / 32 EDGE. They were read from the farm's out
  directory, because the runner had collected nothing since 02:3x UTC. The other 30 kernels keep ouredge38_v20's rows,
  since their routes are the same.
- **Dynamatic:** each kernel on the input ours gets.
  - The 7 changed kernels with a Dynamatic row come from dynedge38_v22s, and image_resize from dynedge38_v22pb.
  - The rest come from dyn_v20.tsv, unchanged.
  - **image_resize's Dynamatic circuit has its stores on RAMB18 port B** (wrap38.py WRAP38_PORTB=1). The shared port the
    other rows use cannot serve v22's image_resize, which loads and stores one memref in one cycle (COLLISION).
  - dynedge38_v22pb's task 5 reran dynedge38_v22s task 1 at that request's GLS. Its sweep was identical, so this is one
    pipeline. The other store kernels keep the shared port: one LUT (address mux / enable OR) on Dynamatic's memory
    paths that this column does not have.
- **Result: ours / Dynamatic at the GLS edge, geomean 1.012 over 36 kernels** (v20: 1.017). The shipped column is 0.617.
  **Above 1.5x: 10** (v20: 12): collatz, collatz64, countloop, fold64, iterative_division, quadrec, sqrtsub, twoloops,
  varshift, xorshift. These are the tight single loops v22 does not touch. fill and image_resize leave the list.
- **The 7 changed kernels with a Dynamatic row:**

  | kernel | ours v20 -> v22 (ns) | Dynamatic v20 -> v22 input (ns) | ratio v20 -> v22 |
  |---|---|---|---|
  | fill | 1683 -> 1215 (-27.8 %) | 692 -> 937 (+35.4 %) | 2.431 -> 1.297 |
  | fir | 38742 -> 27102 (-30.0 %) | 60680 -> 36570 (-39.7 %) | 0.638 -> 0.741 |
  | image_resize | 39366 -> 21228 (-46.1 %) | 21689 -> 17271 (-20.4 %) | 1.815 -> 1.229 |
  | mul_example | 5949 -> 3726 (-37.4 %) | 14079 -> 8530 (-39.4 %) | 0.423 -> 0.437 |
  | sumi3_mem | 57213 -> 45531 (-20.4 %) | 144629 -> 81003 (-44.0 %) | 0.396 -> 0.562 |
  | vector_rescale | 34680 -> 21348 (-38.4 %) | 64942 -> 32499 (-50.0 %) | 0.534 -> 0.657 |
  | video_filter | 38733 -> 23751 (-38.7 %) | 36018 -> 19943 (-44.6 %) | 1.075 -> 1.191 |

  (share_test_2 also changes, 9702 -> 5526 ns, -43.0 %; it has no Dynamatic row.)
- **Against the prediction** (ouredge38_v22.sh's header: geomean about 0.98, above 1.5x 12 -> 10): **the count held, the
  geomean missed** (1.012).
  - fill's predicated store makes Dynamatic's one stage longer (+35 %), so ours / Dynamatic halves there.
  - On the unrolled memory kernels, Dynamatic gains as much as we do or more, -39 .. -50 % against our -20 .. -46 %.
    A reading, not measured: its loop issues two accesses per cycle into one pipeline, while ours adds a bank's
    port per copy.
  - So criterion C's gains are real in absolute time (80 pairs, -14.4 %), but they mostly do not move this ratio.
    image_resize is the exception: our banked port gains more there than Dynamatic's one-RAM loop.
- Unchanged caveats: share_test_2 has no Dynamatic edge; xorshift has 3 / 4 of our routes (v20's timeout).

## Flow v24's row (2026-12-08 04:08 UTC): geomean 0.996, 10 kernels above 1.5x
Flow v24 = v23 + BDC_STORE_LOOPTOKEN_MC=1 (research/data/storetoken/README.md). It changes one kernel's netlist,
video_filter, and leaves its input fixture alone (v22's unrolled c730683e). So the Dynamatic column is v22's unchanged,
and every other kernel keeps its v22 row. Made by research/tools/headline38/assemble_v24.sh: ours_v24.tsv, dyn_v24.tsv,
table_v24.txt.
- **video_filter at the GLS edge** (ouredge38_v24, 4 / 4 EDGE, each with a failing rung below it): 13668 / 13104 / 13368
  / 13596 ns per call (s4's edge is its ship). Mean 13434, against v22's 23751 (-43.4 %). **Ours / Dynamatic 1.191 ->
  0.674** (route extremes 0.611-0.735). Predicted 0.70 (0.62-0.80).
- **Geomean over 36 kernels 1.012 -> 0.996** (predicted about 0.997). The kernels above 1.5x are unchanged, 10: the tight
  single loops (collatz, collatz64, countloop, fold64, iterative_division, quadrec, sqrtsub, twoloops, varshift, xorshift).
- Seed 1's edge was also measured locally (research/data/ouredge38/local_v24_s1), with the same rung, latency and fasm
  md5s as the farm's.

## Flow v25's row (2026-12-08 10:2x UTC): geomean 0.982, 7 kernels above 1.5x

Flow v25 = v24 + research/tools/suite/suite_x4.sh as the per-kernel step: x4 where the x2 route's O share >= 0.5
(research/tools/unroll/oshare.py; no kernel list; research/data/unroll4/README.md "FLOW v25 LANDED"). It changes four
kernels' netlists, countloop / xorshift / twoloops / quadrec, whose x4 routes are v24u4r's seeds 5-8. Ours at the GLS
edge: ouredge38_u4 (16 / 16 EDGE, each with a failing rung below it; nextpnr a18 8eb763d9512916cd). Dynamatic on the
same x4 input at its GLS edge: dynedge38_u4s (16 / 16 OK, seeds 1-4, the image's nextpnr 6e5d224472232d5d). Every other
kernel keeps its v24 row on both sides. Made by research/tools/headline38/assemble_v25.sh: ours_v25.tsv, dyn_v25.tsv,
table_v25.txt.

| kernel | v24: ours / Dyn (ns per call set) | v25: ours / Dyn | **ratio v24 -> v25** | v25 route extremes |
|---|---|---|---|---|
| countloop | 3057 / 1856 | 2094 / 1404 | 1.647 -> **1.492** | 1.415-1.553 |
| xorshift | 13300 / 7755 (3 routes) | 9126 / 6136 | 1.715 -> **1.487** | 1.365-1.623 |
| twoloops | 4779 / 2952 | 3459 / 2438 | 1.619 -> **1.419** | 1.240-1.533 |
| quadrec | 3828 / 1832 | 2898 / 1592 | 2.089 -> **1.820** | 1.719-1.903 |

- Both columns move: Dynamatic gains from x4 too (countloop 1856 -> 1404 ns), so the ratio falls less than our own
  latency (countloop ours -31.5 %, ratio -9.4 %).
- **Geomean over 36 kernels 0.996 -> 0.982.** Above 1.5x: 10 -> 7 (collatz, collatz64, fold64, iterative_division,
  quadrec, sqrtsub, varshift). countloop and xorshift are just under (1.492, 1.487) with route extremes above 1.5.
- Silicon (corrected 2026-12-23): board item 71 ran 5 of these 16 x4 routes, all PASS (countloop s5-s8 and quadrec s5,
  10 / 10 calls each; claude/board results/2026-12-22-item71-u4-partial), and was stopped on purpose; its other 11 are
  superseded (BOARD-QUEUE RUN ORDER NOW). x4 routes of later flows passed too: item 73 (v28 s1: countloop, twoloops,
  xorshift), 73b s2 (countloop, quadrec, twoloops, xorshift), item 75 (v29 s1: 8 x4 routes). These are pass / fail runs
  of the shipped bits on the gate's vectors, not the edge rows' timing.
- Does NOT show: silicon for 11 of v25's 16 x4 routes (quadrec s6-s8, twoloops and xorshift s5-s8); the shipped
  column (0.607) is v24's ship-to-ship figure carried with the same rows.

## Flow v25's row with share_test_2's Dynamatic edge (2026-12-10 02:1x UTC): geomean 0.946 over 37 kernels

share_test_2 had no Dynamatic row: the bits decode refused its registered B cascade (DSP48_X0Y14 BCOUT -> X0Y15 BCIN,
AREG=BREG=1, ACASCREG=BCASCREG=1). cells/gls now models it (S9 in cells/gls/dsp_model.py, prims.v g_reg; tb_dsp_reg.v 792 /
792, its BCOUT fault controls fail; commit 6becb0d785). Dynamatic's share_test_2 at its GLS edge, measured band, run38.sh
locally at that commit (image nextpnr 6e5d224472232d5d, the same staged export $SHARED/dyn38/front as dynedge38_c): seeds
1-4 OK, edges 8060 / 7660 / 8770 / 7850 ps, 2706 cycles over the call set, negctl FAIL and flip ok on each
(dynedge38_st2.tsv). With them (dyn_v25s.tsv = dyn_v25.tsv with these 4 rows in place of its GLS-FAILED ones; ours_v25.tsv
unchanged; table_v25s.txt): **ours / Dynamatic at the GLS edge 0.946 over 37 kernels** (0.982 over 36); share_test_2 0.253
(0.231-0.269): ours 5526 ns per call set, Dynamatic 21878 ns. Above 1.5x unchanged: 7.
Caveats for this row: as for every Dynamatic kernel with a multiply, its registered DSPs have no SDF arcs from nextpnr
(nominal 1000 ps clock-to-out, no setup check), and dyn_sta.py's STA does not launch from them, so edge / STA is 1.16-1.32
here (0.55-0.95 elsewhere); the cascade's register stage is not observable on this kernel's vectors (a one-stage-short
BCOUT gives the same edge), so the bench is that stage's only check.

## The SLOW_MAX column, flow v25's routes (2026-12-10 20:1x UTC): ours / Dynamatic at the GLS edge 0.881 over 37 kernels

Both sides' edges searched again with every arc at prjxray's SLOW_MAX (PROGRAM 2026-12-03 20:30: "one column at the measured
band, one at SLOW_MAX"): ours by smax_ours (149 tasks) + smax_oursr (tasks 83 / 100, which failed on their nodes in 2-5 s),
Dynamatic by smax_dyn (146) + share_test_2 s1-4 run locally (smax/local). research/tools/headline38/assemble_smax.sh with
OURS_OUT = smax_ours's out dir with smax_oursr's 83 / 100 linked in; the Dynamatic side from claude/cluster (its out dir is gone).
Files: ours_smax.tsv, dyn_smax.tsv, table_smax.txt. nextpnr 8eb763d9512916cd (ours), the image's 6e5d224472232d5d (Dynamatic).
- **Geomean ours / Dynamatic, both at the GLS edge: 0.881 over 37 kernels** (digitsum folded into digitdiv); the measured-band
  row on the same routes (table_v25s.txt) is 0.946. Per kernel, SLOW_MAX ratio / measured-band ratio: geomean 0.931,
  0.581 (while_loop_3) to 1.037 (digitdiv). Shipped column 1.108.
- **Above 1.5x: the same 7** as at the measured band (collatz, collatz64, fold64, iterative_division, quadrec, sqrtsub, varshift).
- Rows: ours 150 EDGE, 2 MISSING: tasks 18 (digitdiv s2) and 22 (digitsum s2) ran to the 12 h limit (TIMEOUT), not rerun
  (digitdiv's row stands on 3 seeds). Dynamatic 149 OK of 150. Controls (measured band, must equal v25's rows): ours 149
  fill s1 EDGE 1212 ns, Dynamatic 147 OK 9605 ps.
- **Prediction (session -9, 12-10): 0.90-1.06. Missed, in our favour** (0.881). As a partial at 146 / 149 it already read 0.881;
  video_filter's last two seeds moved its row 0.690 -> 0.686 and the geomean not at all.
- Does not show: why our side gains at SLOW_MAX (each side's edge moves with the arcs on its own critical paths; no
  breakdown was made), anything on silicon (item 64 / 65 measure each side's model error at the band, not at SLOW_MAX).

## Flow v26's row (2026-12-11 11:2x UTC): geomean 0.989 over 36 kernels (0.951 over 37), 8 kernels above 1.5x

Flow v26 = v25 + literal links + the C-element return gate (research/tools/ceret_gate.py) + the runt monitor's .ucap.
exclusion (research/data/suite_v26/README.md: 152 / 152 PASS 4/4 rule-clean EQUIVALENT). Ours, one row per v26 route: the
94 routes whose sdf differs from the v25 row's spec (28 kernels; 11 of them have a changed netlist, the other 17 keep v25's netlist
but were routed differently) take their GLS edge from ouredge38_v26a / b / vf2 / c / d
(research/data/ouredge38/tasks_v26.txt; 94 / 94 EDGE; v26a task 2 from its local rerun); the 58 byte-identical routes keep
their v25 row. nextpnr npnr_a18 8eb763d9512916cd on every one of the 152 rows. Dynamatic = dyn_v25.tsv as it is (v26's
forms are v25's: x4 on countloop / xorshift / twoloops / quadrec). Made by research/tools/headline38/assemble_v26.sh:
ours_v26.tsv, dyn_v26.tsv, table_v26.txt; with dyn_v25s.tsv (share_test_2's Dynamatic edge): dyn_v26s.tsv, table_v26s.txt.

| kernel (netlist changed by v26) | v25: ours / Dyn (ns per call set) | v26: ours / Dyn | **ratio v25 -> v26** | v26 route extremes |
|---|---|---|---|---|
| countloop | 2094 / 1404 | 2130 / 1404 | 1.492 -> **1.517** | 1.390-1.632 |
| fold64 | 4392 / 2486 | 4500 / 2486 | 1.767 -> **1.810** | 1.605-1.966 |
| horner | 4575 / 13254 | 4674 / 13254 | 0.345 -> **0.353** | 0.317-0.380 |
| if_loop_1 | 7470 / 6479 | 7416 / 6479 | 1.153 -> **1.145** | 1.075-1.199 |
| image_resize | 21228 / 17271 | 22029 / 17271 | 1.229 -> **1.275** | 1.147-1.364 |
| quadrec | 2898 / 1592 | 3033 / 1592 | 1.820 -> **1.905** | 1.676-2.067 |
| share_test_2 | 5526 / 21878 | 5211 / 21878 | 0.253 -> **0.238** | 0.209-0.266 |
| twoloops | 3459 / 2438 | 3396 / 2438 | 1.419 -> **1.393** | 1.227-1.476 |
| varshift | 4689 / 1936 | 4908 / 1936 | 2.422 -> **2.535** | 2.355-2.727 |
| video_filter | 13434 / 19943 | 13953 / 19943 | 0.674 -> **0.700** | 0.648-0.757 |
| xorshift | 9126 / 6136 | 8985 / 6136 | 1.487 -> **1.464** | 1.334-1.595 |

- **Geomean over 36 kernels 0.982 -> 0.989; over 37 (with share_test_2) 0.946 -> 0.951.** Our edge per call set, v26 /
  v25: changed netlists 1.012 over 11 (0.943 share_test_2 .. 1.047 quadrec / varshift), unchanged netlists 1.003 over 26
  (0.991 .. 1.039 iterative_division, whose 4 routes were all re-placed). v26 is a correctness step (literal links, the
  return gate), not a speed step; it costs about 1 % here.
- Above 1.5x: 7 -> 8, countloop's 1.492 -> 1.517 (its route extremes straddled 1.5 in v25 already).
- **Prediction (ouredge38_v26a's header, 12-10, before filing): 37-kernel row 0.95 (0.93-0.97) -> 0.951: held. Above 1.5x
  the same 7 +-1 -> 8: held. Per kernel like the suite line's like-for-like ratio (fold64 1.06, horner 1.05, share_test_2
  0.94; unchanged 0.999, changed 1.015) -> fold64 1.025, horner 1.022, share_test_2 0.943, unchanged 1.003, changed 1.012:
  held in direction and within about 4 % per kernel, fold64 and horner smaller than predicted.**
  x4 kernels as their v25 seeds 5-8 within +-8 %: countloop +1.7, xorshift -1.5, twoloops -1.8, quadrec +4.7 %: held.
- Dynamatic's column is v25's (same forms, the image's nextpnr 6e5d224472232d5d); the shipped column (0.610) is ours at
  v26's ship over Dynamatic at its nextpnr clock.
- Does NOT show: silicon (BOARD-QUEUE item 72: v26's 22 changed seed-1 routes, not run yet); safety under back-pressure
  (fold64's 4 shipped routes still carry a negative guarded return, s2 loses a token under forced back-pressure:
  research/data/ceret/split/README.md); the SLOW_MAX column for v26.

## Flow v29's row (2026-12-14 18:0x UTC): geomean 0.856 over 37 kernels (0.895 over 36), 6 kernels above 1.5x

Flow v29 = v28 + trip fusion + the lap cut + the sink-class split + x4 by measurement (c42537904d; research/data/tripfuse/
README.md "Flow v29 declared"). Ours, one row per (kernel, seed), the edge of the route v29 ships there, chosen as
research/data/tripfuse/edge_comp.py chooses it (the composition's own route's edge: parts comp1-4; else the arm + cut's:
cut1 / cut2, which =3 and X4_ALWAYS leave alone): 151 / 152 rows. Missing: digitsum s1 (the farm task never reported;
digitsum is digitdiv's circuit and table38 keeps one row per seed, digitdiv s1's). Two farm tasks with no result were
rerun locally: fold64 s1 x4 (TIMEOUT), digitdiv s1 (unreported) -- research/data/tripfuse/local_comp2_t1, local_comp4_t1.
nextpnr npnr_a18 8eb763d9512916cd on every row; 33 rows are x4.
**Form-matched** (PROGRAM): Dynamatic = dyn_v26s.tsv with the 17 x4 (kernel, seed) outside dynedge38_u4s replaced by
dynedge38_u4b's rows, built from the same x4 input (research/data/dynsame/front_u4b.txt); assemble_v29.sh exits if an
x4 row of ours lacks an x4 Dynamatic row. 13 of the 17 landed on the farm; fold64 s1 was run locally (the request's
task 1, research/data/dynsame/local_u4b/fold64_s1: edge 18260 ps, 152 runs, negctl FAIL, flip ok, image nextpnr
6e5d224472232d5d); fold64 s2-4 never reported (the farm runner went silent at 09:34 UTC). A (kernel, seed) missing on
one side is left out on both, so **fold64's row is seed 1 alone**. Made by research/tools/headline38/assemble_v29.sh:
ours_v29.tsv, dyn_v29s.tsv, table_v29s.txt; with Dynamatic at its faster form per (kernel, seed): dyn_v29best.tsv,
table_v29best.txt. Comparison: research/tools/headline38/cmp_tables.py table_v26s.txt table_v29s.txt.

- **Geomean (table_v29s.txt) 0.856 over 37 kernels; v26's row on the same 37: 0.951; v29 / v26 0.899** (our edge
  v29 / v26 0.899). Without share_test_2: 0.989 -> 0.895.
- Above 1.5x: 8 -> 6 (collatz 1.501, collatz64 1.600, countloop 1.560, fold64 1.626 (seed 1), quadrec 1.641, varshift
  1.725); iterative_division and sqrtsub dropped under.
- Worse than v26: countloop 1.517 -> 1.560, loop_path 1.444 -> 1.496 (our edge +2.8 % / +3.7 %; Dynamatic the same).
- **Form-matching does not carry the number**: with Dynamatic at its faster form (x2 or x4, per (kernel, seed)) the row
  is 0.858 over 37 (table_v29best.txt). Dynamatic's x4 is slower than its x2 on fold64 s1 (1.055), horner s2-4,
  iterative_sqrt s3, varshift s2 / s3 (1.01-1.12); faster on iterative_sqrt s1 (0.93), lfsrfind s2-4 (0.90-0.96),
  countloop / quadrec / twoloops /
  xorshift.
- dynedge38_u4b's prediction (x4 / x2 from the cycle ratio times one clock rise of x1.2-1.5) failed on 13 of 14 rows:
  Dynamatic's clock on the x4 input is per kernel (horner x0.99-1.17, iterative_sqrt x0.93 / 1.11, varshift x1.42-1.72,
  fold64 x1.69).
- At ship (not the headline): shipped column 0.518.
- Silicon (corrected 2026-12-23): BOARD-QUEUE item 75 ran v29's 35 seed-1 shipped routes on 2026-12-22: 35 / 35 PASS
  (8 of the 35 are x4), 277 / 277 calls (claude/board results/2026-12-22-item75-v29-seed1). A pass / fail check of the shipped
  bits on the gate's vectors (1-19 calls per route), not of this table's edge figures.
- Does NOT show: silicon for v29's seeds 2-4, or for the edge-trimmed bits the rows are measured on; the board's time per
  call against the model (not computed for item 75); fold64 seeds 2-4 on Dynamatic's side; digitsum s1 on ours
  (covered by digitdiv s1, the same circuit).

## The full suite (owner, PROGRAM 2026-12-22 02:05 UTC): the 37 + the validation set's 21, flow v30 data

Since the validation set joined the suite (research/data/validation/README.md "Merged into the suite"), the headline is
reported over the full suite with the 37's figure beside it: research/tools/headline38/assemble_full_v30.sh ->
full_v30/ (table_s.txt the headline's form-matched column, table_best.txt Dynamatic's faster form, summary.txt the full
suite / the 37 / the validation's rows side by side, CHECKS.txt). It routes nothing: it reads ours_v30.tsv / dyn_v30s /
dyn_v30best (assemble_v30.sh) and research/data/validation/table/ (assemble_val.sh), pairs each group by its own rule and
makes one table38.py table; its checks require each group's own table to equal the committed one line for line
(bodycmp.py: a table committed before table38.py's handshake column is compared without it, once that column is checked to
be the headline ratio on every row). The headline's names, groups and refusals (rows with reasons, never dropped): research/tools/headline38/suite_full.txt.
