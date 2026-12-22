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

## Stage 3 (2026-12-22 00:5x-01:33 UTC): DSP48E1 and Dynamatic's host bench
**Code:** gen_sim.py, ext.py, rt.c, rt_ext.c, build.sh, flow/mkenv.sh updated; new bench_dyn.c and patch_dly.py.
**Kept outside the repo:** the run logs are in $SHARED/helpers/gen_stage3/logs.tgz; the big working data (/tmp/bot/speed/gen/routes/) was not kept.

**DSP48E1, combinational configurations only.**
- Covered: ZMUX 0 / 1 / 5, ACASC 0 / 1, XMUX = YMUX = 1, all else 0. These are horner's three configurations, 9 DSPs each.
- Refused at generate time: every other configuration (registered A / B / C / M / P, the pre-adder, BCASC, ZMUX 2 / 3 / 6,
  ALUMODE != 0, AGATE, CIN) and a tied-off operand pin. Checked on ZMUX=3, PREG=1 and a B pin tied to 1'b0.
- vvp's specify-path semantics, settled by experiment:
  - each output bit has its own modpath;
  - the input's wake time is recorded before the output is recomputed;
  - the order within a step comes from vvp's deferred .part functors, and the fanout follows vvp's link order. These
    orders are confirmed end to end only.
