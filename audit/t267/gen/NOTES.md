# T267 gen audit -- working notes (helper of the independent auditor)

Under test: research/data/speed/gen/ at origin/claude/research 29c8542ff9 (copied to /tmp/bot/t267/gen/src, md5 in
README). vvp side: /usr/bin/vvp + /usr/bin/iverilog, Icarus 12.0 (stable) -- the flow's (bench_gate.sh calls `vvp`
from PATH). Models: cells/gls/prims.v + fid_core.vh, cells/gls/ps/ps7_bench.v + tb_ps.v, built with
`iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID` exactly as build_ps.sh does.

## 02:13 UTC start
- Read README (stages 1-3), gen_sim.py, netparse.py, rt.c, rt_ext.c (RAM/rmon part), bench.c, ext.py, prims.v
  (fid models), fid_core.vh, ps7_bench.v, tb_ps.v, build_ps.sh, gsplit.py emission format.
- Plan: own harness = netlist writer (netlist_split.v format, tiny gsplit model) + VPI value-change tracer on every
  tb_ps.dut net (every change, in vvp's order, incl. zero-width glitches) + the same in a copy of rt.c (one fprintf in
  set_sig) + own comparator at 3 levels: L1 end-of-step values (research's level), L2 per-net full intra-step
  sequence, L3 global intra-step order.

## 02:19 harness up (harness/: tgen.py netlist writer + runner, nettrace.c VPI tracer, rt_ft.c, cmp.py)
- Each case: vvp trace (VPI), gen default trace (collapsed w-nets excluded: the default mode never writes an ICBUF
  output read by a LUT/MUX/CARRY4/LAT pin after t=0 -- those nets keep their t=0 value in gen), gen -faithful trace
  (all nets), and the run.log lines.
- FINDING F1 (end of run): vvp 12 does NOT stop at $finish: the rest of that time step's ACTIVE queue still runs
  (exp/fin3.v, fin4.v: threads already queued at the $finish time run after "$finish called"; their #0 / NBA
  continuations do not). gen stops at once (rt.c:888 `if (finished) goto done`). Smoke case: vvp toggles fclk at
  t=TEND after tb_ps's $finish, gen does not -> net traces differ in the final step only.
- OBS: default mode leaves collapsed w-nets stale (README's "every top-level net identical" must have been -faithful,
  or excluded those nets; not stated).

## 02:23 intra-step order (L3) -- FINDINGS F2, F3 (run.log differs)
- vvp defers continuous-assign functors: `.part` (bit/part selects), boolean `.functor XOR/OR/AND`, MUXZ each push an
  ACTIVE event (exp/defer.v: an XOR of a pin changes AFTER a concat of a pin assigned later in the same NBA batch).
  gen evaluates every LUT / MUX / CARRY4 function and every RAM class at once (rt.c lut_cp:280, mux_cp:369,
  c4_cp:394, rt_ext.c ram_in:36) and arms the 1 ps sampler at once.
- F2: two LUTs whose pin copies land in one NBA batch: vvp arms the sampler of the LUT whose changed pin is nearer the
  leaf (A1: 0 deferred levels; A6: ~10) first; gen arms in NBA order. Their outputs then change in the opposite order
  in the same ps (cases e2_partdepth, e2b). End-of-step values are equal; the order is visible to order-sensitive
  readers: case e2d_runt_order -> the runt monitor's RUNT lines print in swapped order (run.log differs);
  case e2c_ram_order -> RAMB18 prints SETUP VIOLATION (vvp) vs HOLD VIOLATION (gen).
- F3: RAMB18's `wire clk = CLKARDCLK ^ IS_CLKARDCLK_INVERTED` (also en, rst) is a deferred XOR functor in vvp; addr /
  din / we are immediate concats. CLK and ADDR4 pins changing in one NBA batch, CLK's NBA first: vvp runs the addr
  block first -> SETUP VIOLATION; gen runs ram_clk first -> HOLD VIOLATION (case e2e_ram_order_ctl, where the two
  nets change in the SAME order on both sides: pure RAM-model divergence).
- Also seen in -faithful traces: vvp wakes the ICBUF threads of one net in REVERSE netlist order (LIFO fanout links);
  gen's FO_NET runs them in netlist order (gen_sim.py:483-488, rt.c net_run). Order-only on its own.

## 02:30 negative control NC_SAMP_INACT caught (case e9b_nc_samp_mux)
- e9_nc_samp (LUT + latch) did not separate NC from gen (the latch's copy NBA came first anyway). e9b: a MUX (its
  FID_SAMPLE drives OUT directly) and a latch (TCKQ 1, SR copy one NBA round later) change in the same ps.
  vvp and gen: MUX output first (n15 then n23 at 525); NC_SAMP_INACT: latch first.  vvp vs gen: default END-ONLY,
  faithful only the known ICBUF fanout order (L3 at 1300), run.log same.  NC_SAMP_INACT vs vvp and vs gen itself:
  DIFF-L3 at t=525 and run.log DIFF (the runt monitor's RUNT lines for n15 / n23 change order).  L1 and L2 identical:
  research's end-of-step level cannot see it; my L3 / log level does.

## 02:35 real route: test_memory_18 s1 (valslow helper's netlist_split.v, 7857 nets, 2 batches, 6.97 us)
- run.log identical (BENCHRES x2, BENCHSUMMARY, $finish line).
- harness/realcmp.py (n* and w* nets): default (2733 nets after excluding 5124 collapsed w-nets) L1 0 nets, L2 0 nets
  differ; L3 order differs in 1275 of 18948 steps (first t=1061). -faithful (all 7857 nets) L1 0, L2 0, L3 4364 of
  42858 steps.  The real route hits the intra-step order differences (F2 LUT-output order, e.g. n5705/n3748/n3351 at
  1134; ICBUF fanout order on w-nets) but no value differs; no RAMB18 / RUNT line on this run.

## 02:45 F3 has a lasting VALUE consequence (case e2f_ram_we_mem)
- rt_ext.c ram_in (36-42) updates the class vector at once and queues the always-block thread; vvp's clk is a deferred
  XOR functor.  RAMB18 CLK rises and all WEA fall in the same ps (CLK's pin NBA first):
  vvp: we block first -> "RAMB18 SETUP VIOLATION ... WE at 1351", may_wr = 0 -> no write, no poison; mem[0] stays 0.
  gen: clk thread first, sees we = 0000 already -> clean read; then the we thread -> "RAMB18 HOLD VIOLATION ... WE",
  poison(e_a) -> mem[0] = x.  Later clean reads (f-fall edges): DOADO0..3 = 0 in vvp at 2851, 4851, ...; stay x in
  gen.  L1 DIFF on 4 DO nets (5 nets), run.log DIFF (6 SETUP vs 6 HOLD lines).
- Gate impact: gate_verdict.py counts every "RAMB18 " line (ramev) and fails every batch of such a run on both sides,
  so the verdict is the same; the log bytes and the RAM data after the event are not.

## 02:50 more cases
- NC_SAMP_INACT on the real route (tm18): identical to gen at L1/L2/L3 and run.log (default and -faithful) -- nothing
  on that route puts a FID_SAMPLE wake and another #1 thread in the same ps.  So the control is only visible on a
  constructed netlist (e9b), at L3 / RUNT-line order.
- ramscan.py on tm18: RAM clk-to-data margins >= 959 ps setup, >= 5916 ps hold: F3 (0 ps coincidence) not hit there.
- e7a_big_delays (ICBUF 65535..200003, LUT arc 70000, MUX arc 65536, TCKQ 66000, latch 65537, same far ps from the
  overflow list and directly): SAME (default), faithful only fanout order.
- e7b_negative_delay: ICBUF D = -5 -> gen schedules at now + (uint64)-5, the overflow minimum is in the past and time
  runs BACKWARDS (n8 changes at 995 after the 1000 edge); vvp never delivers it.  Silent.  Unreachable from the flow:
  cells/gls/gen.py:722 and :818 bake max(0, int(round(..))).
- e7c_real_delay: D = 100.5 -> gen_sim.py ValueError (loud); vvp rounds.  Unreachable (gen.py bakes integers).
- e8a/e8b DSP48E1 (P = A*B, tm18's parameters, 50 / 30 / 1 ps pulses on A / B, A and B in the same ps, B 50 ps after
  A with the shorter path): SAME at L1/L2 (both swallow pulses narrower than the modpath, as the "latest value" law
  says); L3 only the ICBUF fanout / t=20 constant order.
- refusals.py: loud (exit 1 + message) for unknown cell, unknown LUT param, OUSE 0, INIT with x, two BUFGCTRL, plain
  assign, real / x delay, w-net read by 2 pins, META without FB, FF TCKI, RAM PORTB, mon_gen.v beside the netlist,
  runt_mon.v template changed.  Silent: BUFGCTRL I1/S0/CE0 connected (SAME: the model reads I0 only); a pin on a
  non-ICBUF net (SAME); a port expression in parentheses `.A1((n3))` -> netparse RX_PORT drops the connection, gen
  builds with A1 unconnected, vvp has it connected -> DIFF-L1 at 254 (unreachable: gsplit/gen.py never write parens).
- fuzz.py: 300 random netlists (LUT O6/O5, MUX, CARRY4, FF, LAT, loops, 0/1/2 ps delays, odd FCLK_PS): 0 VALUE,
  0 LOG differences; 299 with L3 order differences only.

## 02:50 F3b: the RAM order difference can ADD or REMOVE a "RAMB18 " line (verdict-relevant)
- Found by fuzz seed 20002 (FUZZ_RAM): CLK and WEA0 rise in the same ps (5004), TSU_WE 0, THD_WE 50: gen prints
  "RAMB18 HOLD VIOLATION ... WE at 5004", vvp prints nothing (vvp runs the we block first, its hold check compares with
  the previous edge, and the clk block's setup check is off with TSU 0).  Values equal in that seed.
- Minimal: e2g_ram_we_tsu0 (TSU_WE 0, THD_WE 20): vvp no RAMB18 line + clean reads (DO 0); gen 6 HOLD lines + DO x.
  e2h_ram_we_thd0 (TSU_WE 20, THD_WE 0): vvp 6 SETUP lines; gen none.  gate_verdict.py:25-26 + :55 fails every batch
  of a run with any "RAMB18 " line -> the verdict differs between the engines in both cases.
- Reach: needs TSU_x or THD_x = 0 on a RAM and a 0 ps clk/data coincidence.  tm18's RAMs: all TSU/THD 197..737 ps,
  margins on the run >= 959 ps.  With both > 0 (every real RAM seen) the verdict is the same (both print a line).

## 02:55 fuzz totals, R2, R3
- fuzz: 300 (base) + 600 (META LUTs, model plusargs) + 450 (+ one RAM, + runt monitor) = 1350 netlists.  Every value
  difference (8) and every RAMB18 log difference (56; 9 of them one-sided = verdict-relevant) is D1 (F3).  RUNT-line
  order (F2): 10; seed 20280: the RUNT_MAXLINES cap then keeps a different 100th line (content differs).  Nothing else.
- R2 (tm18 + runt_mon.v on its 305 META outputs, gate plusargs and an odd-FCLK/PSTEP/FID_LEVEL/META_SEED set): logs
  identical, no RUNT line, L1/L2 0, NC_SAMP_INACT identical to gen.
- R3 (Dynamatic fibcall s1, dyn38 host, 17175 nets, FCLK 12000 and 7000): DYNRES/DYNSUMMARY identical (MEMOUT empty: no arrays); L1/L2
  0 (default and faithful); only run.log difference is the source path in the `$finish called` line (bench_dyn.c:9-10
  hard-coded BENCH_SRC vs the path given to iverilog: D9).
- negative controls re-run on 7 cases (nc_results.json): NC_SAMP_INACT separated only on e9b (L3 + RUNT-line order).
