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
  writes forces the kernel's output-acknowledge net high when it rises, and releases it `+BP_HOLD` ps (default 4 us)
  later: a fixed hold, which nothing in the kernel or the bench can postpone. The FSM is untouched: it sees o_req fall,
  drops bench_o_ack and requests the next call; a kernel that can take that call while its output is held does, and a
  call shorter than the hold has its result waiting at the release. No bit of the route changes.
- **The acknowledge net is found by structure, not by name:** the one LUT that reads both bench_o_ack and ctrl_o_ack and
  drives only kernel-side cells (bridge_i.udut.*, and a void kernel's bench completion join / end_hold link). nextpnr keeps
  one name per net, so it may carry the kernel's name (fold64 s2: bridge_i.udut.n126_ack). o_req is the D of the FSM's
  o_req synchroniser when nextpnr renamed it (fill: bridge_i.a_end_req); i_req is req_core's flop (its Q is named
  bridge_i.p_end_req on every route checked).
- **A bench limit, handled:** gen_bench.py's FSM requests the next call a fixed run_gap (15 clocks) after the output's
  return to zero, without waiting for i_ack to fall; req_core's asynchronous clear (i_ack) then drops the request and the
  batch HANGs. It happens only to a kernel whose input acknowledge returns to zero after its output's (fill: its start
  fork waits on the memory controller's start link, whose acknowledge is the end join's), and only under a hold: on the
  board the bench is a fast consumer. The module counts these (BPLOST lines, lost=) and, by default (+BP_REISSUE=1),
  re-raises req_core once i_ack has fallen, until the kernel acknowledges: what a bench that waits would do.
- Printed in run.log: BPREL (the first 20 releases), BPLOST, and BPSUMMARY at every batch end: held / released /
  waited / late / lost / reissued. "waited" counts releases after which o_req rose within 20 ns (the call WAS
  back-pressured: its result was waiting); "late" counts calls still running at the release (a void kernel's or fill's
  next call cannot start before it, so all of theirs are late). +BP_OFF=1: no forcing, only BPRA lines (request to
  acknowledge time, first 40 calls). +BP_TRACE=N with BP_TRACE_NETS=net,cell,... at generation: every edge of the traced
  nets from the N-th hold to +BP_TRACE_PS after its release.
- The verdict is bench_gate.sh's own: values, both runs equal, and no hold_fallback. A token lost under back-pressure
  shows up as a hold_fallback (the bench caught an o_req edge but never a level), a wrong value or a HANG.
- `bpcheck.sh LIST WID OUTDIR` is research/tools/corner/splitcorner.sh with this generator: the same rebuild (needs
  TC=npnr_a18 and BQ_FASM_REPORT=1 for a placeholder FASM), the same vectors, C oracle and runt monitor. Rows go to
  OUTDIR/rows_WID.tsv, each route and point's last BPSUMMARY to OUTDIR/bp_WID.tsv.
- Two earlier release rules deadlocked, each on an event that itself waited for the release (kept as +BP_REL=2 / 1 for
  comparison only): 4 us after the next call is ACCEPTED (every void kernel: its completion is the start token passed
  through), and 4 us after the next call is REQUESTED (fill: the bench had requested before the hold began, then waited
  for i_ack to fall, which waited for the release).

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

## The suite: bp_v26s1, flow v26's 36 seed-1 routes (2026-12-11, farm + local; data in research/data/bp/)

**36 / 36 PASS at fast and at mid** (fixed 4 us hold, reissue on; npnr_a18 8eb763d9512916cd; each route rebuilt to its
spec's sdf), runts 0/0/0 on all 72 points, EQUIVALENT. dot2 s1's mid point is a local rerun (the farm task wrote no output
for it). fold64 s1 (seed 2001, C-element return gate value -43 ps) passes; fold64 s2, the control, is not in the list (v26
ships seed 1). The bench dropped a request only on fill s1 (2, reissued).

**What it exercised:** 841 of 1098 releases had the next call's result already waiting (22 routes). On the other 13 (fir,
if_convert, iir, image_resize, loop_path, mul_example, nested_loop, share_test_1, share_test_2, single_loop, sumi3_mem,
vector_rescale, while_loop_3), none did, at 4 us or at 3 x the route's longest call (12.9 .. 134 us,
v26s1_longhold_*.tsv; all PASS). Their BENCHRES say why: in every 2-call batch the 2nd call's latency is its usual latency
plus the hold, less ~24 cycles (fir 863 -> 5483 cycles with a 4644-cycle hold; while_loop_3 8 -> 1058 with 1074). The
call is requested and accepted during the hold but does its work only after the release: a held output blocks the next
call (these kernels are not pipelined across calls), so nothing can pile up against it. The check says no more for them
than "a held output does no harm".

