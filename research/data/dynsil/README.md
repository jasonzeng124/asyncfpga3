# Dynamatic's routed circuit at its GLS edge: the shortest clock period at which it still computes every answer right

(research subagent "dynsil", 2026-12-03; tools in research/tools/dynsil/, scratch in /tmp/bot/runs/dynsil/)

**Question.** The headline puts Dynamatic's side at STATIC timing: its routed circuit's critical-path period re-timed
with prjxray delays at the board's measured band (research/tools/suite/dyn_sta.py; collatz 9.45 ns per iteration,
research/data/corner/README.md). STA is a bound: the circuit may run correctly at a shorter period (false paths, data
that never exercises the worst path). How much shorter, measured in our own routed GLS at the same band?

## Result (collatz, 4 placer seeds; xorshift below)

**At the measured band, Dynamatic's routed collatz computes every answer right down to a clock period 0.77 x its
dyn_sta.py period on the same route (mean of 4 seeds, range 0.72-0.81): GLS edge 7.96 ns (7.46-8.37) against STA
10.35 ns (10.31-10.44).** Applied to the headline's 9.45 ns per iteration (STA at the measured band, 4 dyn_wrap.py
routes, 1.00 cycle per iteration) that is ~7.3 ns (6.8-7.7) at the knife edge. With the data-side guard our own lines
carry (cells/verify/skew.py GUARD_HI 1.155: a path may run 1.155 x its predicted delay; the clock, from a PLL, has no
GUARD_LO side) the edge becomes 9.19 ns mean = 0.89 x STA. So STA flatters us by ~23 % at the knife edge and ~11 % with
our guard on Dynamatic's data paths -- and the headline's collatz ratio (ours / Dynamatic, both at the measured band,
1.61) would be ~2.1 at Dynamatic's knife edge, ~1.8 with the guard.

