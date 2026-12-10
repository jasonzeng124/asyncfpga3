# research/tools/bp: the back-pressure check (a slow consumer at the kernel's output, in the GLS only)

## Why

The suite's bench is a fast consumer by construction. gen_bench.py drives the kernel's output acknowledge as
`o_ack_pl = (bench_busy ? bench_o_ack : ctrl_o_ack) & o_req_pl`: it falls the moment the kernel's request does, and the
FSM issues the next call only after that. So no call ever finds its output link still held by the consumer, on the
board or in any GLS. A slow consumer is legal four-phase (it may lower its acknowledge whenever it likes), and it is
the condition under which fold64 s2's C-element return fires (research/data/ceret/fold64_bp/README.md: a 1671 ps
pulse on o_req against its 2069 ps self-loop; the token is lost). The C-element return gate (ceret_gate.py) times that
one hazard class statically. This check drives the condition itself, so it covers whatever else a held output exposes.

## What it does

- `gen_bp_force.py ROUTED_JSON NETS_MAP OUT.v` is a PS_MON_GEN generator (cells/gls/ps/build_ps.sh). The module it
  writes forces the kernel's output-acknowledge net high when it rises. The FSM is untouched: it sees o_req fall,
  drops bench_o_ack and issues the next call as usual. The force is released `+BP_HOLD` ps (default 4 us) after the
  kernel accepts the next call (its input acknowledge rises), by which time that call's result is waiting in the
  output link. No bit of the route changes.
- **The acknowledge net is found by structure, not by name:** it is the one LUT that reads both bench_o_ack and
  ctrl_o_ack and drives only kernel cells (bridge_i.udut.*). nextpnr keeps one name per net, so it may carry the
  kernel's name (fold64 s2: bridge_i.udut.n126_ack) rather than bridge_i.o_ack_pl.
- Printed in run.log:
  - BPREL: the first 20 releases.
  - BPSUMMARY at every batch end: held / released / waited / late. "waited" counts releases after which o_req rose
    within 20 ns, i.e. the call WAS back-pressured; "late" counts calls still running at the release (raise BP_HOLD).
  - +BP_OFF=1: no forcing, only BPRA lines (the request-to-acknowledge time of the first 40 calls).
  - +BP_TRACE=N with BP_TRACE_NETS=net,cell,... at generation: every edge of the traced nets in the N-th hold window.
- The verdict is bench_gate.sh's own: values, both runs equal, and no hold_fallback. A token lost under back-pressure
  shows up as a hold_fallback (the bench caught an o_req edge but never a level) or as a wrong value.
- `bpcheck.sh LIST WID OUTDIR` is research/tools/corner/splitcorner.sh with this generator: the same rebuild (needs
  TC=npnr_a18 and BQ_FASM_REPORT=1 for a placeholder FASM), the same vectors, C oracle and runt monitor. Rows go to
  OUTDIR/rows_WID.tsv.

## Use the points where the bench harness meets its clock: SC_POINTS="fast:0.046:0.0 mid:0.29:0.29"

splitcorner's slow point (x 1.0: every arc at SLOW_MAX) is outside the bench harness's own timing. On ipow s1,
gsplit's check reports 27 harness flops failing setup at the 12 ns bench clock (worst -1330 ps). gsplit keeps those
flops at gate level, but its cycle-level model still diverges from the whole netlist there:

| ipow s1, no forcing (+BP_OFF=1) | request -> acknowledge, ns (min / median / max, 34 calls) | BENCHRES lines differing |
|---|---|---|
| x 1.0, gsplit | 1.4 / 1.4 / 52.1 | 16 of 17 (cycles 34 vs 36 per batch; latmin / latmax and values equal) |
| x 1.0, whole netlist | 29.2 / 34.0 / 52.1 | - |
| x 0.29, gsplit = whole | 27.4 / 31.0 / 48.8 | 0 |
| x 0.046, gsplit = whole | 27.4 / 28.5 / 40.4 | 0 |

So at x 1.0 under gsplit, bench_o_ack is already high when the request arrives, and the kernel is acknowledged 1.4 ns
after it. With the output held, that made ipow s1 FAIL 9/17 (hold_fallback) at x 1.0 under gsplit, and PASS 17/17 in
the whole netlist with the same forcing, at the same point. At 0.29 and 0.046, where the harness meets timing,
the two agree exactly. The check therefore judges at those two points.

## First results (2026-12-10, v26 specs, npnr_a18 8eb763d9512916cd)

| route | fast | mid (0.29) | releases with the result waiting |
|---|---|---|---|
| fold64 s2 (seed 2002, C-element return -398 ps) | FAIL 0/10 hold_fallback | FAIL 0/10 hold_fallback | 10/10, 10/10 |
| fold64 s4 (seed 2004, +67 ps) | PASS 10/10 | PASS 10/10 | 19/19, 19/19 |
| ipow s1 | PASS 17/17 | PASS 17/17 | 33/33, 33/33 |

fold64 s2 is the negative control: the check fails it, and the runt monitor's 150 / 500 / 1000 ps thresholds do not.
