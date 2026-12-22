# A compiled event-driven simulator generated for our routed netlist (owner 2026-12-21 22:37 UTC: "compiling to code and running it is a very good idea, i think we should do it")

A helper of the research agent made this prototype, 2026-12-21 22:4x-00:2x UTC. The code is kept here as the record: gen_sim.py, netparse.py, rt.c,
bench.c, build.sh, cmp_trace.py, perturb.py; the runs' timing files are in timing/. Working data (b1/, b2/ binaries, d1/,
d2/ draws, ref/, nc/ negative controls) is in /tmp/bot/speed/gen/ and was not kept. Nothing in the tree was changed and
nothing is adopted: it is NOT in any flow.

## What it is
- gen_sim.py turns one baked netlist (cells/gls/gen.py's netlist_split.v) into C, compiled once per route with gcc -O2.
- Engine: a timing wheel of 2^16 slots, each with active / inactive / non-blocking-assign queues in vvp's order.
- Delays are an int32 table read at run time, keyed by a hash of the structure, so one binary serves every draw of a
  route. A table from a different structure is refused at load. By default the wire-then-pin copy is merged into one
  scheduled event per pin; -faithful keeps the two steps.
- The bench (cells/gls/ps/ps7_bench.v + tb_ps.v, v1 vector files) is ported to C (bench.c).
- Random draws reuse iverilog's own $dist_normal code with the same seed formulas.

## Coverage on its route (quadrec s4 x8 ship: netlist_split.v md5 4100d180..., the vvp / CVC helpers' route; nextpnr 8eb763d9512916cd)
- Covered:
  - 60344 ICBUF wires (transport delay);
  - 9356 LUTs with the full fid model: per-pin delayed copies, the 1 ps sampler, the feedback resolver with its seeded
    draws;
  - 787 F7 / F8 muxes, 108 CARRY4 (all 52 arcs);
  - 202 flip-flops (setup / hold-window metastability, runt pulses), 2 latches, clock buffer, output buffers, pads,
    constants;
  - gsplit's cycle model; X handling and start-up in vvp's time-0 order.
  - Unknown cell types, parameters or ports are refused at generate time.
- Ported but never exercised: the LUT runt / metastability path. No LUT drew a sample on these draws; the flip-flop
  path did, 14 draws per full run.
- **Not covered yet:** RAMB18, DSP48E1, memory kernels (v2 vectors, MEMDIR / MEMOUT / MEMDUMP), the runt and memory-port
  monitors (PS_RUNTS, PS_MON_GEN), META_VERBOSE output, Dynamatic's host bench. An x in the bench's DONE / HANG string
  merge: the run is refused.

## Checks against vvp
- **Draw 1:**
  - 3 calls: run.log byte-identical.
  - The full judge (10 calls): run.log byte-identical to vvp's 7933 s reference (PASS 10/10, cycles 546); 3 repeats
    agree.
  - Every top-level net over 0-3.1 us (32698 nets, 148756 changes): identical.
- **Draw 2:** the same binary, a new delay table, no recompile (bench_gate's draw:2: chain / rest / carry 0.2587 /
  0.2487 / 0.6024, seed 2; same structure hash 752c9dfbcdc779ca, 99042 of 134457 values changed).
  - 3 calls: run.log byte-identical, and different from draw 1's (batch 2: 42 cycles, not 40).
  - Nets over 0-3.1 us: identical.
  - The storm window 9.40-9.42 us (68137 nets, 11.12 M changes): identical.
  - The flip-flop metastability window 6.90-6.93 us (8 random draws): identical at META_SEED 0 and at META_SEED 7.
- **Negative controls:**
  - draw 1's table against vvp's draw 2: DIFFERENT (bench lines and 24934 nets);
  - +1 ps on one wire: bench lines IDENTICAL, net trace DIFFERENT from that net on;
  - the time-0 ordering bug re-injected: FAIL 0/3;
  - +FID_LEVEL_PS=2: DIFFERENT, and equal to CVC's run with the same setting.
- **Not caught:** moving the 1 ps sampler's wake-up into the same picosecond's inactive queue (both checks compare
  end-of-step values only). Earlier, a wrong CARRY4 arc stride passed the bench lines and was caught only by the net trace.
  **Bench lines alone are a weak check: the bar for this engine must include net traces.**

## CPU (user s; node load 72-90 on 16 CPUs; repeats scatter ~+-15 %)
| | vvp | CVC (research/data/speed/cvc/) | generated |
|---|---|---|---|
| full judge, 10 calls | 7933 (one run) | 749 / 855 | **180** (median of 163.9 / 180.0 / 203.5) |
| to 9.5 us (94 ns into the storm) | 294.8 (median of 3) | - | 5.06 (median of 3) |
| 3 calls, no storm | 38.72 (28.6 s of it loading the image) | 2.51 | 0.09 |

- Storm traffic, the same unit for both engines: 9.406-9.5 us holds 36.46 M end-of-step changes on top-level nets.
  vvp ~0.14 M changes / s; this engine ~7.4 M / s, ~52x. On the full judge it runs ~10.4 M events / s (1.88 G events).
- Memory: 27 MB resident (vvp 2.8 GB, CVC 0.6 GB).
- Compile, once per route: 1.7 s to generate + 62-67 s of gcc -O2.
  - Per draw today: an iverilog compile (49.6-56 s, 5.2 GB) plus a 28.6 s image load; CVC recompiles in 12.6 s.
  - Here a draw needs only `gen_sim.py delays` (1.5 s). gen.py and gsplit still run per draw, because the delay table is
    read from each draw's netlist_split.v.

## Against the bar (glsval_61's: same verdicts, per-call lines and edges on every suite kernel, both sides)
Still needed:
- RAMB18 / DSP48E1 models, memory kernels, the monitors, Dynamatic's host bench (sweep38 / judge38);
- a route where the LUT metastability path fires;
- every suite kernel on both sides at the searches' FCLK_PS values, with net-trace windows as well as bench lines;
- wiring into bench_gate.sh and the edge scripts, then vvp removed from the path (no switch).
Not shown: draw 2's full run (PASS 10/10, cycles 552) has no vvp reference; vvp's full-judge time is one run. Nothing here
bears on silicon.

## Stage 2 (2026-12-22 00:2x-00:5x UTC): RAM, memory kernels, the runt monitor
- Covered:
  - RAMB18E1 port A: the six input always blocks as threads, setup / hold windows with their VIOLATION lines, x-clock
    lines, word poisoning, and the TCLK_DO outputs; 12 timing values per RAM come from the delay table;
  - v2 vector files; +MEMDUMP (BENCHMEM / BENCHMEMSTAT lines; GATE_MEMEXP uses it);
  - the runt monitor, which suite_one.sh turns on by default (GATE_RUNTS=1). It is parsed from the generated runt_mon.v,
    its template pinned by a hash; TLMAX, which depends on the corner, is in the delay table.
- Refused, not covered: RAMB18 PORTB=1; PS_MON_GEN / PS_BUNDLE (only preload_gate, regionmon and bpcheck use them, not the
  suite draws or the edges). +MEMCHECK is ported but never exercised.
- **Not done: DSP48E1.** Its outputs use specify path delays. vvp's rule (delay.cc): each output bit picks the input that
  changed most recently and takes the smallest delay among the paths from it; earlier scheduled events are not
  cancelled; an event that fires sends the LATEST value. **Not done either: Dynamatic's host bench.**
- Checks against vvp:
  - **binary_search s1** (2 RAMB18, 7 calls over a 101-word array, the runt monitor on 424 nets, +MEMDUMP, draw:1):
    run.log byte-identical (86 lines, PASS 7/7, cycles 2574). Net trace 0-40 us identical (15917 nets, 1.75 M changes);
    the RAM is active in that window (its clock changes 539 times).
  - Negative control, RAM: TSU_ADDR 566 -> 20000 ps on one RAM (the table only, the same binary) gives FAIL 0/2 with 206
    SETUP VIOLATION lines. The whole log equals vvp's on the same edited netlist.
  - LUT metastability stress (+800 ps on the loop delay of all 1036 feedback LUTs): ~800 resolver draws and 71
    metastable resolutions. Logs identical to vvp at META_SEED 0 and 5, including 100 RUNT lines; a 223-draw trace
    window is identical. These two checks ran on edited netlists: no real route was found where LUT runts fire.
  - quadrec regression with the new code: still identical.
- Timing: binary_search's full judge takes 3.82-3.92 s against vvp's 359.7 s (**~94x**). gcc -O2 takes 62-69 s
  whatever the design; building the environment (fasm2net, gen.py, gsplit, iverilog) takes 133.6 s, of which
  iverilog is ~11 s.
- Replacement sketch, not done:
  - bench_gate.sh runs build_ps.sh up to gsplit and the monitor generators, skips iverilog, and has `gen_sim.py delays`
    write delays.bin (~1.5 s a draw);
  - a compile cache keyed by structure hash + the generator's tree id + gcc version, compiled once per route;
  - the same plusargs, run.log format and verdict code;
  - gsplit may keep a different set of cells at gate level from draw to draw: the structure hash catches it, and that
    draw compiles once more;
  - sweep38 / edge38 use the same cache plus a C port of the Dynamatic host;
  - a flow-version change (cells/gls and eventgraph are memo keys), checked glsval-style before vvp leaves, with no
    switch.
- New files: ext.py, rt_ext.c, flow/mkenv.sh (needs R= at a repo worktree).