| seed | nextpnr sign-off period (ps) | dyn_sta: nextpnr SDF | prjxray SLOW_MAX | measured band, FF 0.2305 (dyn_corner.sh, as the headline) | measured band, FF 0.40 (the GLS's) | GLS edge (ps) | first failing (ps) | edge / STA (GLS band) |
|---|---|---|---|---|---|---|---|---|
| 1 | 15121.7 | 15121.0 | 19350.0 | 10288.2 | 10322.8 | 7455 | 7430 | 0.722 |
| 2 | 15389.4 | 15389.0 | 19378.0 | 10409.0 | 10443.6 | 7755 | 7730 | 0.743 |
| 3 | 15342.1 | 15342.0 | 19308.0 | 10301.3 | 10335.9 | 8370 | 8345 | 0.810 |
| 4 | 15323.3 | 15323.0 | 19240.0 | 10273.2 | 10307.8 | 8250 | 8240 | 0.800 |
| mean (range) | 15294 (15122-15389) | | | 10318 (10273-10409) | 10353 (10308-10444) | 7958 (7455-8370) | 7936 (7430-8345) | 0.769 (0.722-0.810) |

- Calls: the 17 the estimator runs (research/data/eventgraph/gate/col18.hex, every n <= 0xffff: gen_bench.py masks
  collatz's n to 16 bits, and the estimator applies the bench's masks), every result against the C, every cycle count
  against the estimator's (equal to dyn_vsim.py's and to the zero-delay RTL run's: yes, on every passing GLS run, all
  4 seeds). Plus a WIDE set (col_wide.hex, 16 calls, pick_wide.py: trajectories peaking in [2^24, 2^31), 4 of the form
  2^k - 1), cycles = C result + 2 (the estimator's own fit; it cannot run them, its mask would cut n to 16 bits): edge
  identical on seeds 1-3, 7905 against 8250 ps on seed 4 (both inside that seed's noise zone, below). The edge is not
  an artefact of small arguments.
- edge.sh's EDGE passed at META_SEED 0, 1 and 2 and at every tested period above it; FIRST_FAIL is <= 25 ps below.
  Between them the outcome depends on the flop model's aperture noise: on seed 4 passes and failures interleave from
  7855 to 8240 ps (3 passing periods below FIRST_FAIL; seeds 1-3: none). Failures are hangs (the loop lost its state:
  FSM in RUN, `end` taken, no result) and, once, a wrong answer (seed 4, 8240 ps: collatz(27) = 2 after 4 cycles).
- nextpnr's period on these routes (15.29 ns mean) is ~11 % above the headline's dyn_wrap.py routes (13.79 ns): the
  functional wrapper moves the placement. The transferable number is the RATIO on one route, not the ns.

## Why the edge is so far below STA (seed 1; settle.sh, replay.py, all 4 seeds agree)

- **Not a delay-model difference.** replay.py looks up dyn_sta.py's critical path arc by arc in the GLS's netlist (from
  the bits): every arc is charged the same (sum 10323.0 against 10322.8 ps on seed 1; within 1 ps on all 4 seeds).
- **STA's critical path cannot matter in the mode the headline counts.** On all 4 seeds it runs from
  `dut.buffer1.control.fullReg` (a TEHB's full flag) through the TEHB's output mux, the 3n+1 adder's carry chain, the
  loop's compare / branch LUT-F7-F8 trees, back to `dut.buffer1.dataReg[k]` CE. With the output always ready (the
  estimator's environment, dyn_vsim's, ours), that TEHB never fills: gen_ffmon.py's monitor counts 0 toggles of
  fullReg and 0 of buffer1.dataReg during every call. 80 of the 383 flops toggle at all while a call runs.
- **What the data does sensitize.** Per capture pin, the latest change seen after the flop's CK rise + setup (12 ns
  period, both vector sets): max 8.23 ns (seed 1), on buffer1.dataReg's CE -- harmless, since that register's content
  is never selected. Launching STA only from the 80 toggling flops still gives 9.73 ns, and every long pin keeps a gap
  of >= 1.1 ns (median 1.6) to what was seen: logic masking (e.g. the n != 1 compare's upper bits only matter when
  every other bit already equals 1's). The edge (7.46 ns) is where a state-changing path first arrives inside the
  flop's aperture.
- So the edge is a property of the operating mode (one call at a time, never back-pressured), which is the mode the
  headline's cycle counts assume. A consumer that stalls the output would fill the TEHB and bring STA's path back.


## xorshift (4 placer seeds, suite vectors)

**Same picture: GLS edge 6.68 ns (6.46-6.88) against STA 8.30 ns (8.07-8.40) at the GLS's band on the same routes,
ratio 0.805 (0.769-0.852); with the 1.155 data guard 7.72 ns = 0.93 x STA.** 19 calls (research/data/eventgraph/gate/
xor19.hex, results from the C via oracle.sh, cycles = the estimator's on every passing run; longest call 1002 cycles,
DYNSIL_TCALL=1300). These numbers are from the routes with the name defect below repaired; without the repair seed 1
gave edge 6245 / STA 8745 (0.714): the GLS had 28 LUTs and 5 CARRY4s of the compares at zero delay.

| seed | nextpnr (ps) | dyn_sta: nextpnr SDF | prjxray SLOW_MAX | meas, FF 0.2305 (as the headline) | meas, FF 0.40 (GLS band) | GLS edge | first failing | edge / STA |
|---|---|---|---|---|---|---|---|---|
| 1 | 11924.6 | 11925.0 | 15148.0 | 8355.8 | 8393.1 | 6455 | 6430 | 0.769 |
| 2 | 11848.3 | 11849.0 | 15145.0 | 8282.3 | 8319.6 | 6590 | 6565 | 0.792 |
| 3 | 11574.1 | 11574.0 | 15083.0 | 8365.7 | 8400.3 | 6795 | 6770 | 0.809 |
| 4 | 10939.7 | 10940.0 | 14273.0 | 8033.8 | 8071.1 | 6880 | 6855 | 0.852 |
| mean (range) | 11572 (10940-11925) | | | 8259 (8034-8366) | 8296 (8071-8400) | 6680 (6455-6880) | 6655 (6430-6855) | 0.805 (0.769-0.852) |

- replay.py: dyn_sta.py's path is charged the same in the GLS netlist on all 4 seeds (within 3 ps, no arc missing).
- Why (settle.sh, seed 1, 10 ns): STA's path again starts at `dut.buffer1.control.fullReg` and ends on a TEHB data
  register's CE (`dut.buffer5.dataReg[26]`); every TEHB full flag (7) and all 64 flops of buffer1 / buffer5.dataReg
  toggle 0 times during the calls; 119 of 481 flops toggle. Static from the toggling flops only: 8.25 ns; seen max
  7.23 ns, on those harmless CE pins.
- Failures below the edge are hangs and wrong answers (seed 1 at 4200 ps: xorshift(0x92d68ca2, 1) = 0x2b1b4d63, C
  0x2b1f4d63, bit 18). Between EDGE and FIRST_FAIL META_SEED decides (seed 4: 6805-6855 pass at META 1, fail at 0).
- Negative controls (xorshift/negctl.txt): 0.5 x STA fails as a circuit with the harness intact; --flip 7 on the
  passing edge run fails exactly call 7.
- Applied to the headline (xorshift measured band 8.25 ns/iter, which carries the defect: repaired 7.75, below):
  7.75 x 0.805 = 6.24 ns at the knife edge, 7.21 ns with the guard; ours / Dynamatic at the measured band 1.86 as
  published -> 1.98 repaired -> ~2.5 at Dynamatic's knife edge, ~2.1 with the guard.

## A defect in cells/gls/fid/xray_delay.py and fasm2net.py (found here; it reaches the headline's Dynamatic column)

nextpnr writes a backslash inside a cell name as `\\` in its SDF; xray_delay.py and fasm2net.py unescape SDF names
with `s.replace("\\", "")`, which deletes it, so `$flatten\dut.\cmpi1.$lt$...` never matches the routed JSON's cell. Such
names come from yosys flattening a techmapped ordered compare (`$lt` / `$gt` carry chains keep their source path and
the escaped instance names). For those cells xray_delay.py keeps nextpnr's single number on every arc into them
(`ic_kept_nextpnr_nocell`: no prjxray, no band scaling) and fasm2net.py drops their cell arcs, so the GLS runs them
at zero delay. Shown: renaming only the backslashes clears all 119 kept arcs of xorshift seed 1, renaming only the
'/' clears none. Collatz has no ordered compare and no such cell (0 kept / 0 lost on all 4 seeds).

The existing tools are not edited (task rule); gls_build.sh repairs the names on copies (sanitize_names.py) and gates
on the two counters. The correct unescape is `re.sub(r"\\(.)", r"\1", s)` in both tools. Size:

| route | backslash cells | kept nextpnr arcs | dyn_sta SLOW_MAX defect -> repaired (ps, mean of 4) | measured band (FF 0.2305) defect -> repaired |
|---|---|---|---|---|
| the headline's xorshift routes (dyn_corner.sh re-run; its rows equal the record to the digit) | 30 | 113 | 14002 -> 14505 (+3.6 %) | 8246 -> 7755 (-6.0 %) |
| this study's xorshift routes | 32 | 119 | 14572 -> 14912 (+2.3 %) | 8753 -> 8259 (-5.6 %) |

(xorshift/headline_name_defect.tsv, xorshift/name_defect_sta.tsv; research/tools/dynsil/name_fix_sta.sh.) So the
headline's measured-band Dynamatic figure for xorshift is ~6 % too slow (ratio 1.86 should be ~1.98) and its SLOW_MAX
figure ~4 % too fast (2.12 should be ~2.04). 52 of the 62 kernels in research/data/corner/data/dyn/ have an ordered
`cmpi` in Dynamatic's IR (ordered_cmp_kernels.txt) and are candidates; only xorshift was measured. Our own routes are
affected only if a cell name carries a backslash (check: `ic_kept_nextpnr_nocell` in any xray_delay log).

## Method

1. **Circuit** (research/tools/dynsil/build.sh): Dynamatic's collatz exactly as research/tools/suite/dyn_all.sh makes it
   (dynamatic-opt on-merges buffers, canonicalize / hoist, unit impl attrs, lower-handshake-to-hw; hw.mlir md5
   c51ac076..., equal to research/data/suite/dynamatic/routed/collatz/hw_mlir_md5.txt; research/tools/suite/dyn_export.py),
   checked zero-delay by research/tools/suite/dyn_vsim.py against the estimator (17 calls, results and cycles exact).
   xorshift likewise (hw.mlir md5 = its record's, 19 calls).
2. **Functional wrapper** (dynsil_wrap.py) instead of cells/hw/dyn_wrap.py's I/O-bound one: every kernel input off a
   register (argument registers, valid registers), every output into a register (result, cycle counter), one clock
   (PS7 FCLK0 through a BUFG), the kernel's ready a register (no constant folds into the kernel). Per call, dyn_vsim.py's
   drive scheme: rst 3 cycles, every input valid from the first cycle, held until taken, outputs always ready; cycles
   counted from 1, the cycle the last output is taken. Host interface: the PS7's M_AXI_GP0 pins used as quasi-static
   wires (WDATA / AWADDR / ARADDR held, LOAD / GO / DONE as toggles through 2-flop synchronizers), so nothing between
   the host and the PL is on a timed path, at any kernel period. Zero-delay RTL of wrapper + export + host: 17 / 17
   right, cycles = the estimator's.
3. **Route**: yosys synth_xilinx -flatten -nosrl -nolutram -nobram -noclkbuf and nextpnr-xilinx --ignore-loops
   --freq 250 --timing-allow-fail --seed S (dyn_route.sh's flags), --sdf / --fasm, cells/verify/fasm_audit.py PASS,
   bitstream with prjxray fasm2frames + xc7frames2bit. cells/verify/toolchain.sh passed before every build; nextpnr
   sha256 6e5d224472232d5d (all patches of patches/README.md). Placer seeds 1-4 (seed 1 rebuilt twice: FASM, routed
   JSON and SDF byte-identical, the .bit identical from the sync word on -- its header carries a date).
4. **GLS** (gls_build.sh), built as our own routes are at the measured band (margin_gate.sh `meas` -> bench_gate.sh ->
   build_ps.sh ... bit): cells/gls/fid/xray_delay.py (prjxray SDF of the route), cells/gls/fid/fasm2net.py --ps7 --bit
   (the netlist decoded from the BITSTREAM; fasm_equiv.py: EQUIVALENT), cells/gls/gen.py with GLS_MODEL=fid and the
   measured band: LUT / routing 0.2305, CARRY4 0.365, MUXF7/F8 0.32, slice FF 0.40, RAMB18 0.30 (no RAMB here), no
   scatter. Before step 1, sanitize_names.py renames cells whose names hold a backslash (the defect below; collatz
   has none, xorshift 32), and a delay gate fails the build if xray_delay.py kept any arc for want of a cell or
   fasm2net.py lost any cell arc (collatz: 0 / 0 on all 4 seeds, from the logs of the runs above, which predate the
   renaming step; xorshift after renaming: 0 / 0; xorshift without it: 119 / 64, so the gate can fail).
   ANNOTATE gate (cells/gls/tb_gate.v): ANNOTATE_DONE, 0 SDF warning / error lines, on every seed. The
   behavioural host (gen_host.py, a PS7_PS7 with the pins of cells/gls/ps/ps7_pins.py) generates FCLK0 with its
   period a plusarg (+FCLK_PS), so one image serves every period.
5. **Judge** (judge.py): a call is right iff DONE, its result equals the C's (research/tools/dynsil/oracle.sh: a copy of
   research/tools/suite/oracle.sh that does not refuse a kernel gen_bench.py masks -- this wrapper masks nothing) and
   its cycle count equals the estimator's (dynamatic_est.py, which checked its own results against the C).
6. **Sweep** (edge.sh): grid A = STA x {1.5 .. 1.0, 0.98 .. 0.60 in 0.02, 0.55, 0.5} at META_SEED 0, then 25 ps steps
   between A's first failure and A's edge at META_SEED 0, 1, 2 (the fid flop's aperture noise). EDGE = the shortest
   period with every tested period at or above it passing at every META_SEED run; FIRST_FAIL = the longest tested
   period below it with any failure. STA on the same route: dyn_sta.py on the route's prjxray SDF at the GLS's band
   (FF 0.40) and at dyn_corner.sh's `meas` (FF at 0.2305, how the headline's 9.45 was computed), and on nextpnr's own
   SDF (equals nextpnr's "Max frequency" period on every seed: the check of the tool).

Reproduce one seed end to end (route, GLS, both sweeps):
`research/tools/dynsil/run_seed.sh collatz 1 /tmp/bot/runs/dynsil/seeds research/data/dynsil/col_wide.hex 2`
(about 12 min on 6 cores); xorshift: `DYNSIL_TCALL=1300 research/tools/dynsil/run_seed.sh xorshift 1
/tmp/bot/runs/dynsil/seeds` (its longest call is 1002 cycles). The sweep alone on a built seed:
`research/tools/dynsil/edge.sh DIR DIR/edge_suite DIR`. Records: research/tools/dynsil/collect.sh ->
research/data/dynsil/{collatz,xorshift}/.

## What the fid flop model does at the edge (this decides what "first failing period" means)

cells/gls/prims.v, SLICE_FFX under GLS_FID: setup and hold ARE modelled, as an aperture [-TSU, +THD] around the CK
rise taken from the SDF's SETUPHOLD (nextpnr's chipdb numbers through the ff-timing patch: 109 / 262 ps here, not
band-scaled; dyn_sta.py uses the same 109 ps setup). A D / CE / SR change before CK - TSU is captured; one inside the
aperture resolves to the old or the new value (offset from the aperture centre + Gaussian noise seeded by +META_SEED
and the cell) after an extra tau ln(ap / 2|delta|) (tau 75 ps); one after CK + THD is NOT captured at this edge. So a
late input is not "sampled late": the flop keeps its old state for a cycle, which is a wrong state, as on silicon. The
first failing period is therefore where some SENSITIZED path's arrival + setup crosses the period, with a +-~100 ps
zone where the outcome depends on META_SEED (seen: at 7.40 ns two of three seeds fail on seed 1's route).

## Caveats (what limits what the edge means)

- **No margin of any kind.** One delay band for every arc of the die (no within-die scatter: the project's 8.5 % median
  ring scatter is not in it), no clock jitter or uncertainty, no supply / temperature drift, setup / hold as nextpnr's
  chipdb numbers (109 / 262 ps, not band-scaled). STA at the band has none of these either, but our own column carries
  guards (matched delays sized with GUARD_LO / GUARD_HI) that a knife-edge synchronous figure does not. The band itself
  was validated on silicon on OUR circuits (-5..+1.5 %), whose paths are LUT + wire; Dynamatic's paths have more
  CARRY4 / F7-F8 / FF content, whose bands (0.365 / 0.32 / 0.40) come from fewer measurements.
- **The flop model decides FIRST_FAIL**: a [-109, +262] ps aperture with random resolution (META_SEED) and a 75 ps tau;
  a late input keeps the old state (no "late sampling"). The 25 ps steps are finer than that aperture, so FIRST_FAIL is
  a band, not a line (seed 4: 400 ps of interleaved pass / fail).
- **Operating mode**: always-ready output, one call at a time, rst between calls (dyn_vsim's scheme). Back-pressure
  would make the TEHB paths live (above).
- **Clock tree**: prjxray's delays for FCLK0's BUFG net (433-463 ps at the band, 30 ps skew), which dyn_sta.py ignores
  (nextpnr's convention); 30 ps cannot move the edge by much.
- **4 routes of one wrapper**: the functional wrapper changes placement (nextpnr's period +11 % against dyn_wrap.py's
  routes). The ratio edge / STA is assumed to carry over to the headline's routes; not checked on them (they have no
  host, so they cannot be judged).

## A board version would need

The quasi-static use of the M_AXI_GP0 pins exists only in simulation: on silicon the host needs a real AXI-lite slave
(gen_bench.py's bridge) on a FIXED clock, with the kernel and its call FSM on a second clock (FCLK1 + BUFG, swept by
xsdb writing FPGA1_CLK_CTRL; IO / ARM / DDR PLL over integer divisors gives ~4-5 % steps near 120-140 MHz -- too coarse
to place a 25 ps edge, so either many PLL settings or a PL MMCM with DRP reconfiguration, which fasm2net.py / prims.v do
not model, so the GLS'd route and the board route would then differ in their clocking), and the go / done / argument
crossings this wrapper already has (2-flop synchronizers, arguments held around the toggles). Per frequency: run the 17
calls a few hundred times (the edge is a noise band, not a line), compare each answer with the C on the host, record
pass / fail, as board_suite.sh does for our kernels; one bitstream per placer seed, the same bits the GLS decodes. It
would also give the first silicon check of the band on Dynamatic-shaped paths (carry chains, F7 / F8 trees).

