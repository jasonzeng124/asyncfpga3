# T267: where the compiled simulator ("gen") can differ from vvp

I did this audit as a helper of the independent T267 auditor. The code under test is research/data/speed/gen/ at
origin/claude/research 29c8542ff9, copied to /tmp/bot/t267/gen/src. The md5 of each file matches the checkout: rt.c
7cfdea30, rt_ext.c 55f59f62, gen_sim.py 61d348c0, netparse.py 9792a887, bench.c dd8aed9d, ext.py 54562980.

The reference is /usr/bin/vvp (Icarus 12.0 stable), built the way build_ps.sh builds it:
`iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID tb_ps.v netlist_split.v prims.v ps7_bench.v [runt_mon.v]`.

I wrote my own comparison and did not reuse research's cmp_trace.py or its stage tests. It has three parts:
- **nettrace.vpi** (harness/nettrace.c): a VPI callback that logs every value change of every 1-bit net under
  tb_ps.dut, in the order vvp makes them.
- **rt_ft.c**: rt.c plus one `fprintf` in set_sig. It logs the same changes on the gen side.
- **cmp.py**: compares the two logs at three levels:
  - L1: the value at the end of each ps. This is the level research checks.
  - L2: every change inside a ps, per net, so zero-width glitches count.
  - L3: the global order of the changes inside a ps.

Each case is run three ways: vvp, gen in its default mode, and gen with `-faithful`. In the default comparison, the
ICBUF outputs that gen collapses are excluded (see D6).

## Divergences

