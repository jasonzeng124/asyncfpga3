# A compiled event-driven simulator generated for our routed netlist (owner 2026-12-21 22:37 UTC: "compiling to code and running it is a very good idea, i think we should do it")

A helper of the research agent made this prototype, 2026-12-21 22:4x-00:2x UTC. The code is kept here as the record: gen_sim.py, netparse.py, rt.c,
bench.c, build.sh, cmp_trace.py, perturb.py; the runs' timing files are in timing/. Working data (b1/, b2/ binaries, d1/,
d2/ draws, ref/, nc/ negative controls) is in /tmp/bot/speed/gen/ and was not kept. Nothing in the tree was changed and
nothing is adopted: it is NOT in any flow.

## What it is
- gen_sim.py turns one baked netlist (cells/gls/gen.py's netlist_split.v) into C, compiled once per route with gcc -O2.
- Engine: a timing wheel of 2^16 slots, each with active / inactive / non-blocking-assign queues in vvp's order.
- Delays are an int32 table read at run time, keyed by a hash of the structure, so one binary serves every draw of a
  route. A table from a different structure is refused at load. By default the wire and the pin copy are two
  scheduled events, as in vvp. -collapse merges them into one event per pin: faster, but copies that land in the same
  ps can then run in another order (gen_prim bug 3, prim/REPORT.md). -faithful is accepted and is the default.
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

## Stage 5 (2026-12-22 02:xx-04:xx UTC, helper gen_s5): registered DSP48E1, RAMB18 port B
**Code:** ext.py (dsp_cells, ram_cells), gen_sim.py, rt.c, rt_ext.c (rg_*: registered DSP48E1; ramb_*: RAMB18 port B);
new stage5/ (the iverilog 12 toys behind each ordering rule, and vvpgraph.py) and prim/cases_s5.py (classes dspreg,
ramb18b, ramb18b_nc for gen_prim's primitive harness, prim/). census.tsv gains a with_gen_s5 column.

**Registered DSP48E1 (prims.v's g_reg branch).** Accepted: AREG = ACASCREG = BREG = BCASCREG = 1, CREG = MREG = 0,
A from A (ACASC 0), and (ZMUX, PREG) one of (0,0), (5,0), (1,1), (5,1). Those are all the configurations
Dynamatic's mul_4_stage produces in the census, except share_test_2's cells with BREG = 0 (still refused). Anything
else registered, and a combinational cell with CE / RST pins connected, is refused. The model is read off the vvp
code iverilog 12 compiles prims.v to (stage5/dsp_t1.v, dsp_t3.v, dsp_t4.v; vvpgraph.py lists each functor's fanout
in vvp's order):
- the clock: `always @(clk_i) clk_q <= clk_i` plus the posedge thread; an edge counts only if clk_q === 0 and
  clk_i === 1. The posedge thread does the NBAs of a1r, a2r, b1r, b2r and pr, each gated by its CE, with RST first.
- an initialiser thread sets every register to 0 at time 0.
- the datapath after the registers is stage 3's functor graph. Which functors propagate at once (BUFZ, concat,
  extend, mult, sum) and which defer one ACTIVE event (.part, AND / OR / XOR / MUXZ) is as in stage 3. The fanout
  order of each register and functor follows vvp's link order: postponed links in file order, then parse-time links
  in reverse file order.
- the output modpaths: CLK is a source, CE / RST are not. nextpnr writes no DSP arcs for registered cells, so every
  T* is prims.v's nominal 1000 ps.
- two NBAs to one register in one time step stop the run (exit 5). No run hit this.

**RAMB18 port B (prims.v's `portb` generate block, PORTB = 1: bd_mem2p's write-only port B).** It consists of:
- the @(clkb) edge block (windows, collision with port A's last access, the write);
- the @(addrb) / @(dinb) / @(web) / @(enb) hold blocks;
- port A's collision block `always @(clk)`.

clkb and enb go through `PIN ^ IS_..._INVERTED` and are evaluated one ACTIVE event late, like gen_prim's bug 1.

Two vvp behaviours of prims.v, both reproduced:
- **The port-A-side collision check is blind on even wakes.** iverilog merges the collision block's @(clk) and
  port A's @(clk) into one event whose wait list reverses on each wake (stage 4's ICBUF rule):
  - on the 1st, 3rd, ... wake the collision block runs first;
  - on the 2nd, 4th, ... port A's block runs first and has already set ckp, so the check (ckp == 0) cannot fire.

  A clock that starts x -> 0 makes every rising edge an even wake. In vvp such a design never reports a port A
  access after a port B write. stage5/ramb_order.v reports it on an odd wake; stage5/ramb_order0.v is silent on an
  even one.
- **viol's 4-character class name truncates "ADDRB" to "DDRB"** (stage5/ramb_ddrb.v). The generator prints the same.

**Port B is opt-in: GENSIM_PORTB=1.** Without it, ext.py refuses a PORTB = 1 cell as before. The model has been
compared with vvp on the primitive harness and on one routed design (our fill x2 s1, below), not yet on a second.

**Checks against vvp (Dynamatic; build38 + gls38 seed 1, rebuilt for this, nextpnr 6e5d224472232d5d, toolchain.sh
ok, ANNOTATE_DONE with no SDF warning).** "Identical" means run.log, judge38 output and every memory dump are
byte-identical. Periods come from a generator sweep (25 ps steps) at the lowest PASS and the first FAIL; the
expected values are judge38's, from the kernels' C.

| route | registered DSPs | sdf md5 | identical at |
|---|---|---|---|
| dot2 s1 (bit 49d51c03) | 3, (0,0) (5,0) (1,1) | 443c3c395c5a | 12000 m0 PASS; 6475 m0 PASS; 6450 m0 FAIL right=7; 6475 m2 FAIL; 6450 m1 FAIL right=6 |
| memsum s1 (bit 801831ae) | 2, (0,0) (5,1) | a634c7dab2fb | 6825 m0 PASS; 6825 m2 PASS; 6800 m0 FAIL right=1; 6825 m3 FAIL right=1 |
| digitsum s1 (bit 6ea06ce3) | 3, (0,0) (5,0) (1,1) | 1a70b898f646 | 5375 m0 PASS 18/18; 5350 m0 FAIL right=17 (no memory to dump) |

- **Whole-run net trace (cmp_trace.py), dot2 at 6450 m0 (FAIL), 0-10.28 us:** 11072 nets and 2670690 changes,
  identical. Per cell, the DSP outputs change 1288-1710 times (P / PCOUT) and 570-706 times (ACOUT).
- **Negative control, netlist edit:** dot2 with c_000005's TCLK_P 1000 -> 20000 and vvp recompiled. vvp FAILs
  right=2 at 6475 m0 and 12000 m0, where the unedited route PASSes 8/8. The generator built from the edited netlist
  is identical to vvp at both periods.
- **Port B on a route: our fill x2 s1** (2 RAMB18 with PORTB = 1, bd_mem2p).
  - Build: rebuilt for this with board_rebuild, nextpnr 8eb763d9512916cd, toolchain.sh ok; route SDF 0caa7db2, bit
    0f66005d.
  - GLS env: flow/mkenv.sh at draw:1 (bench_gate's build half; xray.sdf md5 b88ef61e0755).
  - Run: bench_gate's vvp command (+FCLK_PS=12000 +MODE=1 +NRUNS=2 +MEMDUMP=1). vvp's run.log (5 batches with their
    memory dumps, BENCHSUMMARY hang=0) is byte-identical to the generator's built with GENSIM_PORTB=1. vvp takes
    116 s user, the generator 1.1 s.
  - Netlist-edit control: both cells' TSU_DIB -> 20000 ps, run_nc.vvp compiled as build_ps.sh compiles. vvp prints
    156 `RAMB18 SETUP VIOLATION ... DIB` lines, a bench_gate FAIL, which differs from the unedited run. The generator
    built from the edited netlist is identical to vvp.
  - The parity-reversed defect is not caught on this route: the unedited run is identical with it.
- **CPU per period:** vvp 13-40 s user against ~0.2 s for the generator on dot2 and memsum; on digitsum (53563 nets)
  vvp takes 1000-1041 s user against 5.7 s.

**Primitive harness (gen_prim's prim/, vvp against the generator, every net at the end of every time step plus the
printed lines):**
- dspreg: 8/8 SAME. Two netlists cover the four configurations between them, cascaded: (0,0) (5,0) (1,1) with 440
  nets, and (0,0) (5,1) with 314 nets. Each runs 4 random stimuli driving CLK, CE and RST; 23-37 k changes.
- ramb18b: 10/10 SAME (GENSIM_PORTB=1). Two netlists (plain, and clkb / enb inverted) x walks and random stimuli.
  These exercise 6-12 collisions from each side, 38 port B window violations, and clock lines.
- Negative control, netlist edit (ramb18b_nc: THD_WEB 2000, TSU_ADDRB 1600): the generator equals vvp 5/5, and the
  walks' changes differ from the unedited run (1921 -> 1689, 2224 -> 1684).
- Negative controls, model defects (generator copies):

  | defect | caught by the harness | caught by the routes |
  |---|---|---|
  | port B wake parity reversed | both walks (19 nets differ); not the random stimuli | no: fill x2 s1 identical |
  | CEA2 ignored | dspreg 8/8 DIFF | no: dot2 identical at 6475 and 12000 |
  | one functor's fanout order swapped (mult) | no: 8/8 SAME | no: dot2 identical |

  DSP functor order within one time step is not observable at the end-of-step granularity of either check.

**Regression with the final code** (against the stage 1-4 vvp references): all SAME. That is fibcall s1 at 6880 m0,
6855 m0 and 6880 m1 (run.log + judge38); fill s1 at 9605 m0, 9580 m0 and 9580 m2, and loop_path s1 at 9930 m0, 9905 m0
and 9905 m1 (run.log, judge38, dumps); binary_search s1's full judge; horner s2 x8 ship; quadrec s4 x8's full judge.

**With gen_prim's patches on top:** HEAD + this + fix_vvp_functor_order + fix_collapse_default_off. Two hunks of
fix_vvp_functor_order conflict textually; resolved by hand:
- port B's clock wake goes in ram_in_now, so it follows port A's deferred clk XOR (both blocks wait on the post-XOR clk);
- the K_RAMX / K_MUXF / K_C4N dispatch lines sit after K_RAMB.

fix_icbuf_wake_order is not needed: stage 4's net_run parity is the same rule. On the combined code:
- dot2 (5 periods) and memsum (4) are identical to vvp;
- the harness classes dspreg, ramb18b, ramb18 and dsp48e1 are all SAME; the 2 dsp48e1 cases that are refused by
  design (ZMUX 3; PREG alone) are still refused.

**Census (census.tsv with_gen_s5; predictions from the stage 4 artefacts, except the routes above):**
| side | OK | refused |
|---|---|---|
| ours | 139 (unchanged) | 28 RAMB18 PORTB=1 (modelled, opt-in: GENSIM_PORTB=1 accepts them; fill s1 checked); 8 DSP48E1 BCASC=1 |
| Dynamatic | 167 (was 88) | 4 share_test_2 (registered cells with AREG/ACASCREG only, BREG = 0, at ZMUX 0 and 5 + PREG); 4 image_resize (the WRAP38_PORTB host) |

The 79 newly accepted Dynamatic routes are the mul_4_stage kernels (83 refused before, minus share_test_2's 4).

**Still missing / not shown:**
- **Port B on a second route.** Only fill x2 s1 was checked: one route, one draw, a PASS run plus the TSU_DIB
  control. No META > 0 and no collisions on a route. Port B stays opt-in until a second route agrees.
- **BCASC** (ours: gather, memsum x2; 8 routes): not started.
- **Dynamatic's WRAP38_PORTB host** (4 routes) and **share_test_2's BREG = 0 cells** (4 routes): still refused.
- **CE and RST:** on the routes, RST is tied to ground. CE is a LUT output, but on dot2 at 6450 c_000003's CE
  drops only 6 times in the whole run, and the CEA2-ignored defect changes no result there. Only the harness drives
  both hard.
- **Functor order inside a time step:** invisible to every check here (the order-swap control is not caught).
- **Census rows:** predictions, except dot2, memsum and digitsum s1. The Dynamatic evidence strings do not record
  BCASC. share_test_2's routed netlist has a BCASC = 1 cell that the census does not show, and this stage refuses
  it at generate time, loudly. Other rows predicted OK may hide the same.
- **META seeds:** 0-3 only. On digitsum only META 0 went to vvp: the generator's META scan at 5375 (m3 FAIL, m2 and
  m4 PASS) has no vvp reference.

## Stage 5b (2026-12-22 04:0x-04:xx UTC, helper gen_s5): registered DSP48E1 with B unregistered or cascaded
**Code (on top of Stage 5):** ext.py, gen_sim.py, rt_ext.c; prim/cases_s5.py adds classes dspreg_b0 and dspreg_bcasc.

**Configurations.** share_test_2's Dynamatic route does not have the cells the census predicted from yosys synth. Its
routed netlist has 9 registered DSP48E1s:
- 7 of stage 5's configurations;
- c_000003: AREG = ACASCREG = 1, BREG = BCASCREG = 0, (ZMUX, PREG) = (0, 0);
- c_000004: the same with (5, 1), BCASC = 1 (B_INPUT = CASCADE). Its BCIN is c_000003's BCOUT through an ICBUF (D = 2).

Now accepted in registered cells, with the same A / P configurations as stage 5:
- **BREG = BCASCREG = 0:** b2 = b_used directly. A B (or BCIN) pin change propagates at once through the concat to
  rmb / mult / BCOUT, exactly as a stage 5 b2r change does. The posedge thread's `if (BREG != 0)` skips the B
  registers, and the time-0 initialiser's b2r = 0 is not read.
- **BCASC = 1:** b_used = BCIN; B stays a specify source only.

BCASC in combinational cells (our side: gather, memsum) is still refused. Combinational and BREG = BCASCREG = 1 cells
generate the same hash as before (dsp_cfg widens to uint16_t; the hash term is unchanged).

**Checks against vvp:**
- **Harness:** dspreg_b0 8/8 and dspreg_bcasc 4/4 SAME. The first is two netlists with BREG = 0 cells. The second is a
  BREG = 0 cell whose BCOUT feeds a BCASC = 1, BREG = 0 cell, whose BCOUT feeds a BCASC = 1, BREG = 1 cell (476 nets,
  ~46 k changes, CE / RST driven). Stage 5's dspreg is still 8/8 SAME with this code.
- **share_test_2 s1** (nextpnr 6e5d224472232d5d, toolchain.sh ok, ANNOTATE_DONE with no SDF warning; bit 7422d6d5):
  identical (run.log, judge38, 6 dumps) at 8050 m0 PASS, 8025 m0 FAIL (right=2,
  wrong_array) and 8050 m1 PASS. vvp takes 88-93 s user against ~1 s for the generator.
- **share_test_2 s2** (bit 11015e66): the same configurations; identical at 7675 m0 PASS and 7650 m0 FAIL (right=2).
- **The stage 5 references with this code:** identical, with the same hashes. That is dot2 (5 periods), memsum (4)
  and digitsum (2).
- **Stage 1-4 regression:** all SAME: fibcall x3, fill x3, loop_path x3, binary_search s1 full judge, horner s2 x8,
  quadrec s4 x8 full judge.

**Census:** census_s5.py ... 0 1 accepts share_test_2: Dynamatic OK 167 -> 171. The only Dynamatic refusals left are
image_resize x4 (the WRAP38_PORTB host).

**Not shown:**
- BCASC in combinational cells;
- a vvp-graph derivation for BREG = 0 / BCASC (the model is stage 5's b2r path fed from b_used, and only the checks
  above support it);
- share_test_2 s3 and s4 (predicted).

## Stage 6 (2026-12-22 04:5x-06:5x UTC, helper gen_s6): the x DONE / HANG merge, port B by default, combinational BCASC, z sources
**Code (on top of 9ec2733f40):** bench.c, ext.py, gen_sim.py, rt.c, rt_ext.c; prim/cases_s6.py (classes dspcomb_bcasc,
zpins_ok), prim/runall.py; stage6/ (iverilog 12 toys, fmt_cmp.py, checks/, scripts/census_s6.py, scripts/undriven.py).
Routes were run with suite/gs_task_keep.sh: gs_task.sh with its deletions skipped (GS_KEEP=1), so the whole-run vvp
compares below could reuse each rung's env.

**1. bs[1] x at the end of a run (the refusal "x in the DONE/HANG merge", lfsrfind s1 d4_m0).** ps7_bench.v prints
`bs[1] ? "DONE" : "HANG"` with %s. With bs[1] x or z, Verilog merges the two 32-bit operands bit by bit (equal bits
kept, the others x), and vvp's %s prints an x or z bit as 0, so each character is the AND of the two: "@ANE"
(stage6/x_merge.v). The `if (bs[1])` (memory dump) and `if (!bs[1])` (hang count, reset sequence) that follow are
both false on x. bench.c now does exactly that; the exit(4) refusal is gone. fmt_cmp.py: bench.c's %d / %h formatters
equal vvp's on 400 random 4-state words (289 with x / z).
- **lfsrfind s1 x2** (rebuilt, sdf md5 = spec, nextpnr 8eb763d9512916cd): gs_task SAME, 9/9 runs against the farm's
  vvp benchres md5, edge same, traces 2/2 IDENTICAL (d4: 104981 changes). d4_m0 has 10 "@ANE" lines. Whole-run vvp
  (tb_ps.v + netlist_split.v + prims.v + ps7_bench.v, the gs_task plusargs) against the generator's run.log:
  IDENTICAL (13 lines, md5 ef6813b774f2; vvp 32.9 s user).
- **digitsum s3 x2:** gs_task SAME 9/9, edge same (d2, first fail d3), traces 2/2 IDENTICAL. d4_m0 has 18 "@ANE"
  lines. Whole-run vvp IDENTICAL (21 lines, md5 7c030e6ec96a; vvp 61.6 s user).
- **digitdiv s3 x2:** gs_task SAME 9/9, edge same, traces 2/2 IDENTICAL. d4_m0 has 18 "@ANE" lines. Whole-run vvp
  IDENTICAL (21 lines, md5 fcf0f68dc2b9; vvp 70.8 s user).
- **Negative controls** (vvpfull's plusargs, the route's generated code rebuilt with one defect, ncrun.sh): x read as
  HANG (hang count + reset sequence + "HANG") and x printed "XXXX" (control flow kept): both DIFFERENT from vvp on
  lfsrfind, digitsum and digitdiv d4_m0, where the clean build is IDENTICAL.
- suite/routes_x.tsv lists 43 routes whose reference has a run with an x output, but in the farm's benchres only
  ~19 of them print "@ANE" (bs[1] x). The other x outputs are in sig / odata / cycles, which 9ec2733f40 already
  printed exactly (memsum s4 and gather s4 below have such a run, ke1_m0, IDENTICAL whole-run).

**2. RAMB18 port B by default.** GENSIM_PORTB is gone; port B (stage 5's model) is generated whenever a RAMB18 has it.
- **mul_example s1 x2** (4 RAMB18 with ENBWREN connected), with stage 5's switch set: gs_task SAME 5/5 runs including
  ke_m1 and ke_m2 (META 1, 2), edge same, traces 2/2 IDENTICAL. Whole-run vvp of ke_m1 IDENTICAL (12 lines, with the memory dump; vvp 105 s user).
- **iir s1 x2** (2 RAMB18 with port B), with the switch: gs_task SAME 5/5 including ke_m1 and ke_m2, edge same,
  traces 2/2 IDENTICAL. Whole-run vvp of ke_m1 IDENTICAL (7 lines; vvp 1156 s user).
- **Control** (the port B write dropped, ncrun.sh pb_nowrite): DIFFERENT on mul_example ke_m1 and iir ke_m1.
- The final generator (no switch) writes byte-identical net_gen.c and delays.bin on all 33 rung netlists of stage 6's
  7 routes (checks/regen.txt), so every run above stands for it.

**3. Combinational DSP48E1 with BCASC = 1 (our gather / memsum).** In vvp's graph (stage6/checks/bc_t1_graph.txt,
iverilog 12 on stage6/bc_t1.v) BCASC = 1 differs from BCASC = 0 only in the concat that feeds the BUFZ b_used: the bcin
concat instead of b_in. b_used feeds mb / the multiplier, its net and the BCOUT BUFZ; the B concat then feeds only its
own net and stays a specify path source. ext.py passes BCASC; rt_ext.c writes d->b from BCIN instead of B when it is set
(dsp_cfg bit 8 in a combinational cell; the hash gains a 'bcasc' term only for such cells, so BCASC = 0 hashes are
unchanged: d1 752c9dfbcdc779ca). gen_sim.py now refuses an open pin in a used operand group (z through a_used / b_used
in vvp).
- **Harness:** dspcomb_bcasc 4/4 SAME (ZMUX0 cell -> ZMUX5 BCASC cell, B pins driven -> ZMUX1 ACASC + BCASC cell; 504
  nets, 35-36 k changes). Controls: BCASC ignored 4/4 DIFF (230 nets); BCIN not waking the cell 4/4 DIFF.
- **memsum s4 x2, gather s4 x2** (each with a combinational BCASC = 1 cell, ZMUX0 -> ZMUX5): gs_task SAME 5/5, edge
  same, traces 2/2 IDENTICAL. Whole-run vvp IDENTICAL on memsum ke1_m0 (102 lines, an x run) and ke_m2; gather ke1_m0
  (231 lines, an x run, vvp 304 s user) and ke_m1. Control (BCASC ignored, ncrun.sh bc_ign): DIFFERENT on all four.

**4. Bug 4: z through a mux with an x select.** vvp's MUXZ functor (FID_MUX2's f, CARRY4's nodes) and its procedural
?: (prims.v's nsf) both pass a value the two inputs share when the select is x or z, z included (z / z -> z);
k_tern gave x there (stage6/muxz_cont.v, muxz_proc.v: every 4-state pair). k_tern is fixed. z itself only comes from
a 1'bz, an open input pin (z in vvp from time 0, x here) or an undriven net. Where z is a select or an OR / XOR operand (LUT
pins, SELMUX2_1 S0, CARRY4 CIN / CYINIT / S) it acts as x, and the RAMB18 reads open pins as z already; where it flows
on as a value it does not. gen_sim.py therefore refuses, at generate time: 1'bz on any pin; an open ICBUF I, SELMUX2_1
D0 / D1, CARRY4 DI, flip-flop / latch CK D CE SR, BUFGCTRL I0, OBUF IN; an open pin in a used DSP operand group; and a
net some pin reads that nothing drives (output pins per prims.v / PS_OUT, the model's assigns).
- **Harness:** mux 12/12 SAME (xsel was DIFF); zpins (cases.py: open D1 / DI) 2/2 REFUSED; zpins_ok 5/5 SAME (open S0,
  CIN / CYINIT, S1 / S3, with 2 random stimuli each); 7 minimal netlists including mux_zz_xsel SAME.
- **Controls:** the old k_tern: 3 DIFF (selmux xsel, zpins_ok mux_s0_open, c4_s1_s3_open); without the refusal: zpins
  2/2 DIFF; a route netlist with one LUT output disconnected: refused ("read a net nothing drives").
- **Routes:** no refusal on any of stage 6's 33 rung netlists nor on d1, bs1, hor2s and fibcall s1 (scripts/undriven.py
  finds 0 undriven nets on all 37; with the assigns not counted as drivers it finds 179 on lfsrfind, so it can fail).

**Regression** (stage6/scripts/reg_s6.sh with the final generator, no GENSIM_PORTB; checks/regression.txt): every stored
vvp reference of stages 1-5 identical: fibcall s1 x3, fill s1 x3, loop_path s1 x3 (log + judge + dumps), dot2 x5,
memsum x4, digitsum x2, share_test_2 s1 x3 and s2 x2, binary_search s1 full judge, horner s2 x8, quadrec s4 x8 full
judge, and stage 5's port B route (our fill x2 s1) now without the switch. The full harness (checks/harness/
full_final.txt): 233 SAME, 4 REFUSED (dsp_zmux3 / dsp_preg by design, zpins x2 by the z-source refusal), no DIFF.

**Census:** stage6/scripts/census_s6.py adds a with_gen_s6 column to census.tsv (and the 7 routes above to
checked_against_vvp): ours OK 139 -> 175 (the 28 port B and 8 BCASC refusals gone, none left); Dynamatic unchanged,
OK 171, REFUSED 4 (image_resize x4, the WRAP38_PORTB host). The z-source refusals are netlist properties the census
artefacts do not show; none fired on stage 6's 37 netlists.

**Not shown:**
- The annotation gate (tb_gate.v's ANNOTATE_DONE) was not run: gs_task.sh's flow bakes the routed delays into
  netlist_split.v (gen.py), and its checks are sdf md5 = spec and fasm md5 = the reference's. The whole-run compiles
  printed no iverilog warning; vvp's one WARNING ($readmemh, short vector file) is in both logs.
- Dynamatic's WRAP38_PORTB host (image_resize x4) is still refused; port B was checked on our side only.
- The x merge on the routes of routes_x.tsv other than the ones above.
- An undriven net whose z never reaches a value pin would be harmless, but is refused.

## Stage 7 (2026-12-22/23, helper gendport): DSP48E1 DPORT = 1 and MREG = 1; the census fixed
Details and evidence: stage7_dport/README.md.
- **DPORT = 1** (prims.v g_dport: AD = D + A, 25 bits, into the multiply) is accepted on combinational cells:
  share_test_2 x2 s1-s4, which gensuite_x2r refused. MREG = 1 (prims.v g_reg's M register) is accepted in edn_fir's
  configuration only (A / B registered, ZMUX 0, PREG 1): Dynamatic's 8 edn_fir validation routes, which gendyn_v
  refused.
- **Harness:** 253 SAME + 7 REFUSED (by design), 0 DIFF. The negative controls are DIFF: a wrong pre-adder sign, D
  ignored, D one event late, MREG ignored, CEM ignored.
- **Routes against a fresh vvp:** share_test_2 s2 x2 is SAME (5/5 whole-run logs byte-identical). share_test_2 s3 x2
  is gs_task SAME (runs, edge, traces). edn_fir s4 x2 is SAME (logs, memory dumps and the trace window). s1 and s4
  were not run.
- **Census:** stage 6's census had judged a kernel the flow does not build (no BDC_AUTO=1) and never looked at the
  validation routes. Its fix (stage7_dport/scripts) is flow-exact on every route. It finds no other unmodelled
  configuration.

## gensuite_c task 13 (fold64 s1 x4) DIFFERS at d6_m0: a cut-short reference row, not the generator (helper gen_x7, 2026-12-22)

The farm (results/gensuite_c/13, generator 116c4da501, gen_md5 184db0e5) said d6_m0 "FAIL 8/10 cycles 11171"
against the reference's "FAIL 4/10 cycles 5713" (research/data/tripfuse/local_comp2_t1, a local edge with rows only).
That row is not a verdict: the research agent killed that vvp by PID after 1 h 50 (JOURNAL 2026-12-14 13:45, commit
e208958155: "Their rows read FAIL 4 / 10 and 4 / 18 (cut-short runs)"), and bench_gate.sh's verdict code then read the
batches printed so far. Measured (nextpnr 8eb763d9512916cd, npnr_a18, toolchain.sh passed; route rebuilt by
board_rebuild.sh: sdf 5c7e9768 = the spec's, trimmed fasm 22c0d0ee; the rungs by mkrung.sh from trims rebuilt out of the
source's ladder.txt, every rung's fasm md5 = rows.tsv's: d6 1ad19ae1, d5 4e973b3a; exp.txt = the farm task's):
- bench_gate.sh's verdict code on the generator's own d6_m0 run.log with batches 5-9 removed prints the reference row
  byte for byte (22+5224+413+22+32 = 5713 cycles; batches 0, 2, 3, 4 pass). Batch 5 is a HANG whose kernel starts an
  event storm at ~81.58 us (the generator's trace: 3.5 M net changes in the first 20 ns, ~80 M per us after): the
  generator needs ~1100 s for the run, vvp ~44 x that (its ratio on d5).
- A fresh vvp judge of d6 META 0, exactly as edge_task.sh's judge() runs it (margin_gate.sh meas, GATE_TBATCH 62784,
  stdout line-buffered with libstdbuf so its lines can be read before $finish; bytes unchanged): its batches 0-4 are
  byte-identical to the generator's (batch 1 included: fsm=000000X3, HANG); its batch 5 was still running at the
  time of writing (helper REPORT.md has the late result).
- Net traces, fresh vvp (zz_dump2.v, depth-1 nets of tb_ps.dut) vs the generator's -trace on every scalar net, inside
  batch 5: the storm's onset [81.54, 81.60] us: 71 162 nets, 2 756 019 changes on each side, IDENTICAL; 1.4 us into
  it, [83.00, 83.02] us: 1 332 734 changes on each side, IDENTICAL; in both, the vvp's 5 bench lines = the generator's
  first 5. (The second window's vvp took 1291 s against the first's 649 s: ~7.5 min of vvp per us of storm, so the
  full vvp of d6, whose batch 5 storms until ~145 us, needs ~8 h.)
- The generator at HEAD and at HEAD + the held patches (gen_s6, gen_dyn x3; gen_md5 195dfdd5): d6_m0 FAIL 8/10 cycles
  11171, benchres md5 9250dd8d, identical to each other and to the farm's.
- d5 (the first failing rung, batch 1 also fsm=000000X3 HANG): a fresh full vvp judge prints the reference row (FAIL
  6/10 cycles 5986 | MISMATCH in batch(es) 5,7,8) and a benchres byte-identical (md5 2ccde4e2) to the generator's at
  HEAD (farm and local) and HEAD + held.
- gs_task.sh from a HEAD + held tree on this rebuild (GS_BQ, the rungs' trims in the reference, no GS_LADDER): every
  run SAME but d6_m0 (the cut-short row), edge d4 / d5 the same, traces ship and d5 IDENTICAL on every net.
- Negative controls: (1) bench.c printing a partial-x nibble as 'x' (vvp prints 'X'): d5's verdict line is unchanged
  and its benchres DIFFERS (fsm=000000x3): a benchres compare catches such a defect, a verdict-line compare cannot;
  (2) gs_task.sh GS_NEG=1 (+1 ps on ICBUF #2615 -> w9836 of ship, 441 -> 442 ps) on the reference with d6_m0
  STOPPED (suite/gen_x7/ref_stop.ref): DIFFERS, by the ship trace alone (2 nets differ, first w9836 at 861 vs 862 ps);
  its 10 runs stay SAME: a +1 ps defect is below what the verdicts can see, the trace sees it.

Correction (this commit): suite/cut_short.tsv lists the four reference runs known to be vvp runs stopped by hand,
with the evidence; mkref.py writes such a run as `verdict R STOPPED (...)`, which gs_task.sh does not compare (or, when
the table's `fresh` column names a repo dir with a fresh full vvp judge, that judge's verdict and benchres md5). The
four refs are regenerated accordingly (only those lines change; sqrtsub s1 p8, a control, comes out byte-identical):
- fold64_s1_x4 d6_m0 (c/13; below the first failure: the edge does not need it). gs_task.sh (HEAD + held tree, this
  rebuild, the patched ref + the rungs' trims: suite/gen_x7/ref_patched.ref): SAME, 10/10 runs, d6_m0 not compared,
  edge d4 / d5 the same, traces ship and d5 IDENTICAL (suite/gen_x7/gs_patched/); the same reference under GS_NEG=1
  is DIFFERS (control (2) above);
- digitdiv_s1_x2 d6_m0 (c/14; killed the same minute; below the first failure);
- quadrec_s1_u8 d5_m0 (c/6; killed after 6 h 53; it is that edge's FIRST_FAIL, so edge_from.py says INCOMPLETE and
  the task NO-CHECK until a full vvp of d5 exists -- and the headline's quadrec s1 x8 edge itself rests on a run
  counted as FAIL without a verdict);
- horner_s2_u8 d8_m0 (c/5; stopped after 7.4 h, FIRST_FAIL; a HANG in batches 1-2, so it fails whatever follows, but
  its verdict line cannot be compared: INCOMPLETE -> NO-CHECK).
The farm has since returned c/5 and c/6 (claude/cluster e9b4f7f399): both DIFFER on exactly these rows (horner d8_m0:
generator FAIL 8/11 cycles 12128 vs the stopped row FAIL 1/11 cycles 7861; quadrec d5_m0: FAIL 8/10 cycles 3360 |
MISMATCH 8 vs FAIL 3/10 cycles 86), edge the same in both. horner's stopped run left run_replica.log (the same image,
line-buffered): its 3 BENCHRES lines, two of them with an x in fsm (000000X3, 000005X4), are byte-identical to the
farm generator's first 3. c/6 also reports its d5 trace DIFFERENT, but that is a tool failure, not a difference:
cmp_trace.py was OOM-killed in the 32G job (gs.log: "Killed ... cmp_trace.py"; log.txt: 1 oom_kill event; cmp.txt has
no "nets compared" line); the window is inside a storm (its vvp side took 2476 s for 3 us). gs_task.sh counts an empty
cmp as DIFFERENT; it should be NO-CHECK (not changed here: gs_task.sh is the filed body). c/14 (digitdiv s1) is
still running and will DIFFER on d6_m0 for the same reason if its generator run ends.

Runs with an x in a BENCHRES field (farm results on claude/cluster at e9b4f7f399; suite/gen_x7/xscan.py, xscan2.py):
66 runs in 50 tasks print an x / X / z in a BENCHRES value (fsm, odata, sig, mism_st). 48 of them (parts b, v; 34
tasks) had their benchres md5-compared with vvp's, all SAME: the x printing and the bench after an x are byte-checked
there. 18 are part-c runs compared on the verdict line only, so their x lines were never compared with vvp: c/1 d6,
c/4 d6 (countloop u8), c/5 d8 (horner u8, DIFFERS: cut-short row), c/6 d6 (quadrec u8), c/9 d2, c/10 d4, c/11 d2, c/12
d2 (xorshift u8), c/13 d5 and d6 (fold64 x4), c/15 d4, c/16 d4, c/17 d3 (branchloop p8), c/26 d3 (ipow p8), c/31 d5,
c/32 d4 and d5, c/33 d7 (sqrtsub p8). Of these, c/13 d5 is now byte-checked in full (above), and the first lines of
c/13 d6 (batches 0-4) and c/5 d8 (batches 0-2, from run_replica.log). Part a had no result yet. List with the x
values: suite/gen_x7/xruns.tsv (xlines.tsv: one line per BENCHRES line).

Not shown: the full fresh vvp verdict of d6 (running at the time of writing, ~8 h); the other three cut-short runs
under a fresh vvp; the other verdict-line-only x runs under vvp; the annotation gate (ANNOTATE_DONE) for these
rungs; any generator change (none was needed: the generator's sources are untouched by this commit).

## gs_task.sh v2 and gensuite_x2 (helper gsx, 2026-12-22; audit T268 Q4 4a-4e, gen_x7's two cases)

**What v2 changes** (research/data/speed/gen/suite/gs_task.sh; its header lists every status). v1 called a run SAME
on equal verdict / benchres files whatever the generator's exit code, called every rc-4 run NO-CHECK without reading
its lines, accepted a reference row a killed vvp left, compared part c on the 160-character verdict line only, and
counted a trace comparator that died (gensuite_c/6: cmp_trace.py OOM-killed in a 32G job) as DIFFERENT. v2:
- (i) every generator run keeps its rc (rc.txt) and a class (class.txt): `ran` needs rc 0 AND a complete log (a
  "$finish called" line, and as many BENCHRES lines as its BENCHSUMMARY says); `refused` needs rc 4 or 5 AND the
  generator's named refusal as its last stderr line ("... not covered" / "... overflows"); anything else is FAILED
  (route status FAILED, never SAME). A rung: GENSIM-REFUSED generate without a python traceback = NO-CHECK; a
  traceback, gcc failing, mkrung / env failures = FAILED.
- (ii) a refused run's lines are compared with the reference's first lines: the fresh vvp's whole log (part c), or
  the md5 of each reference BENCHRES / MEMPORT / RUNT line (mkref.py v2 writes `blines R n md5...`, and `ramb18 N` on
  each run line: the generator may not print more RAMB18 lines than the reference's whole run). A difference before
  the refusal is DIFFERS; equal lines leave the run REFUSED, the route NO-CHECK.
- (iii) part c at FULL level (GS_LADDER=1): the rungs remade (ke_iter.sh, ladder.py, every fasm md5 = rows.tsv's) and
  EVERY judged (rung, META) run also run by a fresh vvp exactly as edge_task.sh's judge() runs it (margin_gate.sh
  meas, TBATCH taken from that vvp's own ship run, META_SEED): the generator's run.log must equal it byte for byte,
  and its verdict and benchres too; the edge is replayed on both (edge_from.py) and must agree. The stored rows are
  compared with the fresh vvp's only as a record (stored=same:N/differs:M[...], stored_edge=).
- (iv) a cut-short reference is never compared: REF-CUT-SHORT by name. File references: mkref.py v2's `complete R
  yes|no:<why>` (empty verdict, BENCHRES lines fewer than the calls of exp.txt, no benchres) and gen_x7's
  suite/cut_short.tsv (mkref.py writes those rows `STOPPED (cut-short ...)`; with a file reference that is
  REF-CUT-SHORT, not skipped; with GS_LADDER=1 the run is done against a fresh vvp like any other). Fresh vvp: a log
  without "$finish called", fewer BENCHRES lines than its BENCHSUMMARY, or a vvp stopped by GS_DEADLINE. GS_NOREF names
  runs whose vvp cannot fit a farm task (no vvp started: REF-CUT-SHORT). A batch-stop STOPPED (never judged by the
  search) stays skipped=.
- TOOL-FAILED (gen_x7's case a): a fresh vvp reference that fails without being cut, a trace whose vvp side or
  comparator gives no IDENTICAL / DIFFERENT line, edge_from.py failing. Never SAME, never DIFFERS.
- cmp_trace.py's memory: it holds every change of both sides, measured 0.23 kB per change per side (915 MB peak for
  4 M changes a side, /tmp/bot/tmp/gsx/memt); the c/6 d5 window in an event storm (~46-80 M changes per us, gen_x7)
  needs ~32 GB for 3 us. v2 ends each compared window at the last whole time step before GS_TRACE_MAXCH vvp-side
  changes (default 40 M, ~9 GB), noted when it cuts, and makes the generator's trace to the same end.
- Status, first match: DIFFERS > FAILED > TOOL-FAILED > REF-CUT-SHORT > NO-CHECK > SAME. result.txt says gs_task=v2,
  level=full, ref=file|fresh-vvp and every count (runs= differ= refused= failed= toolfail= refcut= skipped=).
- Farm settings: GS_DEADLINE (no vvp past it; no trace window starts 20 min after it), GS_RUNSEL + GS_TB (one route
  over several tasks; x2/gs_merge.py merges them with the same precedence and checks one TBATCH), GS_NOREF.

**Negative controls** (keep: helpers/gsx/keep/negctl_v2b/summary.tsv; tools/cmpstep_v2.sh runs v2's OWN compare code,
cut from gs_task.sh by its comment markers, on copies of landed farm tasks; only the two simulators are stubbed):
38 controls, all as expected (18 on gensuite_b/1 quadrec s2 u8, file reference; 4 on gensuite_v/1 ns_search s4 x2,
an X run; 16 on gensuite_c/15 branchloop s1 p8 at full level, GS_LADDER=1): one-line perturbations of a BENCHRES field,
the RAMB18 count, a verdict, the edge (two ways), the reference's result line or its source, an X digit's case, a
DONE / HANG / @ANE status, a "$finish" line, a line of the fresh vvp's log, every odata below ship (v1: SAME in part c)
-> DIFFERS; rc 139, rc 4 without the named line, rc 0 without "$finish" or with a BENCHRES line missing -> FAILED;
a reference run cut short (9 BENCHRES lines for 10 calls, an empty verdict, a cut_short.tsv entry, a fresh vvp
without "$finish" or a BENCHRES line short) -> REF-CUT-SHORT; a fresh vvp that fails -> TOOL-FAILED (DIFFERS when a
line also differs); a named refusal with equal earlier lines -> NO-CHECK, with a different earlier line -> DIFFERS;
clean copies -> SAME (also a cut-short STORED row under a fresh vvp: SAME, recorded as known-cut-short).
Audit's two equal-prefix refusal controls (b1_refused_pass, b1_refused_unneeded) give NO-CHECK, not the DIFFERS audit
listed: a named refusal is its own status (the brief's (i)); they can no longer be SAME, and a line that differs
before the refusal is DIFFERS (b1_refused_lines, c15_refused_lines). In part c the fresh-vvp stub prints the farm
generator's own lines, so c15 shows that v2 compares every line, not that the generator equals vvp.

**Local checks, farm-like** (clones at b685d00778 + the v2 files, build/frontend from cloud/fixtures as the farm fills
it, TASK / JOBS / OUT / RUNS set, the request body as drafted; nextpnr 8eb763d9512916cd, npnr_a18, toolchain.sh passed;
gen_md5 195dfdd5 = HEAD's generator; gen_x7 changed no generator file):
- mul_example s1 x2 (part R: 4 RAMB18 with port B, refused at 9ec2733f40), file reference ref2/, JOBS=1: SAME, 5/5
  runs by verdict and benchres md5 (ke1_m0 FAIL 0/3 with "RAMB18 timing events 1444" on both sides), edge same, traces
  2/2 IDENTICAL on every net; 1145 s wall (rebuild 1265 CPU s). The model (1097 s + 0.086 x the reference task's CPU)
  said 19 min. (x2/evidence/local/x2t_mul1; body: the earlier draft, gensuite_x2t_request_used.sh.)
- the same route, GS_NEG=1 (+1 ps on the ICBUF driving w9630 in ship's delay table), the FINAL drafted gensuite_x2r
  body (task 36) and the final gs_task.sh: DIFFERS -- runs 5/5 SAME, the ship trace DIFFERENT (w9630 861 vs 862 ps,
  1 net of 9351), ke1's IDENTICAL; 1840 s wall. (x2/evidence/local/x2r36_neg.)
- collatz s1 p8 (part c, rows-only reference -> GS_LADDER=1), JOBS=2: the rungs remade (ke_iter.sh, ladder.py: 9 of 9
  with rows.tsv's fasm md5s) and every judged run also run by a fresh vvp: SAME, 11/11 whole run.logs byte-identical to
  vvp's (and verdict, benchres), d6_m0 included (an x run: both print bench_gate's ValueError on 'X'; gensuite_c called
  this route NO-CHECK on d6's refusal before stage 6), the edge d4 / first fail d5 the same from the generator's, the
  fresh vvp's and the stored verdicts, stored rows 11/11 = the fresh vvp's, traces 2/2 IDENTICAL; 6212 s wall at load
  ~60 (fresh vvp 430-560 s a run here, 274 s on the farm; model 46 min on the farm). (x2/evidence/local/x2t_c18.)
- Both farm-like checks above ran a v2 copy from before the TOOL-FAILED / cut_short / trace-budget edits (gen_md5
  195dfdd5, at b685d00778: gen_x7 changed no generator file); the GS_NEG run used the final files.

**gensuite_x2** (requests_NOT_FILED/gensuite_x2{c,r,a}.sh, one body x2/x2_body.sh written by x2/mkreq_x2.py; task i =
line i of the request in routes_x2.tsv, made by x2/mkroutes_x2.py from routes.tsv and the landed gensuite_a/b/c/v):
- x2c (40 tasks, 2 cores, 32G, 720 min): part c's 38 routes at full level (quadrec s1 u8 split A / B), and b/5
  iterative_sqrt s2 (gensuite_b NO-CHECK: @ANE). Covers 17 of gen_x7's 18 part-c x-field runs compared on the verdict
  line only (x2/xruns_x2.tsv names each run's task); horner s2 d8_m0 is not (GS_NOREF).
- x2r (36 tasks, 16G, 600 min): routes.tsv part R, the 28 RAMB18 port B and 8 DSP48E1 BCASC routes refused at
  9ec2733f40, accepted since stage 6; file references ref2/.
- x2a (30 tasks, 16G, 240 min): gensuite_v's 5 NO-CHECK routes (X runs refused before stage 6; gensuite_v's fixture
  prelude in the body) and 25 part-a routes: those routes_x.tsv predicts NO-CHECK on gensuite_a, less fir s3 and
  if_loop_2 s4, which gensuite_a has since returned SAME at full level (10 of its 89 tasks had landed, all SAME). RE-RUN
  x2/mkroutes_x2.py and x2/mkreq_x2.py once gensuite_a has landed: part a is then every route gensuite_a did not call
  SAME at full level.
- Not filed: quadrec s4 u8 and digitsum s1 x2 (MISSING in the headline: no reference edge exists).
- No farm check can reach: horner s2 u8 d8_m0 (~715 h of vvp by x2/cost_c.py's model; the first failing rung:
  REF-CUT-SHORT by name) and digitdiv s1 x2 d6_m0 (~51 h; below the first failure). quadrec s1 u8 d5_m0 (8.5-13.3 h)
  and fold64 s1 x4 d6_m0 (5.4 h by the model, 8-13 h by gen_x7's local vvp) may be cut by the deadline
  (REF-CUT-SHORT on that run only).
- Cost, 2 cores a task (part c: x2/cost_c.tsv, the farm's vvp-ship wall x events(run) / events(ship) + the rest of
  the gensuite_c task; file references: the route's own gensuite task's wall when it has one, else the larger of two
  fits to gensuite_v / b's 70 walls against the reference edge task's CPU, 1097 s + 0.086 x CPU and 0.34 x CPU;
  residuals -71..+178 min): x2c ~7500 task-min with countloop s2 and varshift s1 / s2 (no farm history) at the cap
  (~250 core-h), x2r ~1030 (~34 core-h), x2a ~850 (~28 core-h): ~310 core-h, 106 tasks, 212 cores if all run at once.
  With gensuite_a's 89 tasks (178 cores) active, x2c (80 cores) fits under 300 cores and 250 tasks; x2r and x2a after
  gensuite_a drains (gendyn_a / v also wait for it).

**Not shown:** that gensuite_a/b/c/v's SAMEs hold for HEAD's generator (they ran gen_md5 184db0e5; HEAD is 195dfdd5);
the cost model's accuracy (unpriced and storm runs; gensuite_v's wall / reference-CPU ratio spans 0.2-0.75); v2's
trace step under the stub harness (traces are not part of cmpstep_v2.sh; the change budget was checked on a synthetic
VCD only); the local tests ran a v2 copy without the later TOOL-FAILED / cut_short / trace-budget edits.

## Stage 7 (2026-12-22 09:13-11:50 UTC, helper gen_vcd): the event graph's full-stack dump, vvp out of fullstack_dump.sh
research/tools/eventgraph/fullstack_dump.sh (lane2_run.sh after every build and auto_size.sh's l2run; eval_task.sh's
hold / tmin dumps), the whole_dump.sh it writes (eventgraph.py's redump of the unsplit netlist), and the copy
research/tools/corner/fullstack_bands.sh (p_corner.sh: SUITE_CORNERS slowmax / meas of every flow v30 build) with its
whole_dump.sh no longer run iverilog or vvp.  research/tools/eventgraph/gensim_dump.sh generates the route's simulator
with a VCD writer (GENSIM_VCD=1: gen_sim.py's vcd_layout / vcd_code, rt.c's -vcd), compiles it once per structure (gcc
-O0, HWDIR/gls_cache/gensim_dump: a band or vector change reuses it) and runs it with vvp's plusargs; the whole netlist
(no gsplit model) is accepted on ps7_bench under GENSIM_VCD=1 only.  No switch back; a netlist it does not cover prints
GENSIM-REFUSED and the script exits 3.  Without GENSIM_VCD, net_gen.c and delays.bin are byte-identical to before.
- Equal: on 7 farm-judged routes (x2, x4, x8, p8, DSP48E1, RAMB18 port B, a validation kernel), the 4 knobs the flow
  passes (DUMP_FIELD=min, the slowmax and meas bands, GATE_PLUSARGS) and the whole-netlist redump (3 judged routes, and
  eventgraph.py's own redump end to end on a divmods s1 rebuild that is not the judged route): run.log byte-identical,
  dump.vcd identical variable by variable after the $date block (header, $dumpall, $dumpvars byte for byte; 0.03-0.25 %
  of steps list different variables in another order inside the step, which no reader reads), and every reader's output
  byte-identical (eventgraph.py, cycdecomp, itercost/analyze, hold_trace, hold_bits, mux_settle, select_arrival,
  vcd_last, valslow's calltrace / rawhops, lane2_run's benchres).  Negative controls fail as they must.
- CPU of fullstack_dump.sh on the 7 routes (user+sys, whole script, fid cache warm, the generator compiling): 729 s with
  vvp against 219 s (3.3x; per route 1.2x-5.6x); the simulator phase 603 s against 95 s (6.4x), of which gcc -O0 is
  ~10 s per route; maxRSS on horner s2 x8 4.47 -> 1.59 GB.  The whole-netlist redump: 214-360 s -> 6.5-9.6 s.
- Still vvp after this and gensim_switch: the SDF annotation gates, Dynamatic's zero-delay RTL checks, the Dynamatic farm
  bodies pinned at 8acc13adfc, the monitors the generator refuses, and tools outside the flow (vcd/README.md).
- Found on the way: eventgraph.py's `in graph only:` diagnostic line (l.430) prints a set in hash order, so it differs
  between any two runs on one dump; P, nodes and arcs do not.  Not fixed (memo key).
Details, the readers and what each reads, every check: vcd/README.md, vcd/evidence/.
