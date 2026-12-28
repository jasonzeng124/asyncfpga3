# vvp on a build draw and on a Dynamatic edge draw, profiled (owner 2026-12-21 21:20 UTC, "measure first")

A helper of the research agent made this, 2026-12-21 21:3x-23:3x UTC. Working data (images, VCDs, runs: q4/, dyn/, ivl_*
builds) is in /tmp/bot/speed/vvp/ and was not kept. Here: the scheduler patch, the scripts, and the Dynamatic edge rows
it used. toolchain.sh passed with npnr_a18 (nextpnr 8eb763d9512916cd). Times are user CPU; the node's load was 60-94, so
two identical runs can differ by +-15 %.

## Where the time goes
- **Our side, quadrec s4 x8 ship judge** (research/tools/eventgraph/bench_gate.sh):
  - build 57 s; vvp load of the 571 MB image 28 s;
  - batches 0-2 (0-9.4 us simulated): 11 s, ~1 s per us;
  - from 9.406 us, inside the n=256 batch, **a glitch storm: ~240 s CPU per 100 ns simulated, > 98 % of the judge**
    (the "before" run was past 6400 s and still going).
  - The storm is ~30 ps pulse trains in uaddi16, the x8 body's fused add chain (2272 cells, 64 CARRY4). There is no
    combinational loop: the transport wire model (-DGLS_TRANSPORT_IC) passes every pulse, so the pulses multiply.
  - Signal changes by construct: ICBUF 13.5 %, LUT internals ~45 %, F7 / F8 muxes 15 %, CARRY4 10 %. X values and
    $display output are negligible.
  - gprof: schedule_event_ is 20.8 %; vvp scans its list of pending time steps linearly for every delayed event.
- **Dynamatic, fold64 s2**: load 22 s; ~3 s per us between calls, ~400 s per us inside long calls (the same kind of
  storm). One run at 37040 ps costs 872 s.

## Idle cores
- suite_one.sh draws already use both cores.
- edge_task.sh judges ship alone (96 min on quadrec with one core idle). Its META 1 / 2 stage runs 2 judges on 4 cores.
- edge38.sh runs the refinement window lowest period first. Top-down with a stop gives the same EDGE / FIRST_FAIL by
  construction: ~12 % of runs on the farm's 354 tasks (the search replay, research/data/speed/search/, found the same).

## Candidates
| candidate | exact? | before -> after | same results? |
|---|---|---|---|
| A. scheduler index (vvp_sched_index.patch: an index over pending time steps) | by construction | Dynamatic full run 872 -> 674 s (-23 %); quadrec storm -14..-25 % | event counts identical everywhere; full-signal VCD of the storm window byte-identical; Dynamatic run.log identical |
| A + a full-table lexer | yes | load 29 -> 25 s; Dynamatic full run 555 s (-36 %, run alone, not paired) | run.log identical |
| PGO; sampler without its `armed` flag | - | nothing beyond noise | - |
| inertial wires (built without -DGLS_TRANSPORT_IC) | **NO** | quadrec full judge 103 s vs 6400+ s; Dynamatic 58 s vs 872 s | quadrec: same verdict and BENCHRES lines. **Dynamatic at 19645 ps: call 5 passes where transport fails, so it MOVES the edge** |

The bar is not yet met for A on our side: the two full quadrec runs (before / after) were still going at 23:3x UTC.
scripts/finish_check.sh compares their verdicts, CPU and lines when they end.

## What follows (helper's recommendations; nothing adopted)
1. Ship the patched vvp (A plus the lexer change) as the patched nextpnr is shipped: a binary under research_tc, with a
   fingerprint check shown to FAIL on the stock vvp, and a glsval-style farm check before it replaces the current one.
   Expected 15-35 % off simulation CPU.
2. Walk Dynamatic's refinement window top down with a stop (exact, ~12 % of runs).
3. **The big lever (15-60x) is the wire model's "any pulse width passes" assumption.** Rejecting pulses below the full
   delay changes edges, so a minimum pulse width needs the owner's decision and board evidence (CLAUDE.md: simulation
   is not silicon). This is also exactly what a compiled simulator would have to reproduce: a storm costs the same
   events in any engine unless the model changes.
4. Run the next rung's META 1 / 2 speculatively in edge_task.sh, on its idle cores.