| # | point | verdict | where in gen | evidence (cases/) | can a real route hit it? |
|---|---|---|---|---|---|
| D1 | zero-delay order at RAMB18 (clk vs addr/we/di/en/rst in one ps) | **DIFFERENT: values, run.log, and the gate verdict in some cases** | rt_ext.c:36-42 `ram_in` updates the class vector at once and queues the block; prims.v's `clk = CLKARDCLK ^ IS_..._INVERTED` is a deferred XOR functor in vvp, while `addr`/`we`/`din` are immediate concats | e2c_ram_order, e2e_ram_order_ctl (SETUP in vvp, HOLD in gen); e2f_ram_we_mem (vvp: no write, mem[0] stays 0, later reads give DO = 0; gen: poison, DO = x for good); e2g_ram_we_tsu0 / e2h_ram_we_thd0 (the RAMB18 line appears on one side only). fuzz with one RAM per netlist (450 netlists): 56 have a RAMB18 line difference, 8 of those also differ in values, and 9 have RAMB18 lines on one side only. Every value difference in the 1350 fuzz netlists is this mechanism (fuzzattr.py) | Needs a clk edge and a data pin change at the RAM in the same ps. On tm18 the margins are at least 959 ps (setup) and 5916 ps (hold) (ramscan.py). With TSU and THD both > 0, both engines print a RAMB18 line and gate_verdict fails the run either way, so only the log text and the later RAM data differ. The verdict flips only if TSU_x or THD_x = 0; every real RAM I saw has 197-737 ps |
| D2 | order of LUT / MUX / CARRY4 outputs inside one ps | **DIFFERENT: order (L3) and the order of RUNT lines in run.log** | rt.c:272-284 `lut_cp`, 363-370 `mux_cp`, 388- `c4_cp` evaluate the function and arm the 1 ps sampler at once. In vvp, FID_LUT6's `?:` tree is `.part`/MUXZ functors, each of which defers one ACTIVE event, so a sampler whose pin is near the leaf (A1) is armed before one near the root (A6) | e2_partdepth, e2b_partdepth_order (outputs swap order); e2d_runt_order (RUNT lines swapped in run.log). fuzz with a runt monitor: 10 of 450 netlists show only RUNT-line order. In seed 20280 the RUNT_MAXLINES cap (100) then keeps a different 100th line, so the content of run.log differs, not just its order | Yes for order: 77 ps steps on tm18 have cell outputs in a different order (realcmp). gate_verdict.py reads RUNTSUM / RUNTCLS / RUNTMON and keys by net, so the verdict does not change, but run.log is not byte-identical. With a runt monitor on tm18's 305 META outputs (R2) neither engine printed a RUNT line, and run.log was identical |
| D3 | `$finish` | **DIFFERENT: last ps of the traces** | rt.c:888 `if (finished) goto done` stops at once. vvp 12 still runs the rest of that ps's ACTIVE queue, and one of two #0 continuations (exp/fin3.v, exp/fin4.v, exp/outputs.txt) | smoke and every case: END-ONLY (fclk toggles at TEND in vvp only) | Every run, in the final ps of the net traces. run.log only if a RUNT / RAMB18 line falls in the $finish ps itself (runt_mon's report is at TEND-1, so not that one) |
| D4 | X/Z at start-up: unconnected inputs, undriven nets | **DIFFERENT: z in vvp, x in gen** | rt.c:735 `val[] = VX`; copies of unconnected pins stay VX (rt.c:773 MUX, 778 CARRY4, 784 FF, 803 LAT). The RAM does it vvp's way (rt_ext.c:29 gives z) | e5a_unconnected_pins: MUX D0, CARRY4 DI0/CIN, FF D, LAT D, and an undriven net; run.log `BENCHSUMMARY OP0 readback FAILED (zzzzzzzZ)` in vvp vs `(zzzzzzzX)` in gen | Not on tm18 or fibcall (scan.py: no unconnected data pins, no undriven read nets). Other X logic matches: e5b_x_logic differs only on its deliberately undriven net (this item) and at the end of the run (D3) |
| D5 | fanout order of a net's ICBUF threads | **DIFFERENT: order only** | gen_sim.py:475-490 FO_NET runs them in netlist order; vvp wakes them in reverse (LIFO links) | every -faithful case at L3; tm18: 4287 of the 4364 L3 steps involve only w-nets | Yes (order of w-net changes). I found no case where a value or log line depends on it |
| D6 | default (collapse) mode: ICBUF outputs read by a LUT/MUX/C4/LAT pin | **DIFFERENT: those nets are stale** | rt.c:572-600 `net_run` merges ICBUF and pin copy into one NBA, so the w-net keeps its t=0 value | all cases; tm18: 5124 of 7857 nets | Every route, for anyone reading those nets (VCD, -trace). Research's "every net identical" holds only for -faithful or with these nets excluded, and that is not stated |
| D7 | negative delay | DIFFERENT: gen runs time backwards, silently | rt.c:135-141 `sched(now + (uint64)d)`: the overflow minimum lies in the past | e7b_negative_delay (ICBUF D = -5: output at 995 after the 1000 edge; vvp never delivers it) | No: cells/gls/gen.py:722 / 818 bake `max(0, int(round(..)))` |
| D8 | port expression in parentheses `.A1((n3))` | DIFFERENT: the connection is dropped silently | netparse.py:43 `RX_PORT` `[^()]*` | refusals.py rf_paren_port: DIFF-L1 at 254 | No: gsplit / gen.py never write parentheses |
| D9 | source paths in run.log (`$finish called at`, `$readmemh` WARNING / ERROR) | DIFFERENT text unless configured | bench.c:8-9 and bench_dyn.c:9-10 hard-code BENCH_SRC / TB_SRC (env GENSIM_BENCH_SRC / GENSIM_TB_SRC override them); vvp prints the path given to iverilog | R3: `dynsil_ps7.v:308: $finish called at ...` in vvp vs `/tmp/.../dynsil_ps7.v:308: ...` in gen | Yes, whenever the paths differ. Cosmetic, but it breaks byte-for-byte log equality |

## Same as vvp (L1 and L2 identical; L3 differs only as in D2 / D5)

