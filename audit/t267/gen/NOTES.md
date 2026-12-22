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
