# The Dynamatic ratio with both sides at one corner (owner, 2026-11-29: "first job")

PROGRAM.md, "Resumed by the owner, 2026-11-29": nextpnr-xilinx's chipdb sets every arc's delay to max(SLOW_MIN,
SLOW_MAX), so Dynamatic's routed periods (research/data/suite/dynamatic/routed/) are slow-corner figures, while our own
column is simulated with the delay bands fitted to the board. The headline's "ours / Dynamatic 0.92" (flow v10) mixed
the two. This directory restates it with both sides at one corner, twice: both at SLOW_MAX, and both at the band the
board was measured at. From now on every Dynamatic ratio names the corner of each side.

**Result (2026-11-29 12:3x UTC; flow v10's headline, 38 kernels with a ratio): with both sides at one corner the
automatic column is slower than Dynamatic's on-merges circuit -- 1.08x at our flow column, 1.23x at the board's
measured band, 1.38x at prjxray's SLOW_MAX. The published 0.92 compared ours at our flow column with Dynamatic at
nextpnr's SLOW_MAX.** Table and method below; research/JOURNAL.md 2026-11-29 has the run.

## Result

| comparison | geomean, 38 kernels | digitsum counted once (37) |
|---|---|---|
| as published: ours at our flow column / Dynamatic at nextpnr's SLOW_MAX (two corners) | 0.923 | 0.951 |
| **both at our flow column** (LUT / routing 0.288, chains 0.21, CARRY4 / F7F8 / FF at SLOW_MAX) | **1.079** | 1.111 |
| **both at the board's measured band** (2026-11-29: 0.2305, CARRY4 0.365, F7 0.32) | **1.228** | 1.265 |
| **both at prjxray's SLOW_MAX** | **1.382** | 1.422 |
| deployed (named apart): ours at the measured band / Dynamatic at nextpnr's sign-off period | 0.914 | 0.941 |

- The first row reproduces the published 0.92 from the same data (our P at the flow column is the P the flow recorded,
  on every route; Dynamatic's nextpnr period is the record's), and the second equals the auditor's own restatement
  (T187: 1.080) -- both STA implementations on one delay calculator agree to the ps (14 kernels compared).
- The owner's projection ("roughly 1.7x with both sides at one corner") is not borne out: 1.23x at the measured band,
  1.38x at SLOW_MAX. Our side scales more than Dynamatic's from the flow column to SLOW_MAX (x1.96 against x1.53 per
  iteration, geomeans over the 38 kernels) because 42 % of our critical cycle is delay chains, which the flow column puts at 0.21 of the band.
- Per kernel (measured band): ours is faster where Dynamatic's on-merges circuit needs several cycles per iteration
  (digitdiv / digitsum 0.42, sumi3_mem 0.40, iterative_sqrt 0.43, horner 0.44, memsum 0.53, ipow / dot2 0.56, share_test_1
  0.58, fir 0.63, while_loop_3 0.64), slower where it runs one (countloop 1.97, collatz64 / xorshift 1.86, fold64 1.83,
  sqrtsub 2.28, varshift 2.98, fill 3.28, quadrec 4.21, image_resize 6.49).
- **Where the time goes at the measured band** (research/tools/corner/corner_decomp.py; ours on the 11 routes timed with
  their event graphs here, Dynamatic on all 248): our critical cycle is matched-delay chains 0.42 / handshake wire between
  cells 0.27 / cells 0.13 (medians; 88 % of it is routing wire, chain hops included, on collatz and branchloop);
  Dynamatic's critical path is wire 0.76 / cells 0.21 / flop 0.03.