| point | where in gen | evidence |
|---|---|---|
| inertial vs transport, pulses shorter than or equal to a delay (ICBUF / LUT / MUX / CARRY4 / LAT / BUFG transport copies) | rt.c lut_step 309-360, nba() 142 | fuzz.py: 1350 random netlists (ICBUF / arc / TCKQ / BUFG delays of 0, 1, 2 ps, pulses down to 0-2 ps, loops, odd FCLK_PS): no VALUE difference outside D1 |
| DSP48E1 modpath (min over the latest-changed sources; an event sends the latest value) | rt_ext.c:278-289 | e8a_dsp_pulses, e8b_dsp_same_ps (50 / 30 / 1 ps pulses swallowed identically; A and B in one ps; a later input with a shorter path); tm18's 3 DSPs (ZMUX 0; ZMUX 5 with ACASC 1; ZMUX 1) |
| same-ps events on LUT / CARRY4 / FF / LAT inputs | samplers #1 (rt.c:265-271), FF token (rt.c:505-525), latch #1 (rt.c:527-545) | e3d_ff_same_step, fuzz |
| FF setup / hold aperture, MPW runt law, SR / CE / ASYNC | rt.c:401-525 | e3a (1950 draws), e3a2 (+META_SEED=7, TAU_FF, FFW), e3b / e3b2 (560 runt-clock draws, FF_MPW), e3c (313 draws) |
| META resolver (C-element runts, TLOOP, FB, O5/O6, META_X / INIT / OFF / BREAK / FOLD) | rt.c:309-360, FID_RESOLVE port | e4a-e4e (660 + 375 draws); META fuzz (600 + 450 netlists with C-elements and random META_* / FF_* plusargs) |
| `$dist_normal` / seeds | rt.c:193-225 (port of vpi/sys_random.c), seeds rt.c:765, 792 | every draw above lands at the same ps with the same value |
| delay rounding / clipping: LUT pin d = T + level skew - 1 clipped at 0 (both sides use truncating integer division), MUX / LAT T-1 clipped, FF LQ = TCKQ-1 | rt.c:755-762, 773, 799, 804 | fuzz with arcs 0 / 1 / 2 and `+FID_LEVEL_PS` in {-100, -7, -4, -3, -1, 1, 2, 3, 5, 7, 40, 100} |
| delays at and above the 2^16 ps wheel (overflow list, migration order) | rt.c:105-141, 857-868, 891-905 | e7a_big_delays (65535 / 65536 / 65537 / 131071 / 131072 / 200003, arcs 70000 / 65536, TCKQ 66000, two NBAs for one far ps, one from the overflow list) |
| time 0 (initial blocks, constants, INIT, LUTs constant over x pins) | rt.c:831-854, t0_sample 602-624 | e6a_time0; every case's L1 at t = 0 |
| X propagation through logic | rt.c Kleene helpers 40-60 | e5b_x_logic |
| bench, odd FCLK_PS, PSTEP | bench.c | fuzz (odd FCLK_PS); tm18 run.log identical (R1, R2) |
| rise / fall | n/a: the FID models have one delay per arc, and so does gen | NOT TESTABLE (no such distinction exists) |

## Negative controls

Research's uncaught control NC_SAMP_INACT (rt.c:265-271 puts FID_SAMPLE's #1 wake in INACTIVE):
- **e9b_nc_samp_mux** (a MUX and a TCKQ-1 latch change in the same ps). vvp and gen agree: default END-ONLY,
  run.log identical. NC_SAMP_INACT against vvp and against gen itself: DIFF-L3 at t=525, and run.log DIFF because the
  RUNT lines change order. L1 and L2 are identical, so research's end-of-step level cannot see it. My L3 / log levels
  catch it.
- **e9_nc_samp** (a LUT plus a latch): not separated.
- **e2b, e3a, e3c, e4a, e6a**: NC_SAMP_INACT identical to gen.
- **Real routes R1, R2 and R3**: NC_SAMP_INACT gives traces identical to gen at all three levels, and the same
  run.log. Nothing on those routes puts a sampler wake and another #1 thread in the same ps.

