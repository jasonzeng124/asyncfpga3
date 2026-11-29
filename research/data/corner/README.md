# The Dynamatic ratio with both sides at one corner (owner, 2026-11-29: "first job")

PROGRAM.md, "Resumed by the owner, 2026-11-29": nextpnr-xilinx's chipdb sets every arc's delay to max(SLOW_MIN,
SLOW_MAX), so Dynamatic's routed periods (research/data/suite/dynamatic/routed/) are slow-corner figures, while our own
column is simulated with the delay bands fitted to the board. The headline's "ours / Dynamatic 0.92" (flow v10) mixed
the two. This directory restates it with both sides at one corner, twice: both at SLOW_MAX, and both at the band the
board was measured at. From now on every Dynamatic ratio names the corner of each side.

**Results: see the table below (filled when the runs finish; research/JOURNAL.md 2026-11-29 has the state).**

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
