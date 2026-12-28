# Where the simulation is not the board

Kept by research (PROGRAM.md "The board decides", owner 2026-11-16). One row per known difference between the
simulation that judges a build (cells/gls, GLS_MODEL=fid, run by research/tools/eventgraph/bench_gate.sh) and the board:
what the board showed in August, if anything, and what the simulation does about it. Newest changes at the top of each
row's text. "August" = the owner's board runs, research/board/aug/ (builds, logs) and research/board/ro_many_aug/.

| # | difference | August board evidence | what the simulation does |
|---|---|---|---|
| 1 | **Delay of each arc.** prjxray gives a [FAST_MIN, SLOW_MAX] band per arc, not this die's value. | **Corrected 2026-12-23 (owner PROGRAM 2026-12-22 23:16 item 7): the ring window is timed by the HOST's wall clock** (cells/hw/ro_many_measure.py: xsdb `clock microseconds` around `after 4000` between the run / stop JTAG writes; the design has no on-chip time reference), while every kernel times itself in FCLK0 cycles counted on the chip (the PS crystal). So a ring ratio between two sessions is the die OR the host clock: whether the 7.7 % below is the die or August's host clock (the owner's machine then, the board agent's desktop since) is open (journal 2026-11-29 20:50). Every session since reads 0.9229-0.9257 (2026-11-29 to 12-22, ~100 readings on claude/board); item 48 re-measured August's collatz bitstream that night at R 1.0005 (the on-chip-timed kernel did not move). **2026-11-29 night (one session):** the August ring route re-measured: every ring x 0.9229 of August (p05-p95 0.9223-0.9235, the same at every length), i.e. x ~ 0.2306 that night if August's window was right; item 36's LUT-only rings x 0.233 / 0.228; four kernel builds at that night's measured band within -3.7 % .. +1.5 % of their board time (section below). August's rings (2026-08-23 21:15) and kernels (written 2026-08-24 05:42-14:42) were two sessions. 128 rings (LUT + wire only): band x = 0.2877 median, p05-p95 0.276-0.303, residual 0.76% per ring (research/data/fid/ring128/fit.txt). Kernel builds (gcd, ipow, isprime, collatz, collatz64; research/data/aug_kernels): x = 0.211-0.225, every result equal to the board's. gcd simulated at 0.288 is 9-10% slower than the board on every vector (research/data/aug_gcd). The ring / kernel gap is not explained; a 7.7 % fast host clock in August would explain most of it and the 2026-11-29 ratio together (August's rings then at ~0.23, as since, against the kernels' 0.211-0.225), but August's host clock cannot be read back from its logs. | `worst` corner: delay chains 0.21, rest 0.288, CARRY4 / F7F8 / FF at SLOW_MAX, setting M scatter, one seed. `draw:K` (2026-11-16): chains and rest each uniform over [0.20, 0.31] independently, CARRY4 / F7F8 / FF uniform over [0.20, 1.0], setting M scatter with seed K; a candidate is reported as the fraction of draws that return right answers. |
| 2 | **Cell types the rings never exercised**: CARRY4, MUXF7/F8, slice FF, DSP48. **The gap with the largest effect on the candidates (2026-11-17).** | **CARRY4 and MUXF7 measured, 2026-11-29 (BOARD-QUEUE item 36, two routes):** CARRY4 y 0.37 / 0.36 +- 0.01, MUXF7 0.32 +- 0.01, against LUT-only rings x 0.233 / 0.228 in the same session: carries sit relatively slower than LUTs, not at the slow end. **RAMB18 and slice FF measured, 2026-11-29 evening (BOARD-QUEUE item 50, two routes, claude/board results/2026-11-29-item50-ram-ff-band; August ring route 0.9238 in the session):** RAMB18 CLK -> DO (the write-first path) y 0.30 +- 0.01 on both routes, slice FF C -> Q y 0.36 / 0.46 +- 0.04, against LUT x 0.229 / 0.228: the RAM's clock-to-out is ~1.15 ns at this die, where rules B / C price 2454 ps (the read path and the setup checks are not measured). DSP48 is still unmeasured. The draws still spread RAMB and FF over [0.20, 1.0] (at 16 fixed points, claude/audit T206) until a draw model at this band replaces it. **No August kernel places this band, at any resolution** (research/data/bandfit, 2026-11-17 evening; section below). On the measured bitstreams, at each kernel's own LUT/routing x, CARRY4 / F7F8 / FF from y 0.2 to 1.0 leave every per-vector latency the same at the bench's 10 ns (collatz 8/8, collatz64 7/8, ipow 7/8, gcd 24/24 at x 0.288) and, in picoseconds, the time per iteration identical (ipow 60.280 ns at y 0.2 / 1.0 / 2.0 / 3.0; collatz64 117.609 at 2.0 / 3.0): y moves only a constant ~0.2 ns per call per unit of y, outside the loop. The matched LUT chains set the cycle; carries and F7 selects only settle inside them (formal A13 / A14 and audit T145 agree). Beyond the band (y 2.0 / 3.0, extrapolated) every board vector stays right on collatz, collatz64, ipow and gcd (10 of its 24 vectors at y 3.0); ipow is still right at y 6 and gives no answer at y 12 (where the bench's own logic is scaled too). So the board's right answers bound y only far above the band, and only a carry-specific measurement can place it: BOARD-QUEUE item 36 (carry_ro_top). Effect on the candidates (unchanged): collatz x0.55 route 30 fails exactly the draws with this band at 0.75 / 0.91 (farm shrink9); item 35's loop-entry race falls to ~0 ps near 0.9 (formal C38, audit T144). The DSP48 band does not move ipow's time either (formal A14). | 2026-11-29: draw model m36 (research/tools/corner/bench_gate_m36.sh, research/tools/draw_sdf.py --model m36; opt-in until flow v12 / v13's farm parts have all started): CARRY4 / F7F8 carried from item 36's point to each draw's operating point, +- 0.025 (CARRY4 0.305-0.482, F7 0.262-0.431 over XR 0.20-0.31; was uniform 0.20-1.0); FF / RAMB unchanged. Their band stays uniform over [0.20, 1.0] per draw (`draw:K`), SLOW_MAX at `worst`: the fit gives nothing to narrow it to (2026-11-17), so it waits for item 36. DSP48: research's own model (cells/gls/dsp_model.py) at the LUT/routing band; formal's decoder now decodes DSP48E1 (C39). |
| 3 | **Within-die variation.** | Residual 0.76% per ring after one global x, i.e. variation + model error together. | Setting M: region factor sigma 0.02 per 10x10 slices, per-pip factor sigma 0.126 averaged along each wire (gives ~1.34% per ring, conservative). No length-dependent offset: the ring fit by length (0.283 / 0.287 / 0.288 / 0.291 for 7 / 15 / 31 / 63 links) shows none worth modelling. **Two models disagree about how far apart two racing paths can sit (2026-11-22):** formal B's race-only adversary and the auditor's T182 split replay set each arc of a race independently at opposite ends of its prjxray range, far outside this model's box; at such splits they fail routes (items 44's thin three, 46's unpadded half) that our gate, formal C's draws (C72 / C73: 64 / 64 on all eight routes of items 44-46) and uniform-corner GLS all pass. The ring data bounds the per-ring residual (0.76 %), not the split between two paths of one race; BOARD-QUEUE items 44-46 are the measurement. |
| 4 | **Narrow pulses (glitches) into LUTs and C-elements.** No published 7-series LUT pulse rejection. | None. BOARD-QUEUE item 2 (H_RUNT, research/board/runt/) measures it. | LUT inputs are transport delays (every pulse passes); a LUT with feedback (latch, C-element) has a resolver: a pulse shorter than its loop delay minus WIN/2 is rejected, longer ones resolve by a noise law (TAU = WIN = 150 ps, unsourced). research/data/fid/runtc.md: 1-40 ps pulses never set a C-element; with the resolver off they oscillate (formal's model). **2026-11-20, a lost race replayed in both simulators:** formal B21's adversary on exit1 varshift s1 (the latch-fed steer ucond_br11, its condition at FAST_MAX and its request at FAST_MIN) replayed here per arc (research/tools/adv_sdf.py): 271 pulses of 19 ps on 22 kernel nets (the steer, both control merges, link stages), 10 / 10 answers right, because the resolver rejects them; formal's simx (transport, 20 ps filter) deadlocks after 2 answers on the same assignment. Same race, same nets; only this row decides the outcome. |
| 5 | **Metastability (arbiters, synchronisers).** | None on kernels. | Resolver on state nodes (above); FF window from SDF TSU / THD with random resolution. Arbiters are emitted unconditionally (CLAUDE.md). |
| 6 | **Start-up.** Silicon has no X; an unreset latch powers up 0 or 1. | None. | Every LUT state node starts X; bd_link's data latch has no reset, so a race against its first value can leave X that spreads. The owner chose to keep this (2026-11-16): +META_INIT=0/1 stays opt-in, used only to tell a real failure from start-up X when a run hangs. **2026-11-18 (subagent hangs, research/data/suite/hangs.md): on flow v1's ipow seed 4 route the start-up x was the ONLY symptom of a real race** -- the loop-exit steer's request arrives 566 ps before its select on every call (40 runts of 17-474 ps on the exit branch in 9 us under +META_INIT=0, all rejected by the gate's runt model, so the answers stayed right); only at start-up, where the stale select is x, does the run hang. The rule had flagged it (A -719, E -734..-1070 ps) on a route shipped NOT CLEAN. So a hang at start-up with +META_INIT passing is evidence of a race, not of a start-up artefact; and the gate's runt model can hide a race that fires on every call. **2026-12-21 (research/data/unroll8/xtrace): flow v30's x8 form of iterative_sqrt, seed 4, rule-clean, FAILS draw 10403 of 4 the same way** -- the x8 exit mux umux3's index request reaches its select decode 0.2-0.3 ns before the index data (the select-join race of formal C17 / selneg3, which only delays at a mux join), and on the first call that data is ulink_n_index_179's never-written latch: x reaches core_o_req and, in this draw only, the harness's o_req synchronizer at a clock edge (the passing draws show the same x pulse between edges). +META_INIT=0 and =1: PASS 12 / 12, 791 cycles. Kept a FAIL by the rule above; u8m ships no x8 there. |
| 7 | **The bits.** The board runs what is in the bitstream, not nextpnr's netlist. | Three August failures were bitstream bugs (lut-pinmap, DSP const pins, DSP AREG); reproduced by the full stack (research/data/fid/acceptance_status.md). | The netlist is decoded from the .bit (fasm2net), checked against the routed JSON (fasm_equiv); ffmux_scan; toolchain.sh fingerprint. |
| 8 | **The host.** The board's PS writes operands over AXI and polls; the bench FSM runs each vector N times. | **2026-12-23, board item 70b:** the repeatability latch is what showed au_dw's missing cross-block token on silicon: 5 of 7 calls on each of 4 no-token routes returned a different word on run 2 than run 1 (the GLS predicted 5 of 7 wrong); the token routes agreed on all 28 calls. Run 1's word itself is not read out. August logs: FIXED mode N = 200, the board script asserts the repeatability latch (mism_st bit 0) and a SIG oracle. | ps7_bench.v (AXI master model, FCLK 83.3 MHz), N = 2 runs per vector. **Until 2026-11-16 the gate read only the last run's result and ignored the repeatability latch**: a build whose result stream lagged one call passed. Now a batch whose runs disagree fails (JOURNAL 2026-11-16). |
| 9 | **Inputs.** The board takes any value of the C signature. | n/a | Gate vectors are a few dozen per kernel, oracle compiled from kernels/*.c (kernel_oracle.sh). collatz / collatz64 vectors had no n = 1 (zero-trip) until 2026-11-16 (col14 / c6415). Paths the vectors cannot reach (32-bit loop counters) are covered only by the static rules, which are now tools, not gates. |
| 10 | **Voltage and temperature.** | **2026-12-23, board item 78:** FCLK0 counted inside the ring window: host / FCLK0 median 1.000035 and 1.000048 (two runs), so the August route's ~0.925 that day is crystal-true; that earlier sessions are too assumes the host clock behaved the same. **Corrected 2026-12-23 (owner PROGRAM 2026-12-22 23:16 item 7): it is NOT shown that the operating point moves between sessions.** 2026-11-29 the August ring route read 7.7 % faster than in August, one factor on every ring (0.9229). Its cause is open: the die (temperature, supply: not measured; the XADC reads 0 on this board) or the host clock that times the ring window (row 1; journal 2026-11-29 20:50). The kernels, timed on the chip, did not move (item 48: August's collatz bitstream R 1.0005 that night). Since then every session reads 0.9229-0.9257 (2026-11-29 to 2026-12-22, ~100 readings, a 0.3 % range) on one host: no move between sessions has been seen. Every board number still carries its session's ring ratio (BOARD-QUEUE standing request); counting FCLK0 inside the ring window (BOARD-QUEUE RUN ORDER NOW, coming (d)) removes the host clock from it. One board, room temperature, one supply.  | Covered only by the band ranges in row 1; research/tools/corner/dieshift.sh shifts the whole die outside the draws' range (x 0.15 and 0.40) to check that a uniform shift keeps every race's sign. **Run to the end 2026-11-29 (journal 07:40-11:24 that day): six board routes -- items 42 / 43 (flow v10 collatz / xorshift s1), 49 (v14 collatz s1) and item 44's collatz64 / lfsrfind / sqrtsub s1 (the three formal's adversary breaks at kappa 0.06-0.10) -- at x 0.15 and 0.40, scatter seeds 1 and 2: 24 / 24 points PASS every vector, EQUIVALENT, no pulse under 1 ns.** A uniform shift keeps every race's sign in this model, as predicted. It is not the split corner (the two paths of one race at different points), which the owner's occasional corner check (PROGRAM 2026-12-01: slow and fast corner, 5-10 % derate between the paths) covers; not run yet.
| 11 | **Memory inference.** iverilog cannot see yosys memory inference (CLAUDE.md). | isprime's late read (August). | **Corrected 2026-11-29 (claude/audit, SIM-VS-BOARD gaps row): this said "Kernels here have no memories", stale since the memory kernels (29 of them on silicon in item 44, 2026-11-21).** Their arrays are bd_mem's RAMB18E1, instantiated (cells/rtl/bd_mem.v), never inferred, so this gap does not arise in bdc's output; the GLS RAM model's own gaps are row 13. |
| 12 | **Clock minimum pulse widths.** A flop's or a RAM's clock pin needs a minimum high and low time and a RAM a minimum period; the GLS (transport delays) clocks on any pulse, however short. DS187 lists F_MAX_BRAM_WF_NC 388.20 MHz (2.576 ns) at -1, a 1.25 ns T_MPW_LRAM for distributed RAM, and no pulse-width row for the slice FF or the block RAM (claude/audit, 2026-11-29). | None known. **2026-11-29: the first build of board item 50 had flop clocks low for -443 .. +1038 ps (claude/audit T201, pre-run; the item was held and rebuilt).** | Not checked by the GLS. Checked by construction where a design makes its own clocks: cells/hw/toggle_ring/toggle_pulse.py (every toggle stage's high / low time and RAM period at the band's four corners, limits 1250 / 1250 / 2576 ps; it fails item 50's first build); bd_mem_ff under BDC_MEM_FASTFALL=2: high >= the uco line (rule C), low >= the setup line plus the return (formal A42; GLS-measured on v14 if_convert s1 by claude/audit T205: >= 4.5 ns high, >= 26 ns low at FAST_MIN). Kernel RAM clocks come from matched lines of several ns, far above these limits; not checked per route. |
| 14 | **A race at its edge.** The GLS at the measured band times one die's typical point. A race whose margin a line is shortened into can pass in the GLS and fail on the board. | **Item 54 (2026-11-29, collatz v14 s1's UCMPI2 ladder):** the board passes at 4 elements and fails at 3; the GLS passes 3 and fails at 2. Formal A94 put the races lost on ucond_br5 / br6, with the audit's GLS margins 211 ps at 4 and 44 ps at 3. So on this race the GLS is 44-211 ps optimistic. Formal's bound is 211-378 ps pessimistic, and formal's draws (the m36 model, 4 per step) first fail at 3, as silicon did. | A GLS margin at the measured band needs about one element (about 0.2 ns) of allowance before it is a board margin. The flow does not ship on the GLS at one point: it ships on the draws, which failed exactly where silicon did here. **Item 55 (2026-11-30, collatz64 v10 s1's UCMPI2 ladder): silicon passes at 7 and fails at 6, the GLS's own edge, with no offset.** Formal's screen bound is far more pessimistic on this 64-bit compare than on item 54's 32-bit one: on ucond_br6 it is -1345 ps at 7 elements, which silicon passes, and -1943 at 6, which it fails (formal A101, pre-run); its standard draws first fail at 8 (5 of 10), two steps before silicon (audit T230). Over two ladders the GLS at the measured band is 0-1 element (about 0-0.2 ns) optimistic at an edge. **Item 61 (2026-11-30, lfsrfind v14 s1's UCMPI0 ladder -- the found test `x == k` of a search that leaves by `break`, a third line and a third loop shape): silicon passes at 7 and fails at 6, the GLS's own edge, with no offset; the failure is the GLS's too (the calls that leave by `break` answer right, then the loop never takes the next run), and at 5 the board completes one call more than the GLS.** Over three ladders: offsets of 1, 0 and 0 elements; the GLS at the measured band has not been more than one element optimistic at an edge. Not fitted to anything: the draws and the corners stay what the flow ships on. |
| 13 | **The GLS RAM model** (cells/gls/prims.v RAMB18E1_RAMB18E1, bd_mem's configuration only). One CLK -> DO arc for reads and write-first writes (prjxray has one); contents start at 0 (no INIT: fasm2net refuses any); X on an address or enable with the clock corrupts the word or the array (conservative). | None known. | Item 50 measures the write-first CLK -> DO only; a read-path ring needs INIT support in fasm2net and the model (cells/gls is a memo key of the running flows: after they land). Setup / hold checks are rule B's and formal's (A50, A73, A77), not the model's. |

## A clocked design's edge: Dynamatic's collatz on silicon against its routed GLS (2026-12-03; research/data/dynsil/board/)

Board item 64: the same four bitstreams the GLS swept, FCLK1 swept on the board, every answer against the C. Silicon's
edge 133-148 MHz against the GLS's 123.5-126.6 MHz: **edge / GLS edge 1.05-1.20 (mean 1.12)**, edge / STA 1.32-1.49;
first failures hangs on both. The measured-band GLS is 5-20 % pessimistic on a clocked circuit's critical path, where
it is 1-2 % pessimistic on our circuits' per-call time (next section): a max over paths, not an average. Cause not yet
found (first suspects: the CARRY4 / FF bands on collatz's worst path).

## Per call, 207 routes of flow v16 on silicon against their measured-band GLS (2026-12-03; research/data/corner/measband_v16/)

Board item 63's routes (all four seeds, the a13 nextpnr), 207 of 219 (four GLS tasks timed out): board / GLS
median **0.990** (quartiles 0.981 / 1.000, range 0.930-1.015), the board faster on 146 of 207; a kernel's seeds agree to
0.013 at the median. v14 on the same 141 (kernel, seed) pairs: 0.983. The measured-band GLS stays ~1-2 % pessimistic
per call on a second flow version and a second nextpnr, and is never optimistic by more than 1.5 % on any route.

## Per call, 168 routes of flow v14 on silicon against their measured-band GLS (2026-12-03; research/data/corner/measband_v14s234/)

Board item 62's routes (seeds 2-4), each rebuilt to its spec and run in the GLS at the measured band with the board's
vectors: summed per-call cycles board / GLS median **0.981** (quartiles 0.972 / 0.995, range 0.946-1.011), the board
faster on 136 of 168; a kernel's three seeds agree to 0.012 at the median. The GLS at the measured band is ~2 %
pessimistic per call, never optimistic by more than 1.1 % on any route.

## Same-night board against simulation (2026-11-29; claude/board results/2026-11-29-*)

The first session where kernels and rings ran on the board together. "meas" = that night's measured band: LUT /
routing / delay chains 0.2305 (the August ring route x 0.9229, item 36's LUT-only rings 0.233 / 0.228), CARRY4 0.365,
MUXF7 / F8 0.32, slice FF and RAMB at the LUT band (never measured). "P" = the simulated period of the route's timed
event graph (research/tools/corner/p_corner.sh; the flow column is 0.288 with chains 0.21 and CARRY4 / F7 / FF at
SLOW_MAX). Each build rebuilt byte for byte from its BOARD-QUEUE command (sdf and trimmed fasm = the item's).

| build | board ns / iteration (that night) | P at the flow column | P at meas | board / meas |
|---|---|---|---|---|
| item 42, collatz v10 s1 (sdf 0f050078) | 14.34 (17 long calls; the loop-cost slope 13.94 +- ~0.9) | 14.483 | 14.129 | 1.015 |
| item 39, collatz v3 s6 (sdf c56def07) | 17.66-17.83 (loop-cost latmin / mean) | 18.993 | 18.332 | 0.963-0.973 |
| item 43, xorshift v10 s1 (sdf fd959b30) | 16.00-16.10 (latmin / mean over 1-256 trips; vectors 16.08) | 16.35 | (corner run pending; auditor's own GLS: board 1.012 x the model) | ~1.01 |
| item 41, xorshift v3 s8 (sdf 3497ca67) | 19.38-19.49 | 20.112 | 19.684 | 0.985-0.990 |

- **Auditor T198 (audit/findings/T198.md, its own GLS of item 44's routes on the board's vectors):** silicon / measured-
  band model collatz 1.015, xorshift 1.013, collatz64 0.968, lfsrfind 0.950, fold64 0.969, quadrec 0.994; with item 39,
  **-5.0 % .. +1.5 % over 7 routes**. Item 47 (quadrec v10 s3 / v13 s3, 10 calls): latency ratio 0.582 on the board
  against 0.588 in GLS on the same draw point, each build ~4.6 % below GLS in absolute latency. Item 44: all 50 kernels
  right on silicon (correctness only; one operating point; the gate's vectors, not the full input ranges).
- **Memory kernels with the second RAM port, 2026-11-30 (items 59 and 60; research/data/twoport/item59_board_vs_gls.txt):** per call, board against the GLS at the 11-29 measured band (port B modelled; runs started before the board ran, nothing fitted): item 59's 24 routes (iir, mul_example, share_test_2, test_memory_1 / _2, test_stdint, vector_rescale x up to 4 seeds) **median -2.3 %, range -4.7 .. +2.1 %** (16 routes without the 6-21-cycle test_memory calls: median -2.4 %, -3.9 .. +2.1 %); item 60's four routes -0.6 .. -4.4 % (the board agent's figures). Silicon is faster than the model on 25 of 28 memory routes: a bias of about 2 % on this kernel class, inside the -5.0 .. +1.5 % above. Recorded, not fitted (owner, 17:3x: no fitting to this die).
- At the night's own measured band the model is within -3.7 % .. +1.5 % of the board on four builds. The spread between
  builds (~5 %) is wider than the rings' 0.76 % residual: route-to-route model error on kernels is a few percent.
- In August the kernels sat 8-10 % below their 0.288 simulation while the rings sat at 0.288. Tonight's kernels do not
  show the rings' 7.7 % speed-up against the August calibration (item 42 is 8 % slower than BOARD-QUEUE's "0.288
  simulation - 8 %" prediction; item 39 meets it). Reading: August's ring / kernel gap was the two sessions, not the
  circuits. BOARD-QUEUE item 48 (the August collatz bitstream re-run beside the ring route, predictions pre-registered:
  R 1.01, 0.97-1.02, under this reading; 0.92 if a kernel moves with the die) is the test.
- What this does not show: any build's margin (a right answer at one operating point); FF / DSP48 / RAMB bands.

## ns per iteration on the August bitstreams: the LUT / routing band x and the CARRY / F7 band y (2026-11-17, research/data/bandfit/)
Replaces the 2026-11-16 section (aug_periter.py; its numbers are row collatz / collatz64 / ipow of table A).
What is simulated: the August bench builds whose `.bit` the board measured (research/board/aug/builds =
research/data/board-august byte for byte; their logs match=yes; xorshift below), on the full stack: netlist decoded from
the `.bit` (fasm2net --ps7; fasm_equiv EQUIVALENT, collatz and isprime with benign F7-input differences: aug_kernels
README), the prjxray SDF of the
build's own route (xray_delay.py), GLS_MODEL=fid, ps7_bench.v at FCLK 100 MHz, the board's own vectors (2 runs each),
every result checked against the C oracle (research/tools/fifteen/kernel_oracle.sh) and against the board's. The routes
are the archived August ones (nextpnr d216cb36a370f78a); nothing is re-routed, so each kernel has exactly one route, the
one the board ran (the 4-seed rule does not apply: there is nothing to sample). Two band positions, each in an arc's
[FAST_MIN, SLOW_MAX]: **x** for LUT, routing and DSP48 arcs, **y** for the CARRY4, MUXF7/F8 (SELMUX2_1) and slice-FF
IOPATH arcs (gen.py GLS_SDF_BAND / GLS_SDF_BAND_CELL).

**A. x, the LUT + routing band** (every arc at one band; corner runs research/data/aug_kernels and aug_gcd; numbers
from research/data/bandfit/table.py). "Other four" = the mean x of the other four kernels: the number predicted there
is out of sample for that kernel.

| kernel | metric | board vectors | board | FAST_MIN | SLOW_MAX | x fitted | x of the other four | predicted there | at 0.288 (ring band) | over the draw range x 0.20-0.31 |
|---|---|---|---|---|---|---|---|---|---|---|
| collatz | ns / iteration | 20 | 92.73 | 65.16 | 188.76 | 0.223 | 0.222 | 92.59 (-0.1%) | 100.76 (+8.7%) | 89.9-103.5 |
| collatz64 | ns / iteration | 12 | 117.89 | 83.04 | 237.37 | 0.226 | 0.221 | 117.19 (-0.6%) | 127.49 (+8.1%) | 113.9-130.9 |
| ipow | ns / iteration | 17 | 60.46 | 42.20 | 122.53 | 0.227 | 0.221 | 59.95 (-0.8%) | 65.34 (+8.1%) | 58.3-67.1 |
| gcd | ns / main-loop iteration (cost model: base + k + ctz-pre + main + ctz-in) | 24 | 156.50 | 112.77 | 172.02 at band 0.288 (SLOW_MAX: 10 of 24 hit the harness race) | 0.213 | 0.225 | 158.97 (+1.6%) | 172.02 (+9.9%) | 153.9-176.6 |
| isprime | ns, n = 97 minus n = 2 | 2 | 8050 | 5750 | 16100 | 0.222 | 0.222 | 8049 (-0.0%) | 8731 (+8.5%) | 7820-8959 |

x over the five kernels: mean 0.222, sd 0.006, range 0.213 (gcd) to 0.227 (ipow); within a kernel the per-vector x
spreads ~0.01 (aug_kernels README). Out of sample the model predicts four kernels within 0.8% and gcd at +1.6%. The ring
band (0.288, research/data/fid/ring128) is 8-10% slow on every kernel. The draw range x in [0.20, 0.31] contains the
board on every kernel, in its lower fifth. The ring / kernel gap (0.29 vs 0.22) is the same in formal's RC-tree model
(A18), so it lies in the silicon or the sessions, not in either model; it is unexplained (formal A14 lists candidates).

**Formal's rows** (formal/FOR-RESEARCH.md A14 / A18: formal's simx on the same decoded bitstreams; formal's own board
numbers and metrics; its b is a position in formal's own [FAST_MIN, SLOW_MAX]):

| kernel | formal's metric | formal's board number | formal FAST_MIN / SLOW_MAX | formal, one b = 0.39 for all (default arcs) | formal RC_TREE=1, b fitted (A18) | research x, same build |
|---|---|---|---|---|---|---|
| collatz | ns / iteration | 92.73 | 50.35 / 159.81 | 93.04 (+0.3%) | 0.216 | 0.223 |
| collatz64 | ns / iteration | 117.89 | 64.43 / 204.16 | 118.92 (+0.9%) | 0.223 | 0.226 |
| gcd | (2^31-1, 2^31-2) minus (1, 1), ns | 11695 | 6305 / 19911 | 11611 (-0.7%) | 0.214 | 0.212 (board 11630 by latmin) |
| ipow | ns / iteration | 60.85 | 32.41 / 102.16 | 59.61 (-2.0%) | - | 0.227 |
| isprime | n 97 minus n 2, ns | 8100 | 4411 / 13901 | 8112 (+0.1%) | - | 0.222 (board 8050 by latmin) |
| isprime | n 1009 minus n 2, ns | 40335 | 21972 / 69250 | 40410 (+0.2%) | - | - (no SLOW_MAX run) |
| 128 rings | median period | - | - | +8.8% (the rings sit higher: b 0.465) | 0.286 | 0.288 |

One band for every kernel, fitted in sample, is within 2.0% in formal (b 0.39) and within 1.2% in research (x 0.222:
collatz -0.1, collatz64 -0.5, ipow -0.7, gcd +1.2, isprime -0.0%). Formal's and research's board numbers differ slightly
for ipow and isprime (vector sets and latmin / latmax use differ); neither changes x by more than 0.005.

Formal's earlier x ~0.75-0.9 (A11) came from REBUILDS of the August kernels, whose matched-delay sizes are not the
measured ones; formal withdrew it (A14). On the measured bitstreams all three readings agree: research x 0.213-0.227,
formal 0.214-0.223 with RC_TREE=1 (its default arcs are ~20% fast, which is why its default b is 0.39), the audit's own
GLS 0.223 / 0.226 / 0.230 (T138 / T140 / T145).

**B. Direct runs at each kernel's own x, CARRY4 / F7F8 / FF at y** (run1.sh; bandfit.py; logs in
research/data/bandfit/logs/; ns per iteration on the 8 board vectors of each kernel, board column on the same vectors):

| kernel, x | board, 8 vectors | y 0.2 | y 1.0 | y 2.0 | y 3.0 | per iteration in ps (LATMON) |
|---|---|---|---|---|---|---|
| collatz, 0.222 | 92.76 | 92.68 (-0.09%), 8 / 8 right | 92.68, 8 / 8, latmin = y 0.2's on 8 / 8 | 92.66, 8 / 8, 2 vectors +1 count | 92.66, 8 / 8, = y 2.0's | 92.698 ns at y 2.0 |
| collatz64, 0.224 | 118.04 | 117.61 (-0.36%), 8 / 8 | 117.59 (-0.38%), 8 / 8, 1 vector +1 | 117.59, 8 / 8, = y 1.0's | 117.59, 8 / 8, = y 1.0's | 117.609 ns at y 2.0 and 3.0 (+204 ps per call) |
| ipow, 0.225 | 60.43 | 60.43 (+0.00%), 8 / 8, every latmin = the board's | 60.33 (-0.18%), 8 / 8, 1 vector +1 | 60.19, 8 / 8, 2 vectors +1 | 60.00, 8 / 8, 3 vectors +1 | 60.280 ns at y 0.2, 1.0, 2.0, 3.0 (+176 / +396 / +616 ps per call) |
| gcd, 0.211 (10 of its 24 board vectors) | 157.31 per main-loop iteration (cost model on these 10; 156.50 on all 24) | 159.51 (+1.4%), 10 / 10 right; summed latmin -0.10%, every vector within 3 counts | (at x 0.288: identical to y 0.288 on 24 / 24, research/data/aug_gcd) | - | 159.94 (+1.7%), 10 / 10, latmin = y 0.2's on 9 / 10 (one +1) | +571 ps per call from y 0.2 to 3.0, every vector (204 ps per unit of y), so every loop cost is the same |

Further out, ipow with the bench clocked at 25 MHz (at y 12 the bench's own 100 MHz logic stops meeting timing, since its
CARRY4 counters and flip-flops are in y too: logs/ipow_x0225_y120_bench100MHz_stopped.log; the kernel has no clock, so
the slower bench changes only the counts' unit): y 6.0 8 / 8 right, 60.280 ns per iteration, +1276 ps per call;
y 12.0: no batch completes at either bench clock. During the bench's AXI set-up, before batch 0, out0's request
rises 17 ns after a request the bench raised (one LATMON line, at the same point of the set-up at 100 and at 25 MHz);
at 25 MHz batch 0 then HANGs (0 of 2 calls, odata x, bench FSM X; stopped after it; at 100 MHz stopped after 16 min
with no batch; logs/ipow_x0225_y120_*). At y 12 the
bench's own carries and flip-flops are scaled too, so this run does not say whether the kernel or the bench fails
first.

The bench-level ns per iteration of ipow drifts by up to -0.7% at large y only because the one-count flips land on the
short vectors and tilt the fit; the kernel's own time per iteration is the same to the picosecond.

**The CARRY / F7 band y: no kernel places it.** At each kernel's own x, moving CARRY4, F7/F8 and the slice FFs from
y 0.2 to 1.0 (and on to 2.0 and 3.0) leaves every answer right and the time per iteration unchanged (table B):
- At the bench's resolution (latmin, 10 ns counts) the per-vector latencies are identical at y 0.2 and 1.0 on collatz
  8 / 8, collatz64 7 / 8, ipow 7 / 8 and gcd 24 / 24 (gcd at x 0.288, research/data/aug_gcd); each difference is one
  count on a short vector.
- In picoseconds (lat_mon.py, compiled into every run since 17:38: each call's kernel latency from the request
  flip-flop's output to out0's request; LATMON lines in the logs) the time per iteration does not move at all: ipow
  60.280 ns at y 0.2, 1.0, 2.0 and 3.0, collatz64 117.609 ns at y 2.0 and 3.0 (collatz: 92.698 ns, one y only). What
  moves is a constant per call, the same on every vector and both runs: ipow +176 / +396 / +616 ps at y 1.0 / 2.0 / 3.0
  against 0.2 (220 ps per unit of y), collatz64 +204 ps from 2.0 to 3.0, gcd +571 ps from 0.2 to 3.0 (204 per unit):
  one y-class arc on each call's path, outside the loop. 204 ps per unit of y is exactly one slice-FF clock-to-Q
  spread (99 -> 303 ps), and the kernel has no slice FF (its storage is on LUTs, cells/rtl/bd_latch.v), so it is most
  likely a bench flip-flop launched on the request's aclk edge (not traced). The one-count flips in latmin are this
  offset, plus the bench's own synchroniser flip-flops, crossing a 10 ns sampling edge on a short vector.
- So the board's per-iteration times cannot place y at any resolution: the loops pay the matched LUT chains, and the
  carries and F7 selects only have to settle inside them. The per-call constant (~0.2 ns per unit of y) is 50 times
  below the bench's resolution and inseparable from the bench's own y-dependent synchronisers. Formal A13 / A14
  (collatz, collatz64: 0.00 ns over CARRY / F7 0.2-1.0) and the audit's T145 (0.0 / 0.0 / +0.2%) agree.

**Beyond the band: y 2.0 and 3.0 (an extrapolation of prjxray's band, a correctness bound, not a corner).** y = 2 / 3 put
the median CARRY4 S0->CO3 arc at 0.84 / 1.20 ns (SLOW_MAX 0.49), CIN->CO3 at 0.19 / 0.27 ns (0.12), the F7 select
S0->OUT at 0.50 / 0.70 ns (0.30) and FF clock-to-Q at 0.51 / 0.71 ns (0.30) (ipow's xray.sdf). Every August build
returns every board vector right at both, both runs agreeing, no hang: collatz 8 / 8 and 8 / 8, collatz64 8 / 8 and
8 / 8, ipow 8 / 8 and 8 / 8, and gcd 10 / 10 at y 3.0 (x 0.211; 10 of its 24 board vectors, among them
(2^31-1, 2^31-2), whose first subtraction carries through all 32 bits). The first wrong answer or hang: ipow is still right at y 6.0 (bench at 25 MHz) and gives no answer at y 12.0 (the
bench's own logic is scaled too there); collatz, collatz64 and gcd were not taken past 3.0.
So the August builds carry their carries with a wide margin under their matched delays, and the board's right answers
bound y only far above the band: they do not narrow [0.20, 1.0] from either side. This does not carry over to the shrunk candidates, whose
weakest races close inside the band (formal C36-C38, audit T144).

**Redrawing the candidates "with CARRY / F7 where the fit puts them": the fit puts it nowhere.** No kernel's time
depends on y, and the August answers stay right far beyond the band, so the August data neither place y nor narrow
[0.20, 1.0]. The candidates' draws therefore stay as they are: CARRY4 / F7F8 / FF uniform over [0.20, 1.0] per draw
(bench_gate.sh draw:K; SLOW_MAX at `worst`) until BOARD-QUEUE item 36 (carry_ro_top, two routes, built and checked)
measures the band. No number is put in its place here. For the leads this means:
- Nothing is redrawn, so no pass fraction changes (item 35 128 / 128 on 32 routes; the collatz and ipow leads as
  reported).
- Their weakest races stay in the unmeasured band. Item 35's loop-entry race (ucmpi0 -> ucond_br2) keeps ~0.4-0.5 ns at
  y 0.2 and loses ~55-65 ps per 0.1 of y, reaching ~0 near 0.9 (formal C38, on formal's default arcs, ~20% fast); in
  research's model it keeps 60 ps at chains 0.20 / rest 0.31 / y 1.0 (audit T144). About one draw in eight has y above
  0.9 and passes on tens of ps or absorbed runts. Collatz x0.55 route 30 fails exactly its draws at y 0.75 and 0.91
  (farm shrink9); x0.70 passes 128 / 128. The ipow x0.55 routes keep >= 789 ps at y 1.0 in formal's simx (C40; default
  arcs, being redone with RC_TREE=1 per the C36-C47 caveat).
- So a pass fraction over uniform y says how often a build survives the band, not whether the board's own y lies in
  its safe part. If item 36 bounds y below ~0.6 (formal C38: one median SDF error of margin on item 35's race), item 35
  and the leads stand as reported; if it puts y near 1, item 35 and collatz x0.55 have no margin left, and formal C41's
  fix (UCMPI0 back to 10: entry race >= 916 ps and loop test >= 387 ps at y 1.0 on 3 routes, default arcs, no
  measured speed cost) or the longer sizes are the builds to send.

**xorshift: what can and cannot be compared.** The archived bitstream (604148b326ae, written 2026-08-24 14:42) is newer
than all 25 xorshift logs in research/board/aug/logs (match=NO), so no log is known to have measured it. Two corrections
to earlier readings of those logs:
- The 10 trip_N logs ran FCLK0 at **50 MHz**, not 100: xsdb_rounds_sweep.tcl writes its 4th argument (0x00101400) into
  FPGA0_CLK_CTRL and prints "FCLK0 nominal 50.0 MHz"; its "FCLK0 set (100 MHz nominal)" line is a fixed string. They are
  the 50 MHz section of cells/hw/trip_sweep_results.tsv, which measured the same build at 100 / 83.3 / 50 MHz: 49.66 /
  49.59 / 49.63 ns per round. So the trip logs give 49.6 ns per round, not ~25 (JOURNAL 2026-11-17 20:09), and the 15
  logs at 100 MHz, which only run (48, 18), read 93 cycles, as that sweep predicts (83 at 16 rounds + 2 x 4.97). The
  per-round times do not show two builds.
- The board measured more xorshift builds on 2026-08-24 than the logs show, as tables in cells/hw/ (FIXED N=200,
  100 MHz, seed 2463534242, rounds 0-256; ns per round = slope of latmin, rounds >= 8): xorshift_cost_results 49.60
  (committed 12:29), seed13_tightened 45.52 and seed11_untightened 96.99 (13:06), route1-3 (default path, rule E did
  not settle) 99.6 (14:22), and the two BD_SKIP_RULE_E=1 builds skipE1 / skipE2 49.99 / 49.98 (be314e8c1, committed
  14:47, five minutes after the archived .bit was written). The archived bit is most plausibly skipE2's (the last build,
  measured and committed right after it), but no md5 ties them.
- **Simulated** (research/data/bandfit/logs/xorshift_x0222_y02_cost.log): the archived bit, decoded (EQUIVALENT to its
  routed JSON), at x 0.222 (the mean of the five other kernels: out of sample for xorshift) and y 0.2, on that sweep's
  17 points at 100 MHz: 17 / 17 right, **49.71 ns per round** (49.718 from the picosecond monitor). Against the board
  tables: skipE2 49.98 (-0.5%; every point within -7 .. +1 counts), skipE1 49.99 (-0.6%), xorshift_cost_results 49.60
  (+0.2%; within +3 counts); seed13_tightened 45.52 (+9.2%, 107 counts at 256 rounds) and the untightened builds (97-100
  ns, half) are excluded.
- **What can be compared:** the archived bit behaves like the ~50 ns-per-round builds measured that day (skipE1 / E2,
  cost_results, the trip sweep's 49.7), and the model predicts them within 0.6% at the other kernels' x, the same
  accuracy as for the five kernels whose bitstream is certain. **What cannot:** which of those builds it is (they are
  0.8% apart, inside the model's own x spread), so xorshift gives no fitted x of its own, no new evidence on y, and its
  logs remain soft evidence; README's 47.66 ns per round matches none of the August tables.

**What this does not show.**
- x is fitted per kernel on its board data, so the "x" columns are in sample; only the "other four" column predicts.
  Five kernels, one board, one day, one route each (the routes the board ran; nothing to re-sample).
- Table A interpolates between the corners (latency linear in x); the direct runs check that on three kernels to
  within 0.4%. The board's numbers are latmin over 200 runs in 10 ns aclk cycles (slope quantisation ~0.1 ns per
  iteration); the simulation runs each vector twice.
- LUT and routing are not separated: every kernel and the rings have nearly the same LUT share of their delay
  (formal A14: 0.61-0.69), so no August measurement can tell the two bands apart.
- y: CARRY4, F7/F8 and FF are moved together, as the draws do; the August data cannot place any of them, singly or
  together. y > 1 extrapolates the prjxray band; it is not a corner and says nothing about the silicon at y > 1.
- The ring / kernel gap (0.29 vs 0.22) stays unexplained; formal A14's proposed check (a kernel and the rings in one
  board session, no rebuild) would settle whether it is the day or the builds.
- isprime was not run at any y; gcd's y runs use 10 of its 24 board vectors.