- **horner s2 x8 ship** (nextpnr 8eb763d9512916cd, from the route's own logs):
  - run.log byte-identical to vvp over 3 runs (PASS 11/11, cycles 784; +FCLK_PS=12000 +MODE=1 +NRUNS=2 +TBATCH=60000).
    It also equals the edge flow's ship_m0 log apart from the source path.
  - Net traces identical over 2.5-6.0 us (41541 nets, 175645 changes, 706 DSP output changes) and 27-32 us (65626 nets,
    659689 changes; ~15.5 k ACOUT, 36.8 k P and 37.8 k PCOUT changes across all 27 DSPs and all three configurations).
  - 439288 modpath events. A tie on the latest-waking input group (the minimum-delay branch) happened 1302 times. The
    delay-clipped-to-0 branch never ran.
- Negative control: one DSP path delay (c_000027 A->P, 1354 -> 20000 ps). vvp then fails batches 4-6, and the generator
  is byte-identical to vvp on the edited netlist. (A first try on c_000003 changed nothing: that lane is idle.)

**Dynamatic's host bench (dynsil_ps7.v + dyn38_mem.v on netlist_baked.v, no gsplit; host files pinned by sha256).**
- LUTs with OUSE=0 are modelled as their used half (1293 O6-only, 272 O5-only). A LUT is refused if its unused half
  carries META / TLOOP / FB.
- **fibcall s1** (nextpnr 6e5d224472232d5d): run.log byte-identical to the sweep references, and judge38's output
  identical:
  - 6880 ps META 0: PASS 13/13;
  - 6855 ps META 0: FAIL, right=11, call 11 HANG;
  - 6880 ps META 1: PASS.
- The whole 0-8.15 us run with every net traced is identical: 17175 nets, 2.49 M changes.
- Negative control: ICBUF k=7685 +3000 ps makes 6880 FAIL (right=7). The generator equals vvp there too.

**Regression with the final code:** binary_search s1's full judge and quadrec s4 x8's full judge are both SAME (quadrec
170 s user).

**A trap, now guarded:** a stale net_gen.c silently dropped the model (an undefined HAS_MODEL read as 0). rt.c now stops
with #error, checked on the old file.

**CPU (user):**

| route | vvp | generated | |
|---|---|---|---|
| horner ship judge | 79.6 s (28.3 s of it loading) | 0.52-0.57 s | ~150x; ~98x on simulation alone |
| fibcall s1, one period | 47.2 s (7.7 s loading) | 0.16 s | ~295x; ~247x on simulation alone |

Compile: gcc -O2 65-68 s for horner, 1.2 s for fibcall, against iverilog's ~52 s / ~10 s.

**Still missing:**
- every other route and kernel, on both sides;
- the refused DSP configurations;
- Dynamatic kernels with memories (dyn38_mem.v must be the pinned empty one);
- other dyn host versions;
- DSP start-up events and the clip-to-0 branch.

## Stage 4 (2026-12-22 01:4x-03:xx UTC, helper gen_cover): coverage census, Dynamatic memories, ICBUF event order
**Code:** ext.py (dynmem_parse), gen_sim.py, bench_dyn.c, rt.c (net_run order); new stage4/ord_toy.v, census.tsv.

**Census (census.tsv, 350 routes: 175 per side).** Our side = research/data/headline38/ours_v30.tsv's specs and
research/data/unroll8/specs/; Dynamatic's = the form-matched dyn38 front of each kernel. Taken from the cheapest
artefact: bdc/emit.py on each spec (bd_mem / bd_mem_ff / bd_mem2p counts), yosys synth_xilinx through DSP mapping
(not routed) for the DSP48E1 configurations, the dyn38 fronts' memory inventory; then the generator's acceptance
rules. Five Dynamatic routes were rebuilt and run (below); the other rows are predictions from those artefacts.

| side | OK | refused |
|---|---|---|
| ours | 139 | 28 RAMB18 PORTB=1 (bd_mem2p: the store on port B); 8 DSP48E1 BCASC=1 (gather, memsum x2) |
| Dynamatic | 88 (was 68) | 83 DSP48E1 registered (mul_4_stage: AREG/BREG/ACASCREG/BCASCREG/PREG); 4 RAMB18 PORTB with host38's WRAP38_PORTB host (dynedge38_v22pb) |

The 20 newly covered Dynamatic routes are the memory kernels without a multiply: binary_search, fill, if_loop_1,
if_loop_2 and loop_path (x2, seeds 1-4).

**Dynamatic memories.** dyn38_mem.v (memmap38.py) is accepted when its skeleton, meaning the file without its per-slice
`$sformat` + `$readmemh` / `$writememh` lines, has the pinned sha256. The table lines must sit in fill / dump in
that order, name the same slices, and each must name a distinct RAMB18E1 cell of the netlist. Anything else is
refused. bench_dyn.c's fill(j) / dump(j) $readmemh / $writememh act directly on the RAM cells' 18-bit x 1024 `mem`.
Their messages ("Not enough words", "Too many words", "Unable to open") and the `// 0x%08x` dump layout were checked
against iverilog 12 on a toy. At run time (exit 4) it refuses: tokens other than plain hex (x / z digits, `?`, which
iverilog rejects with an ERROR, `@`, `_`), tokens of more than 5 digits, and an empty or overlong +MEMDIR / +MEMOUT.
At generate time it refuses: a changed skeleton, a target that is not a RAMB18E1 of the netlist, a RAM filled
twice, and fill / dump lists that differ. All of these were checked on edited copies of fill's dyn38_mem.v.

**ICBUF event order (rt.c net_run).** iverilog merges the `@(I)` of every ICBUF on one net into a single
`.event anyedge`, and its wait list comes back reversed after each wake. So a net's ICBUF threads run in netlist
order on its 1st, 3rd, ... wake and in reverse netlist order on its 2nd, 4th, ... (stage4/ord_toy.v: six
transitions, alternating). Stage 3 always used netlist order. That is invisible to pure-function readers but not to
order-sensitive ones: two RAMB18s clocked through equal-D ICBUFs print their VIOLATION lines in this order.
GENSIM_ICFWD (compile-time) restores stage 3's order.

**Checks (Dynamatic, nextpnr 6e5d224472232d5d, build38 + gls38 seed 1, rebuilt for this):**
- **fill s1** (2 RAMB18; bit b177d711): run.log, judge38 output and every memory dump byte-identical to vvp at 9605
  m0 (PASS 5/5), 9580 m0 (PASS) and 9580 m2 (FAIL: call 1 HANG). The whole 0-5.24 us run with -faithful traces
  18117 nets and 3005608 changes, identical.
- **loop_path s1** (6 RAMB18, three 1000-word arrays; bit d8c64604): identical at 9930 m0 (PASS), 9905 m0 (FAIL,
  HANG) and 9905 m1 (PASS). The whole 0-4.24 us run traces 11076 nets and 1218785 changes, identical.
- **binary_search, if_loop_1 and if_loop_2 s1** (2 RAMB18 each; bits 2927df9d, eda142a5, 4ad1a583):
  - A generator sweep at META 0 (250 ps steps down from 14 ns, then 25 ps; ~0.1-1.4 s a run) puts the lowest PASS and
    the first FAIL at 6375 / 6350, 7000 / 6975 and 7200 / 7175 ps.
  - vvp at those six periods: the same verdicts (FAIL = call 6 HANG; right=0; right=7 of 8), and run.log, judge38
    output and every dump are byte-identical.
  - binary_search's whole FAIL run at 6350 ps traces 15432 nets and 5581620 changes, identical.
- **HEAD refuses both fill and loop_path** ("GENSIM_DYN_MEM: not the checked file").
- **Negative controls on fill** (netlist edited, vvp recompiled; generator built from the edited netlist):

  | control | vvp | parity (this) | stage 3's netlist order | always reverse |
  |---|---|---|---|---|
  | c_000009 clock ICBUF 434 -> 4434 ps | FAIL right=1 wrong_array=4, 885 VIOLATION lines | identical | identical | identical |
  | both RAM clock ICBUFs -> 4434 ps (rising edges = even wakes) | FAIL, 1388 lines | identical | 153 lines misordered | identical |
  | RAM clocks inverted (falling edges = odd wakes), with gen_prim's fix_ram_xor_defer | FAIL, 13806 lines | identical | identical | 145 lines misordered |
  | both RAM clock ICBUFs -> 4434 ps and clocks inverted | PASS | identical | identical | identical |

  Only the parity order passes all four. On the third control, without fix_ram_xor_defer, the generator still
  differs in 18 lines: a DI change and the clock edge in the same ps, which is exactly what that patch addresses.
- **Regression with the final code** (stage 1-3 vvp references): all SAME. That is fibcall s1 at 6880 m0, 6855 m0 and
  6880 m1 (run.log + judge38), binary_search s1's full judge, horner s2 x8 ship, and quadrec s4 x8's full judge
  (1.88 G events).
- **With gen_prim's patches on top** (applied after this change, no conflicts): all 16 Dynamatic comparisons above are
  identical, with neither stack refusing a run. The stacks are fix_ram_xor_defer + guard_ram_order_tie, and
  fix_vvp_functor_order + fix_collapse_default_off. Without a RAM XOR-defer fix, the inverted-clock control differs
  in 18 lines; every other comparison is identical without them. With the second stack on top, fibcall x3, binary_search
  s1's full judge and horner s2 x8 are also SAME against their stage 1-3 references (quadrec not run).

**CPU (one period):** fill: vvp 26.0 s user (45.4 s wall on a loaded node), generated 0.30 s. loop_path: 12.0 s against
0.43 s. binary_search: 68-70 s against 0.42-0.63 s.

**Still missing:**
- DSP48E1 registered configurations (Dynamatic's mul_4_stage: 83 routes) and BCASC (ours: 8);
- RAMB18 port B (ours: bd_mem2p, 28 routes; Dynamatic: the WRAP38_PORTB host, 4);
- the census rows are predictions from emit + synth, except the routes checked above;
- parity versus reverse order shown on one route and the toy only;
- META seeds beyond 0-2. Edge38's full definition (its META seeds and STA columns) was not run; only the deciding pair
  of a META-0 sweep was.