Routes: ours 122 timed (of flow v10's 171 judged clean routes; the 49 of the 13 kernels with no ratio in the headline
are not timed), every one's P at the flow column equal to the recorded P to the ps (none refused); timed both here
and on the farm (corner_v10a / corner_v10b): see below. Missing: loop_path s4 and single_loop s4 (their farm
tasks reached the 240-min limit after three routes each; both kernels' figures are medians of three), iterative_sqrt
s1 / s2 (no P on either route, as recorded). 44 routes timed both here and on the farm, equal to the ps (12:4x). Dynamatic: 248 routes, every recorded seed's Fmax reproduced to the digit.
isprime (the headline's "not a ratio yet") and stencil_2d stay out of every mean, as in the headline; test_stdint has
no measured Dynamatic figure. Regenerate: `python3 research/tools/corner/corner_table.py --ours
research/data/corner/data/local/rows_*.tsv research/data/corner/data/farm/*/*/rows.tsv --fit
research/data/corner/data/local/fit research/data/corner/data/farm/*/*/fit --dyn research/data/corner/data/dyn/*.tsv`.

| kernel | our routes | ours ns/iter: flow column (headline) / SLOW_MAX / measured band, median | Dynamatic routes, cycles/iter | Dynamatic ns/iter: nextpnr (headline) / prjxray SLOW_MAX / measured band / flow column | ratio headline (two corners) | ratio both SLOW_MAX | ratio both measured | ratio both flow column |
|---|---|---|---|---|---|---|---|---|
| binary_search | 3 | 34.39 / 68.05 / 34.13 | 4, 3.02 | 30.76 / 39.78 / 21.84 / 25.51 | 1.12 | 1.71 | 1.56 | 1.35 |
| branchloop | 2 | 34.32 / 67.83 / 33.89 | 4, 3.44 | 28.73 / 38.65 / 22.52 / 25.26 | 1.19 | 1.76 | 1.50 | 1.36 |
| brhash | 2 | 34.71 / 68.08 / 34.29 | 4, 3.00 | 34.22 / 42.47 / 25.54 / 28.82 | 1.01 | 1.60 | 1.34 | 1.20 |
| collatz | 4 | 15.71 / 30.13 / 15.23 | 4, 1.00 | 13.79 / 17.62 / 9.45 / 11.38 | 1.14 | 1.71 | 1.61 | 1.38 |
| collatz64 | 4 | 20.92 / 40.71 / 20.57 | 4, 1.00 | 16.90 / 20.46 / 11.03 / 13.33 | 1.24 | 1.99 | 1.86 | 1.57 |
| countloop | 4 | 18.21 / 34.45 / 17.63 | 4, 1.00 | 11.73 / 14.99 / 8.95 / 10.31 | 1.55 | 2.30 | 1.97 | 1.77 |
| digitdiv | 1 | 144.40 / 298.03 / 147.41 | 4, 40.00 | 476.35 / 622.41 / 353.13 / 396.32 | 0.30 | 0.48 | 0.42 | 0.36 |
| digitsum | 1 | 144.40 / 298.03 / 147.41 | 4, 40.00 | 476.35 / 622.41 / 353.13 / 396.32 | 0.30 | 0.48 | 0.42 | 0.36 |
| dot2 | 4 | 29.61 / 57.81 / 29.52 | 4, 5.98 | 64.05 / 92.01 / 52.67 / 59.55 | 0.46 | 0.63 | 0.56 | 0.50 |
| fill | 4 | 30.16 / 58.75 / 29.74 | 4, 1.00 | 12.40 / 15.57 / 9.08 / 10.45 | 2.43 | 3.77 | 3.28 | 2.89 |
| fir | 2 | 24.27 / 48.08 / 24.18 | 4, 6.00 | 51.70 / 71.79 / 38.15 / 45.05 | 0.47 | 0.67 | 0.63 | 0.54 |
| fold64 | 3 | 21.99 / 42.94 / 21.68 | 4, 1.00 | 16.72 / 20.15 / 11.83 / 13.64 | 1.31 | 2.13 | 1.83 | 1.61 |
| gather | 3 | 54.56 / 109.76 / 54.94 | 4, 6.98 | 80.14 / 109.50 / 60.85 / 69.59 | 0.68 | 1.00 | 0.90 | 0.78 |
| horner | 4 | 20.92 / 40.94 / 20.74 | 4, 5.00 | 60.24 / 79.24 / 47.12 / 53.98 | 0.35 | 0.52 | 0.44 | 0.39 |
| if_convert | 4 | 55.44 / 110.04 / 55.23 | 4, 6.00 | 80.54 / 105.81 / 60.29 / 67.74 | 0.69 | 1.04 | 0.92 | 0.82 |
| if_loop_1 | 2 | 26.18 / 51.49 / 25.99 | 4, 1.99 | 23.30 / 30.14 / 17.65 / 20.24 | 1.12 | 1.71 | 1.47 | 1.29 |
| if_loop_2 | 4 | 31.37 / 61.94 / 31.30 | 4, 1.99 | 22.41 / 29.49 / 17.42 / 19.94 | 1.40 | 2.10 | 1.80 | 1.57 |
| iir | 2 | 49.54 / 98.94 / 49.28 | 4, 6.00 | 55.52 / 77.09 / 41.30 / 49.16 | 0.89 | 1.28 | 1.19 | 1.01 |
| image_resize | 1 | 77.38 / 151.76 / 76.83 | 4, 1.97 | 16.10 / 22.58 / 11.84 / 13.91 | 4.80 | 6.72 | 6.49 | 5.56 |
| ipow | 2 | 20.18 / 39.87 / 19.89 | 4, 5.00 | 45.58 / 60.79 / 35.75 / 39.89 | 0.44 | 0.66 | 0.56 | 0.51 |
| isprime | 1 | 335.10 / 627.13 / 326.32 | 4, 1.00 | 11.74 / 15.80 / 9.57 / 10.50 | 28.54 | 39.70 | 34.10 | 31.92 |
| iterative_sqrt | 3 | 60.09 / 120.65 / 60.17 | 4, 9.98 | 178.68 / 230.80 / 141.53 / 153.85 | 0.34 | 0.52 | 0.43 | 0.39 |
| lfsrfind | 4 | 21.10 / 40.71 / 20.68 | 4, 2.00 | 15.25 / 21.48 / 11.66 / 13.27 | 1.38 | 1.90 | 1.77 | 1.59 |
| loop_path | 3 | 42.86 / 84.66 / 42.51 | 4, 2.00 | 29.63 / 38.94 / 21.98 / 25.77 | 1.45 | 2.17 | 1.93 | 1.66 |
| memsum | 4 | 27.38 / 53.28 / 27.24 | 4, 5.98 | 68.85 / 93.16 / 51.68 / 58.80 | 0.40 | 0.57 | 0.53 | 0.47 |
| mul_example | 4 | 61.25 / 121.54 / 60.75 | 4, 9.91 | 71.11 / 93.40 / 49.00 / 58.24 | 0.86 | 1.30 | 1.24 | 1.05 |
| nested_loop | 4 | 48.74 / 96.42 / 48.52 | 4, 6.00 | 52.01 / 63.24 / 37.70 / 42.48 | 0.94 | 1.52 | 1.29 | 1.15 |
| quadrec | 3 | 39.48 / 74.21 / 38.06 | 4, 1.00 | 11.58 / 15.24 / 9.03 / 10.20 | 3.41 | 4.87 | 4.21 | 3.87 |
| share_test_1 | 1 | 27.09 / 54.81 / 26.95 | 4, 6.00 | 62.63 / 85.46 / 46.51 / 53.87 | 0.43 | 0.64 | 0.58 | 0.50 |
| share_test_2 | 4 | 96.96 / 189.00 / 95.73 | 4, 8.92 | 77.76 / 106.17 / 57.44 / 66.05 | 1.25 | 1.78 | 1.67 | 1.47 |
| single_loop | 3 | 48.53 / 94.94 / 48.37 | 4, 6.00 | 51.41 / 65.15 / 39.22 / 43.42 | 0.94 | 1.46 | 1.23 | 1.12 |
| sqrtsub | 4 | 20.59 / 40.41 / 20.42 | 4, 1.00 | 12.11 / 15.29 / 8.97 / 10.32 | 1.70 | 2.64 | 2.28 | 2.00 |
| sumi3_mem | 4 | 25.61 / 50.58 / 25.43 | 4, 9.99 | 84.60 / 117.96 / 63.00 / 74.88 | 0.30 | 0.43 | 0.40 | 0.34 |
| test_stdint | 4 | 51.99 / 101.39 / 50.74 | 4, - | - / - / - / - | - | - | - | - |
| twoloops | 1 | 14.71 / 28.61 / 14.37 | 4, 1.00 | 11.81 / 14.75 / 8.62 / 9.97 | 1.24 | 1.94 | 1.67 | 1.48 |
| varshift | 4 | 27.39 / 53.69 / 27.19 | 4, 1.00 | 12.48 / 15.61 / 9.14 / 10.42 | 2.20 | 3.44 | 2.98 | 2.63 |
| vector_rescale | 3 | 55.53 / 108.06 / 54.34 | 4, 6.00 | 50.72 / 67.60 / 36.07 / 43.01 | 1.09 | 1.60 | 1.51 | 1.29 |
| video_filter | 1 | 72.73 / 138.92 / 71.10 | 4, 5.93 | 56.04 / 80.75 / 41.95 / 49.14 | 1.30 | 1.72 | 1.70 | 1.48 |
| while_loop_3 | 4 | 25.30 / 50.28 / 25.20 | 4, 5.00 | 50.60 / 64.79 / 39.21 / 43.71 | 0.50 | 0.78 | 0.64 | 0.58 |
| xorshift | 4 | 15.78 / 29.64 / 15.36 | 4, 1.00 | 11.48 / 14.00 / 8.25 / 9.58 | 1.38 | 2.12 | 1.86 | 1.65 |

Units ns per iteration; "cycles/iter" is Dynamatic's simulated cycles per iteration (research/tools/suite/
dynamatic_ref.tsv); branchloop / brhash are latency fits at each corner (corner_routes.sh VEC=all).


## The corners

| name | LUT, routing, delay chains | CARRY4 | MUXF7/F8 | slice FF, RAMB18 | where from |
|---|---|---|---|---|---|
| **slowmax** | 1 | 1 | 1 | 1 | every arc at prjxray's SLOW_MAX: the corner nextpnr times at |
| **meas** | 0.2305 | 0.365 | 0.32 | 0.2305 | the board, 2026-11-29 night: BOARD-QUEUE item 36 (claude/board results/2026-11-29-item36-carry: LUT-only rings x 0.233 / 0.228, CARRY4 y 0.37 / 0.36, MUXF7 0.32); FF and RAMB were never measured and sit at the LUT band on both sides |
| **worst** (our flow's column) | 0.288 (chains 0.21) | 1 | 1 | 1 | research/tools/eventgraph/fullstack_dump.sh: the column every P in the headline was measured at |

A band b puts an arc at FAST_MIN + b (SLOW_MAX - FAST_MIN) of its prjxray triple (cells/gls/gen.py, corner_sdf.py).
"meas" is that night's operating point: the August ring route ran 7.7 % faster that night than in August, so it is not
August's (the August kernels sat at x 0.211-0.227 and the August rings at 0.288; BOARD-QUEUE item 48 asks whether a
kernel moves with the rings).

## How each side is measured

**Ours** (research/tools/corner/): every judged rule-CLEAN route of flow v10 (research/data/corner/specs_v10: one
board_rebuild.sh spec per route, research/tools/suite/mk_board_specs.py --all; 168 farm routes + the three finished
locally) is rebuilt byte for byte (board_rebuild.sh: the route's sdf must equal the farm's and every recorded trim
must apply; where the judged trimmed fasm is known -- the 50 routes of research/data/suite/board/suite_v10 -- it must
equal it too, elsewhere it is reported, BQ_FASM_REPORT=1), and P -- the timed event graph's period, exactly as
lane2_run.sh measures it for the flow -- is measured at each corner (p_corner.sh: research/tools/corner/
fullstack_bands.sh is fullstack_dump.sh with its bands settable). **Check on every route:** P at `worst` must equal
the P the flow recorded for that route, to the ps; a route that does not is left out and listed. A kernel's figure
is the median over its routes, as in the headline. Kernels whose headline P is a fit of call latency on trip count
(the event graph's marker on another loop: branchloop, brhash) are re-fitted at each corner from the gate's own
vectors run at that corner (corner_routes.sh VEC=all; suite_table.py's slope on Dynamatic's header executions).

**Dynamatic** (research/tools/suite/dyn_corner.sh, dyn_sta.py): each kernel's on-merges circuit is re-made exactly
(hw.mlir md5 = the record's), each of the 4 recorded seeds re-routed (nextpnr's Fmax must equal the record's to the
digit), and the route timed by research/tools/suite/dyn_sta.py: nextpnr's method (flop to flop, clk->Q + arcs +
setup, no clock-tree skew, combinational loops left out as --ignore-loops does) on an SDF at any band. **Check:** on
nextpnr's own SDF it reproduces nextpnr's period on every route (to the rounding of the MHz figure). The corner SDFs
come from cells/gls/fid/xray_delay.py, the prjxray delay calculator our own simulation uses, so both sides of every
ratio below use one delay model. ns per iteration = the mean period over the 4 routes x Dynamatic's simulated cycles
per iteration (research/tools/suite/dynamatic_ref.tsv), as the headline has it.

**nextpnr's SLOW_MAX is not prjxray's SLOW_MAX.** On the same routes, prjxray's calculator at SLOW_MAX gives periods
1.15-1.45x nextpnr's own (nextpnr lumps each pip into one number with a Manhattan guess of the wire; prjxray builds the
route's RC tree with fanout loading and site pins: xray_delay.py's header). So "both at SLOW_MAX" is stated with
prjxray's calculator on both sides, and nextpnr's own figure is kept beside it, named as nextpnr's.

## What this does not show

- Dynamatic on the board: its periods are static timing, ours simulated event-graph periods; neither side here is a
  measurement of silicon. The board's own ratio would need Dynamatic's circuit built and run (not queued).
- A synchronous circuit is clocked for its sign-off corner on every board; ours runs at whatever its silicon does.
  The "deployed" comparison is therefore ours at the board's band against Dynamatic at its sign-off corner: it is
  given below as a separate, named row, not as the headline.
- Dynamatic's MILP buffer placement (fpga20 / fpl22): the cluster's Dynamatic has no MILP solver ("CBC not installed!"
  in dynamatic-opt); on-merges is the baseline, as before. On the memory kernels on-merges waits ~6 cycles per
  iteration where a solver placement may reach 1-2, so those ratios flatter us.
- Memory kernels: Dynamatic's routed period has no BRAM in it (the I/O wrapper); ours includes the RAMB18 read.