NC_T0COLLAPSE is caught at L1 in default mode: e6a at t=100 and e9 at t=525, both against vvp and against gen.
-faithful is unaffected, as expected. Full table: nc_results.json.

## Real routes

- **R1, test_memory_18 s1 ke** (valslow helper's netlist_split.v: 7857 nets, 839 LUTs, 305 of them META, 81 FFs,
  4 RAMs, 3 DSPs, 9 CARRY4s; gate plusargs, 2 batches, 6.97 us):
  - run.log is identical.
  - Default: L1 0 and L2 0 of 2733 nets; L3 1275 of 18948 steps.
  - -faithful: L1 0 and L2 0 of 7857 nets; L3 4364 of 42858 steps, of which 4287 involve only w-nets and 77 involve
    cell outputs.
  - Results: real/tm18_realcmp.json.
- **R2**: R1 plus runt_mon.v (gen_runt_mon.py's template) on its 305 META outputs, run with (A) the gate's plusargs
  and RUNT_T*, and (B) FCLK_PS 11999, PSTEP 37, FID_LEVEL_PS 3, META_SEED 7.
  - run.log identical in A and B; no RUNT lines.
  - L1 0 and L2 0; L3 1275 of 18948 (A) and 1332 of 18849 (B) steps.
  - NC_SAMP_INACT is identical to gen at all levels.
  - The real flow's runt_mon.v could not be regenerated: gen_runt_mon.py needs the *_kernel_bench.v beside the routed
    JSON, which the valslow copy lacks.
- **R3, Dynamatic fibcall s1** (bar helper's netlist_baked.v, GENSIM_HOST=dyn38 with the pinned dynsil_ps7.v /
  dyn38_mem.v, 17175 nets, 13 calls; FCLK_PS 12000 and 7000):
  - DYNRES / DYNSUMMARY lines identical (fibcall has no arrays, so MEMOUT is empty on both sides). The only
    run.log difference is D9.
  - Default: L1 0 and L2 0 of 6901 nets; L3 14058 of 135960 steps (12000) and 14718 of 139939 (7000).
  - -faithful (all 17175 nets): L1 0, L2 0; L3 19687 of 224240 (12000) and 20368 of 228325 (7000).
  - NC_SAMP_INACT is identical to gen.
- Files: real/summary.txt, real/tm18_realcmp.json, real/*_run.sh.

## Features gen refuses (refusals.py)

**Loud** (exit 1 and a message, and build.sh runs under `set -eu`):
- unknown cell type, unknown LUT parameter, OUSE 0, INIT with x (ValueError)
- more than one BUFGCTRL / PS7, a plain `assign`
- a real or x delay (ValueError; vvp would round)
- a w-net read by 2 pins, META without its FB pin, FF TCKI/TDI/TCEI/TSRI/TMPW
- RAM PORTB = 1, a DSP configuration outside DSP_STRUCT_OK, a DSP operand tied off or not on its own ICBUF
- mon_gen.v / bundle_mon.v beside the netlist, a runt_mon.v whose template differs

**Silent:**
- BUFGCTRL I1/S0/CE0 connected: SAME, because the model reads only I0.
- A pin on a net that is not an ICBUF output: SAME.
- D8 (parentheses).
- `+META_VERBOSE`: only a stderr note; vvp's lines are not produced.
- Anything other than the `-DGLS_FID -DGLS_TRANSPORT_IC` model: gen has no way to know how vvp was built.
- Monitors are detected only by file name beside the netlist.
- BENCH_SRC / TB_SRC paths (D9).

## Files

- harness/: tgen.py (netlist writer + runner), nettrace.c, rt_ft.c, cmp.py, exps.py (the cases), nc.py, fuzz.py,
  fuzzattr.py, refusals.py, realcmp.py, ramscan.py, scan.py, collect.py.
- cases/NAME/: netlist_split.v, runt_mon.v, result.json, and v/g/gf logs and traces (traces when < 40 KB).
- results.tsv: one row per case.
- fuzz/: the summaries.
- NOTES.md: the running log.
