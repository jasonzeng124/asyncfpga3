# ouredge38: OUR GLS edge on the 38 headline kernels (the counterpart of dynedge38)

For the owner's headline of 2026-12-03 20:30 (PROGRAM: ours / Dynamatic, each design at its simulated GLS edge, through
the same model). Dynamatic's side: research/cluster/requests/dynedge38_{a,b,c}.sh (research/tools/dyn38/,
research/data/dynsil/k38/README.md).

- **Routes** (tasks.txt): every v16 board spec of the 38 kernels of research/data/dynsil/k38.txt (research/data/suite/board/v16/,
  the headline's routes, nextpnr a13 d1eac53c4368a52a). digitdiv and digitsum have 2 such routes, share_test_1 has 3,
  and video_filter none: its route is v14s234's s4, on the farm's image toolchain. 144 tasks:
  - part a: 15 scalar kernels, 60 routes;
  - part b: 21 memory kernels, 80 routes;
  - part c: the 2 divider kernels, 4 routes.
- **Method**: research/tools/ouredge/edge_task.sh, research/data/ouredge/'s method (collatz) for any kernel. Its header has
  the steps:
  - Rebuild the route byte for byte. research/tools/rebuild_prefix.sh does this in the tree before bdc/mem.py's memory-port
    fix, which changed every memory kernel's netlist.
  - Run the knife-edge rule (ke_iter.sh).
  - The ladder runs ship >= ke >= ke1 >= d1 >= ... >= all1. Each rung keeps the same placement and routing, with lines
    shortened by LUT INIT only.
  - Each rung is judged by margin_gate.sh at the board's measured band, on the suite's vectors (the calls dynedge38 uses),
    against the C.
  - The search runs top down at META 0. The edge must also pass META 1 and 2.
- **Per-call figure**: lat = suite_one.sh's lat_call_sum_ns (per call latmin x 12 ns, summed). ratio = lat_edge / lat_ship
  on the same route. The headline takes ours at the edge as this route's lat_edge.

## Local proof (2026-12-03, this job, a13, 2 CPUs per task, node load ~30)

| route | ke | chain (rungs that differ) | edge | first fail (how) | elements removed | lat ship / edge ns | ratio | ship_repro | runs | wall |
|---|---|---|---|---|---|---|---|---|---|---|
| collatz s1 | stable at step 2 | ship ke ke1 d1 .. d10 | d2 (META 0, 1, 2) | d3: 13/17, mismatches | 37 | 24192 / 22164 | 0.916 | same (4202 cycles) | 9 | 62 min |
| fill s1 | step 1 reverted: ke = ship | ship d1 .. d18 | d1 | d2: 0/5, memory wrong, 124 RAMB18 timing events | 44 | 2136 / 2016 | 0.944 | same (418) | 5 | 28 min |
| mul_example s1 | stable at step 1 | ship ke ke1 d1 .. d30 | ke | ke1: 0/3, memory wrong, 1808 RAMB18 timing events | 14 | 5760 / 5400 | 0.938 | same (990) | 5 | 30 min |

collatz s1 reproduces research/data/ouredge/ rung for rung. The cycles of ship, ke, ke1, d1 and d2 are 4202 / 4135 / 4034 /
3901 / 3864, as its ladder. d2 passes at META 1 and 2 with 3846 cycles. d3 fails 13/17. With col18 alone, research/data/ouredge/
also put s1's edge at d2; item 64's col_wide calls moved it to d1. The suite's vectors are the ones dynedge38 uses.

## What it does not show

- **Trimmable lines only.** LUT1 lines stay at their built length. A re-route at knife-edge sizes is a different route
  and is not measured.
- **The GLS's edge, not silicon's.** One operating point: the measured band, no scatter, META 0-2. It is never a size
  to ship.
- **The suite's vectors only.** Another call could move an edge up: col_wide did so on collatz s1.
- **Fewer than 4 routes** for digitdiv, digitsum (2), share_test_1 (3) and video_filter (1, a v14 route).
