# Helper pipe, phase 1: census, interface design (PROGRAM 5 item 11), 2026-12-23

Owner: "also surely some of our kernels are pipelineable, at least the non looped ones".  Three asks: (1) bench and
kernel interface take the next call as soon as the input stage is free, both sides; (2) straight-line kernels as a
pipeline, one token per stage; (3) loops: which could hold more than one iteration in flight, against Dynamatic's II.

Data: `data/census.tsv` (structure, one row per kernel), `data/census_gain.tsv` (predicted gains), `data/kwsum*.tsv` (per
kernel GLS kernel windows of the shipped routes, kwin_ship / kwin_ship_r30, meas corner, npnr_a18 8eb763d9512916cd),
`data/ovl_preroute.txt` + `data/ovl_straight_pipe_preroute.txt` (pre-route overlap sims), `data/dyn_b2b.txt` (Dynamatic
back to back, its own cycle model).  Scripts in `scripts/`.

## 1. Census (37 headline + 21 validation + 12 suite loop-free)

Class from the C loop tree (census.py's parser over kernels/, research/data/suite/dynsrc/, Dynamatic's integration-test),
checked against the handshake MLIR (SCCs of bdc's node graph, memory controllers cut out).

| set | straight | loop | seq of loops | nested | no fixture / not parsed |
|---|---|---|---|---|---|
| headline (37) | **0** | 30 | 3 (binary_search, share_test_1, twoloops) | 4 (branchloop+cond, image_resize, nested_loop, video_filter) | - |
| validation (21) | 1 (external_integration: no fixture, frontend refuses) | 13 (bit_count +cond) | - | 7 (matrix, edn_fir, ns_search, countnegative, expint+cond, matvec, test_constant_array) | complexdiv no fixture; test_constant_array bdc ParseError; matvec MemError |
| suite loop-free | straight, cmpchain, divmodu, divmods, test_loop_free, test_int16, test_divui, unused_arg, test_bool_array | | | | |

**No headline kernel is straight-line.**  The owner's "non looped ones" exist only in the suite (9 kernels) and as
external_integration in validation.  So ask (2) can move no headline number; ask (3) and the per-call overlap of ask (1)
are what can.

### Straight-line: tokens the emitted circuit holds today
Pre-route (overlap_sim.py: bdc's own emission, bd_prims_sim arcs, placeholder delays; the same module driven by a fast
four-phase environment in today's order (SEQ) and with every argument re-offered as soon as its channel returned to zero
(PIPE); every result checked in order against the C):  straight 1.000, cmpchain 1.000, divmodu 1.000, divmods 1.029,
test_loop_free 1.000.  **Today's loop-free circuits hold exactly one call**: an argument enters an input link, the one
fused region (or a few) runs, and the input link is not released until the region's output has been taken -- the short
path of an argument used early and late (and the absence of any output stage) couples the whole circuit into one stage.
Dynamatic (its own on-merges buffering, its cycle model): straight 12 cycles for 12 calls back to back = 1 call/cycle
(combinational, the whole function in one clock), cmpchain the same, divmodu 800 cycles both orders (its divider is not
pipelined across calls by on-merges).  So on Dynamatic's side a straight-line kernel is already one call per cycle
(its clock period is the whole datapath), and ours is one call per datapath + handshake.

### Loops: what overlapped calls do today
Both sides DEADLOCK when the next call is admitted before the last one finished:
ours (pre-route, overlap_sim PIPE): countloop, ipow, fibcall, usqrt, bit_count all WEDGE (the second call's arguments
enter the loop header's arbitrated merge while the first call's tokens circulate; tokens of two calls meet at a join and
nothing completes).  Dynamatic (dyn_b2b.py PIPE): ipow, fibcall, twoloops, countloop, memsum, dot2 HANG.  SEQ passes on
both.  So ask (1) for a loop kernel needs an ADMISSION rule in the kernel (one call inside a loop at a time, or a
deterministic loop header: a mux selected by the loop test with an init token, PROGRAM 5 item 10's lead), not just a
bench change.  Branch joins (arbitrated merges outside loop headers: amerge column) need the same.

### Loops: more than one iteration in flight
Every ring in the emitted circuits already has bdc's floor of three storage stages (ring_min = 3 everywhere: one token
per ring).  A second iteration in flight needs work OFF the recurrences that can run skewed against them, with storage on
the feed-forward paths between rings.  census_gain.tsv `multi_iter`:
- YES (loads / multiplies / stores off the recurrences): the memory kernels: dot2, fir, gather, memsum, sumi3_mem,
  mul_example, vector_rescale, share_test_1/2, iir, image_resize, video_filter, if_loop_1/2, fill, if_convert, loop_path,
  single_loop, nested_loop, digitdiv (muli); validation test_memory_10/12/18, matrix, edn_fir, countnegative, crc32buf,
  expint.  Dynamatic's cycles/iteration on these (on-merges): 6-11 (memsum 5.98, fir 6.99, sumi3_mem 10.98), i.e. it
  does NOT overlap iterations there either at its default buffering (its II bound from the recurrences alone is 1-2).
  Here trace38's ringscan (research/data/trace38/out/ringscan.txt) already has ours at 0.52-0.76 of Dynamatic's time
  per iteration on memsum / share_test_1 / gather / vector_rescale / fir: we lead without overlap.
- partly: horner (8 of 23 ops off), ipow (8 of 40).
- no (every op on a recurrence): collatz, collatz64, sqrtsub, iterative_division, iterative_sqrt, lfsrfind, xorshift,
  quadrec, varshift, fold64, countloop, twoloops, binary_search, branchloop, while_loop_3; validation fibcall, usqrt,
  bit_count, modul64, xbingcd, crcu8, prime, ns_search, if_loop_3.  These are bounded by their recurrence cycle; more
  storage cannot help (Dynamatic's cpi ~1.0 there is its II = 1 at a long clock).
Not quantified here (no time): ours' per-iteration time against our own recurrence bound on the YES kernels (the
eventgraph's critical cycle would give it).  Memory RAW through the controller is not in the census graph (cut out).

### Predicted gain of ask (1) per kernel (census_gain.tsv)
Model (stated, not fitted to any pipelined run): today a call costs T_seq = w + rtz (GLS kernel window + the kernel's own
return to zero, PROGRAM 4.2 metric).  Pipelined with one call per loop, what overlaps is the part of a call outside its
loop: o_lo = 0, o_hi = min(shortest window of the call set, 27 ns) + 20 ns (M11: the entry token's RTZ starts at the
bench's request fall, 20-28 ns per looping call); fixed-trip sets o_hi = min(40 ns, w/2).  T_pipe = max(w - o, 6 ns);
gain = sum(T_seq)/sum(T_pipe).  Ranges lo / mid / hi:
- headline geomean 1.016 / 1.068 / 1.122 (33 with windows); kernels with mid >= 1.10: while_loop_3 1.13/1.76/2.82,
  ipow 1.04/1.23/1.49, fill 1.12/1.23/1.35, countloop, twoloops, iterative_sqrt, sqrtsub, quadrec (~1.02/1.10/1.19).
  Long-window kernels (fir, iir, image_resize, video_filter, share_test_1, sumi3_mem, vector_rescale, edn_fir): 1.00.
- validation geomean 1.029 / 1.122 / 1.254: crcu8 1.16/1.54/2.31, test_memory_12 1.08/1.45/2.17, fibcall
  1.04/1.19/1.39, bit_count 1.03/1.17/1.35.
- Dynamatic upper bound (its fit's per-call cycles outside the loop overlapped): headline geomean 1.093, validation 1.389
  (bit_count 1.66, test_memory_10 1.66, fibcall 1.42, iterative_division 1.37, sqrtsub 1.38): Dynamatic's short calls
  carry a larger fixed part (a = 4-30 cycles) than ours, so it gains more from overlap than we do.
- straight-line suite kernels: today 1.00 (they hold one call); with stages (section 2, K4) pre-route straight gains
  1.84 (cap 8) / 2.61 (cap 4) / 3.96 (cap 2) -- the phase-2 prototype.

## 2. Interface design (both sides, protocol stays four-phase)

Kernel (bdc):
- K1 input stage: per-argument input links exist (ulink_n_arg*); unchanged.
- K2 admission: a call may enter a loop only when the previous one has left it.  Two ways: (a) deterministic loop
  headers (mux selected by the loop test with a reset-set init token, bd_c2_set; PROGRAM item 10's lead) -- then tokens of
  call j+1 wait at the header's entry operand by construction and an arbiter never sees two calls; (b) a call token: a
  ring of one token around [loop entry .. loop exit] (an extra join at entry, released at exit).  Branch joins outside
  loop headers (amerge column) need (a)'s treatment too, or calls can be reordered.
- K3 output stage: one link on every data result, so the last region is freed when its result is latched.  Its request
  must be delayed against its latch output (DELAY 0 today for a link with no select behind it; the pre-route sim reads the
  previous call when the sink samples 100 ps after the request): a sized delay, audited (rule A at the port) or the
  bench's capture delay sized from the route (gls_stream.py reports lag_max_ps).
- K4 loop-free DAGs: slack matching (every inter-region channel gets the stages that make all input-to-output paths equal
  in stage count) + stage size (fusion cap) -- pipe_emit.py, wrapping bdc/emit.py unchanged.
- K5 completion: count results on out0, not on `end` (end is a control token that today's bench auto-acks).
Bench (cells/hw/gen_bench.py + cells/gls/ps/ps7_bench.v), behind a define, never an env knob:
- B1 vector store: NBATCH vectors written by the host before GO (registers, not inferred memory: iverilog cannot see
  yosys memory inference).
- B2 issue: each argument channel has its own four-phase source that offers vector j+1 as soon as its ack of vector j
  fell (async, ack-clocked index into B1; data stable before the request by a sized bd_delay -- the source lead).  Start
  is one more channel.  A clocked GO bit through a 2-flop synchronizer starts the burst; nothing else crosses a clock.
- B3 output collector: auto-acks out0 (and end) at once; a result bank written on the (delayed) output request, indexed
  by an ack-clocked counter; the host reads the bank back after DONE and checks EVERY call against the C.
- B4 KPIPE monitor (gen_kwin_mon.py's sibling): t_in[j] (last argument request of call j), t_out[j] (out0 request);
  steady interval = (t_out[N-1] - t_out[k]) / (N-1-k); per-call = (last result's RTZ - first request) / N (the RTZ of every
  call is inside it: PROGRAM 4.2's back-to-back-with-RTZ metric).  SEQ (today's order) and PIPE on the same netlist.
Dynamatic side: valid/ready already allows back to back; the wrapper offers call j+1 when the argument's ready was
seen.  It needs the same K2 (its loop headers are control_merge/mux pairs that admit any token: dyn_b2b PIPE HANGs); its
loop-free circuits are already one call per cycle.  The fair comparison: both sides' straight-line kernels in calls per
ns, loops after K2 on both.

How throughput is measured in phase 2 (no bench route; see PREDICTION.txt): the routed kernel (bdc's soak top, cells/flow.sh
recipe + --freq, npnr_a21), its boundary nets forced in the routed netlist (bdc/fusion_bench.py's harness), prjxray
delays (xray_delay.py) at SLOW_MAX and FAST_MIN, both call orders, every call against the C, a checker negative control
(one expected value flipped) and a design negative control (one matched delay cut).