**Not covered:** seeds 2-4; the slow point (x 1.0: the harness misses its own clock, see above; a slow-point verdict needs
research/tools/corner/whole_rejudge.sh); twoloops s1 and video_filter s1 (not finished by suite_v26b when filed).

**The routes v26 ships with a negative C-element return** (v26_cmp.py (3): the gate refused every build and the last
was kept): fold64 s1 (-43 ps), s2 (-1100), s3 (-716), s4 (-278), lfsrfind s4 (-30). Under the 4 us hold, fast + mid:
**only fold64 s2 FAILS** (the control above); fold64 s1 (suite row), s3, s4 and lfsrfind s4 PASS 10/10 at both
(research/data/bp/v26_neg_rows.tsv). A negative gate value is necessary for this hazard, not sufficient: the gate
over-refuses here, and fold64 s2 is a shipped route that loses a token under a slow consumer (it is correct on the
suite bench and the board, whose consumer is fast).

## Results (2026-12-10/11, v26 specs, npnr_a18 8eb763d9512916cd, fixed 4 us hold, reissue on)

| route | fast (x 0.046) | mid (x 0.29) | waited / released (fast, mid) | lost / reissued |
|---|---|---|---|---|
| fold64 s2 (seed 2002, C-element return -398 ps): the negative control | FAIL 0/10 hold_fallback | FAIL 1/10 hold_fallback | 10/10, 9/10 | 0 |
| fold64 s4 (seed 2004) | PASS 10/10 | PASS 10/10 | 18/19, 17/19 | 0 |
| ipow s1 | PASS 17/17 | PASS 17/17 | 33/33, 33/33 | 0 |
| memsum s1 | PASS 5/5 | PASS 5/5 | 5/9, 5/9 | 0 |
| while_loop_3 s1 (void) | PASS 7/7 | PASS 7/7 | 0/13, 0/13 (each next call waits for the release) | 0 |
| fill s1 | PASS 5/5 | PASS 5/5 | 1/9, 0/9 (likewise) | 2 / 2 |

fill s1 with +BP_REISSUE=0: FAIL 3/5 at both points, batches 3 (n=1) and 4 (n=0) HANG on the dropped request; the other
rows are the same with or without reissue (nothing was lost). Runts 0/0/0 on every point. The runt monitor's
thresholds do not catch fold64 s2; this check does.

The first results below were taken with the first release rule (4 us after the next call was accepted).

## First results (2026-12-10, release 4 us after the next call was accepted; superseded)

| route | fast | mid (0.29) | releases with the result waiting |
|---|---|---|---|
| fold64 s2 (seed 2002, C-element return -398 ps) | FAIL 0/10 hold_fallback | FAIL 0/10 hold_fallback | 10/10, 10/10 |
| fold64 s4 (seed 2004, +67 ps) | PASS 10/10 | PASS 10/10 | 19/19, 19/19 |
| ipow s1 | PASS 17/17 | PASS 17/17 | 33/33, 33/33 |

fold64 s2 is the negative control: the check fails it, and the runt monitor's 150 / 500 / 1000 ps thresholds do not.

## Flow v27's fold64 s2 (2026-12-11, local): the negative control's kernel and seed, on the split link C-element

bpcheck.sh on research/data/bp/v27_fold64_s2.spec (flow v27, bd_c2n_split; C-element return gate ok on the first build,
+211 ps guarded), the same 4 us hold, fast + mid: **PASS 10/10 at both**, held 20 / released 19 / waited 18 / lost 0, runts
0/0/0 (research/data/bp/v27_fold64_s2_{rows,bp}.tsv). v26's route at this seed FAILED 0/10 at both (above).
Note: bpcheck.sh / splitcorner.sh read a spec's path relative to the repo; an absolute LIST entry gives "sed: can't read"
lines and an empty bp_WID.tsv (the rows and each point's run.log BPSUMMARY are still written).

