# A second RAM port for in-place loads and stores (2026-11-30, opt-in)

**ON SILICON (BOARD-QUEUE item 56, 2026-11-30 08:08-08:21 UTC, claude/board results/2026-11-30-item56-twoport-ram; ring
0.9243 / 0.9245 of August):** all four routes PASS, with every array after every call equal to the C.
- test_stdint s1, the in-place arm against the two-port route: 3312.0 vs 1827.0 ns per call, **1.813x** (predicted
  1.85, range 1.73-1.98).
- mul_example s1, flow v14 against the two-port route: 5384.0 vs 2600.0 ns, **2.071x** (predicted 2.09, range
  1.96-2.23).
- Against item 52's flow v14 test_stdint (4629 ns, another session at the same ring ratio): 2.53x per call.
- **image_resize s1 (item 57, 12:57-13:04 UTC):** flow v14 (item 53b's route) against the two-port route, 47640.0 vs
  23916.0 ns per call, **1.992x** (predicted 1.93, range 1.81-2.06), both PASS 2 / 2, every 32 x 32 array right;
  port B's setup lines at 1 element.
- Model against silicon -0.6 .. -4.7 % per route. One seed per kernel; the farm A/B (9 kernels x 4 seeds,
  suite13t_s5a_v14tp.sh here) is staged for when the GLS patch can be committed.

**Why.** Under the store token (BDC_STORE_LOOPTOKEN=2) and BDC_MEM_TOKLINK, an in-place loop is bound by its one
port's load-then-store sequence (research/data/storetoken/README.md, the graph bounds of 2026-11-30):
- test_stdint's FIFO route, 33018 ps: 22716 (-31 %) with a second port and three links one stage deeper. The port
  alone gives 0; the links alone give -7 %.
- image_resize s1 v14: -40 % with the token cuts and a second port.

**What (all opt-in; every knob unset: bdc/emit.py byte-identical on 195 / 195 fixtures x 3 modes, both bare and on top
of =2 + TOKLINK + FIFO=3):**
- `BDC_MEM_2PORT=1`: an arbitrated controller with slot 0 a load and slot 1 a store, both MC with no deps.
  - It gets bdc/mem.py's `bdc_memport_2p[_host]_*`: the load and the bench's host slot on RAMB18 port A, the store on
    port B, no arbiter between them.
  - The interface is the arbitrated port's, so the stations are unchanged.
  - The cell is `bd_mem2p.v` (bd_mem_ff's port A plus a write port B with its own usetup_b / uco_b lines and clock).
    Its copy here is the record. It is used from cells/rtl/optin/ in the working tree only, and is NOT committed
    there: CLAUDE.md asks a routed-GLS result for any cells/rtl change, and the GLS cannot model port B yet.
- `BDC_STORE_OPLINK=N`: N link stages on the in-place store's address and data operands. The store station
  acknowledges its operands only at its own port-quiet, which otherwise holds the loop's value rings.
- `BDC_MEM_TOKLINK_DEPTH=D`: the TOKLINK latch as a D-stage pipe, so a load may run up to D iterations ahead of its
  store.
- cells/sim/bd_prims_sim.v's RAMB18E1 (the RTL model, not a gate):
  - port B writes, with port A's setup checks on B's pins (prjxray BRAM_L.sdf: port B's windows equal port A's,
    ADDR 566 / DI 737 / WE 532 ps setup);
  - a same-word overlap check, which prints `RAMB18 COLLISION` (the verdict fails on `RAMB18 ` lines) and poisons
    port A's output when an access and a write of one word fall within the read's clock-to-out of each other;
  - an opt-in `+RAMTRACE`. Its lines interleave with the bench's BENCHMEM dump, so a traced run's verdict is void.
- research/tools/suite/rtl_bench.sh `RTL_DEFS` (opt-in): extra iverilog defines.

**Negative control that can fail: kernels/rawdep2** (new; not a suite kernel). It computes `a[i] = a[i-1] * 3 + i`.
Unlike rawdep, the value written feeds nothing else in the loop, so only the memory order carries the
read-after-write. Dynamatic gives it an LSQ. The force-mc fixture keeps the deps list, and the knobs refuse it. Its
copy with the deps list stripped (/tmp/bot/slt/fmc/rawdep2/handshake_nodeps.mlir, made by sed from the force-mc
fixture) is the defect. Every run below is RTL, BDC_AUTO unset, with arrays checked against the C (oracle_mem.sh,
7 calls n = 0, 1, 2, 20, 32, 40, 31):

| rawdep2, deps stripped | 0 ps / arc | 500 ps / arc |
|---|---|---|
| =2 + TOKLINK (one port) | PASS 7 / 7 | PASS 7 / 7 |
| + 2PORT | PASS | PASS |
| + 2PORT + OPLINK 1-2 + TOKLINK_DEPTH 2 | PASS | PASS |
| + port B's setup line slowed to 400 elements (RTL_DEFS) | PASS | PASS |
| + FIFO=3 as well (the ring's taps of the loop's index / condition buffered), port B slowed | **FAIL 3 / 7** (every call with n >= 20: arrays wrong) | **FAIL 3 / 7** |

With the force-mc fixture (deps kept), the knobs refuse and the run passes.

Why each layer was needed: a RAM trace (`+RAMTRACE`, 500 ps / arc, 2PORT + OPLINK 2 + DEPTH 2) showed every load of a
word landing at least 60.5 ns after port B wrote it. Each of these held the loop to its stores until it was decoupled:
- the store's operand acknowledge;
- the token latch's depth;
- the =2 ring's taps of the loop's index and condition (4-phase forks that wait for the ring's mux, whose other input
  is the previous iteration's completion);
- and, in RTL timing, the race itself: the store is faster than the loop's recurrence. Hence the slowed port B, a
  defect larger than anything the harness can hide (CLAUDE.md).

**The kernels the analysis vouches for, under the same full decoupling and the same slowed port B** (=2 + TOKLINK +
FIFO=3 + 2PORT + OPLINK=2 + TOKLINK_DEPTH=2; RTL with BDC_AUTO=1; arrays checked against the C):

| kernel | 0 ps / arc | 500 ps / arc |
|---|---|---|
| test_stdint | PASS 4 / 4 | PASS 4 / 4 |
| mul_example | PASS 3 / 3 | PASS 3 / 3 |
| share_test_2 | PASS 3 / 3 | PASS 3 / 3 |
| test_memory_1 | PASS 6 / 6 | PASS 6 / 6 |
| test_memory_2 | PASS 7 / 7 | PASS 7 / 7 |
| image_resize | 3 of 4 calls done, arrays right on all 3 (stopped by the 2-h job limit) | not judged: with port B slowed 400 elements a call outlasts the RTL batch bound (second runs time out) |
| vector_rescale | 3 of 4 calls done, arrays right on all 3 (stopped by the 2-h job limit) | not judged (the same) |

Every one of these took all three knobs (emit.log: 2PORT "the load on RAM port A, the store on port B", OPLINK on the
store's address and data, the TOKLINK pipe). The same decoupling that makes rawdep2 read a stale word leaves them
right: the analysis's no-deps, the premise the knobs rest on, holds where Dynamatic gave it.

**Not shown yet:**
- a routed route;
- port B in the GLS (cells/gls: fasm2net.py refuses a RAMB18 with port B on; prims.v, gen.py, fasm_equiv.py and
  xray_delay.py know port A only);
- rule B for port B's lines (cells/verify/tighten.py);
- formal's answer (research/FOR-FORMAL.md 2026-11-30);
- any speed number. RTL host cycles are not speed (they are mostly the host's array fills); the routed timed graph is
  the measure.

The GLS and rule paths are memo-keyed and frozen while flow v14's farm parts run, so routed previews will run from a
local preview branch with those changes as patches, never on the farm until they are committed.

## Routed, from a local preview branch (2026-11-30, under way)

- **nextpnr routes it.** test_stdint s1 under flow v14's bdc knobs + =2 + TOKLINK + FIFO=3 + 2PORT + OPLINK=2 +
  TOKLINK_DEPTH=2, the FIFO route's sizes (lane2.sh LANE_NORUN=1 from the local branch twoport-preview, not pushed):
  - placed and routed, 108.65 MHz bench clock against the 83 MHz target, bitstream written;
  - the fasm configures port B (RAMB18_Y1.READ_WIDTH_B_18 / WRITE_WIDTH_B_18, ZINV_CLKBWRCLK, ZINV_ENBWREN);
  - nextpnr ties WEBWE0-3 high and leaves WEBWE4-7 low; the store's we is a constant 1.
- **Port B's payload is now masked by its request, as port A's is** (bdc/mem.py). Unmasked, tighten.py's rule B found
  "no common source between the clock and the payload": the setup window would have been nobody's check. Masked, the
  request is the common source of both, and rule B times port B end to end. The RTL runs are being redone on the
  masked port.
- **GLS and rule B for port B: gls_rule_portb.patch** (here; for cells/gls and cells/verify, which are memo-keyed and
  frozen while flow v14's farm parts run, so it lives on the preview branch until then):
  - prims.v: RAMB18E1_RAMB18E1 gains port B's pins behind a PORTB parameter (default 0: a bd_mem netlist leaves them
    unconnected and simulates as before). The PORTB block has port A's discipline: setup / hold windows, poisoning on
    a dirty edge or a missed window, and a same-word overlap with port A (RAMB18 COLLISION, port A's output poisoned).
  - fasm2net.py: a RAMB18 with READ/WRITE_WIDTH_B_18 is decoded with port B's pins. It is refused unless port B's
    enable is a constant 1, its clock a net, RSTRAMB 0 and its address tie-highs high; everything else is refused as
    before.
  - gen.py: READ/WRITE_WIDTH_B 0/0 or 18/18 only; for 18/18, port B's pins, .PORTB(1) and the setup / hold classes
    ADDRB / DIB / WEB / ENB.
  - xray_delay.py: port B's SETUPHOLD rows from prjxray BRAM_L.sdf (ADDRBU / WEBU / ENBWRENU / DIBDIU against
    CLKBWRCLKU), written only for a RAM with port B on.
  - fasm_equiv.py: port B's clock, reset, write mode and pin drivers compared, json against bits.
  - tighten.py rule B: a second pass per RAM whose CLKBWRCLK has a non-constant driver (port B's windows, usetup_b).
- **Checks so far:**
  - tighten.py on item 51's one-port fill route gives byte-identical output with and without the patch, compared at
    PYTHONHASHSEED=0. The unpatched tighten.py is not byte-stable run to run: a tie between equal "latest peers" is
    broken by set order.
  - On the two-port route the GLS netlist carries .PORTB(1) with port B's windows, and the SDF has 75 CLKBWRCLK
    checks; fasm_equiv says EQUIVALENT.
  - Running: the whole GLS chain on a one-port route against its old outputs (must be byte-identical), the masked
    two-port route, and a GLS negative control for port B's setup.

## The GLS for port B validated, and the first routed numbers (2026-11-30 02:40-03:00 UTC; preview branch 491a96ac1a)

**Validation of gls_rule_portb.patch, before any flow run:**
1. **A one-port route is untouched.** Item 51's fill control (one RAM port, bd_mem) went through the patched chain at
   the measured band. netlist.v, xray.sdf, annot.sdf, routed.sdf, names.map, nets.map, the timed graph (arcs.tsv)
   and every BENCHRES line are byte-identical to the unpatched run, and P is 28264 both ways. tighten.py's output is
   identical too (at PYTHONHASHSEED=0; see below).
2. **A two-port route passes.** test_stdint s1, two ports, masked port B, FIFO route's sizes (port B's lines at their
   8 / 12 placeholders), lane2.sh build:
   - EQUIVALENT (fasm2net decodes port B; fasm_equiv compares its pins);
   - GLS at the measured band PASS 4 / 4, arrays right against the C, no RAMB18 timing event;
   - tighten.py rule B: port B margin +2486 ps, timed from the store's join, sized 3 links.
3. **The port-B negative control fails.** The same route with port B's setup line trimmed 8 -> 1 element (LUT INITs
   only, 2 fasm lines differ) gives GLS FAIL 0 / 4, arrays wrong in every call, and 2113 RAMB18 timing events. The
   first ones are "SETUP VIOLATION ... DIB (input moved 736 ps before the edge, needs 737 ps)" and "WEB 478 ps,
   needs 532 ps". So the check sees a port-B setup miss of even 1 ps.
4. **The RTL results hold on the masked port** (a new port module): test_stdint PASS 4 / 4 at 0 / 500 ps with port B
   slowed; rawdep2 with its deps stripped FAILS 3 / 7 at 0 / 500 ps.

**Routed, the measured band, single routes on the FIFO route's sizes (nothing re-sized; the flow has not run):**

| test_stdint s1 | P at the measured band | |
|---|---|---|
| in-place arm (=2 + TOKLINK), flow-sized | 34210 | |
| FIFO arm (+ FIFO=3), flow-sized | 32508 | |
| two ports + OPLINK 2 + TOKLINK_DEPTH 2, port B unmasked (route tp) | 26886 | -17.3 % vs FIFO |
| the same, port B masked (route tp2) | 28172 | -13.3 % vs FIFO |
| graph bound: FIFO route + deeper links + a second port | 22279 | -31.5 % |

What binds on these routes is the load's own data path and the index ring: load -> data link -> add -> the store's
data pipe -> the load's token -> the index fork -> mux. One stage more on the load's data link predicts 24386 (-25 % vs
FIFO). The flow's search phase already takes every link depth +1 the graph predicts to gain >= 300 ps.

**mul_example s1, graph bounds on its in-place route (44771 at the measured band):**
- the =2 ring off the loop: 39726 (-11.3 %);
- plus the store acknowledging at issue: no further change;
- plus a second port: 22649 (-49.4 %).

**Flow previews launched 02:58 UTC** (local_part.sh from the preview branch, flow v14 1b's body, seed 1, knobs
=2 + TOKLINK + FIFO=3 + 2PORT + OPLINK=2 + TOKLINK_DEPTH=2). **PREDICTIONS, written before any result:**
- test_stdint: 15-30 % below the FIFO arm's 33018 ps (flow column); PASS 4 / 4 with arrays right; rule-CLEAN.
- mul_example: 15-40 % below the in-place arm's 45156; PASS 3 / 3 with arrays right; rule-CLEAN.
- A FAIL of any draw, or arrays wrong, means a construction error, not scatter: the RTL negative controls say the
  harness would catch a reorder.

## test_stdint s1, the flow preview: P 18252 ps, -44.7 % against the FIFO arm, 2.61x flow v14 (2026-11-30 05:00 UTC)

local_part.sh from twoport-preview (491a96ac1a), flow v14 1b's body, seed 1, knobs =2 + TOKLINK + FIFO=3 + 2PORT +
OPLINK=2 + TOKLINK_DEPTH=2. Shipped su_test_stdint_1_8 (sdf 08b2f362; search BDC_FORK_OUT_LINK=n22__0,n25,n7__1;
4 trims):
- **status PASS, draws 4 / 4** (m36; every array right against the C; no runt: the narrowest pulse on 169 nets is
  2237 ps);
- rule-CLEAN, including rule B on port B;
- bits EQUIVALENT (fasm2net decodes port B), ffmux-clean; LUTs 547.

| test_stdint s1 | P flow column | P measured band | P SLOW_MAX | median latency per call |
|---|---|---|---|---|
| flow v14 (farm) | 47616 | 46321 | 92569 | 4704 ns |
| + =2 + TOKLINK (in-place arm; item 52: 1.394x on silicon) | 34947 | 34210 | 68289 | 3504 ns |
| + FIFO=3 | 33018 | 32508 | 64928 | 3360 ns |
| **+ 2PORT + OPLINK=2 + TOKLINK_DEPTH=2** | **18252** | **18015** | **35439** | **1908 ns** |
| against the FIFO arm | -44.7 % | -44.6 % | -45.4 % | -43.2 % |
| against flow v14 | -61.7 % (2.61x) | -61.1 % | -61.7 % | -59.4 % |

- **Prediction** (written 02:58 UTC, before any result): 15-30 % below 33018. **Missed on the good side**, and even
  below the fixed-size graph bound (22279 at the measured band). The bound held the FIFO route's sizes; the flow
  re-sized the new structure and its search took another fork-out link (n7__1).
- **One seed, a preview from a branch with the GLS / rule-B patch applied; not a claim.** Next:
  - the board (the in-place arm, which is on silicon, against this route in one session);
  - mul_example and image_resize previews (running);
  - the farm A/B once the patch can be committed.

## mul_example s1, the flow preview: P 25547 ps, -43.4 % against the in-place arm (2026-11-30 05:10 UTC)

Same harness and knobs. Shipped su_mul_example_1_9 (sdf 5285cadc). The search took BDC_LINK_DEPTHS=ulink_n_dataResult=2
-- the deeper load-data link the graph predicted, found by the flow's own search -- and the route has 7 trims.
- **status PASS, draws 4 / 4** (each 3 / 3 calls, arrays right, no runt);
- rule-CLEAN, EQUIVALENT, ffmux-clean; LUTs 596.

| mul_example s1 | P flow column | P measured band | P SLOW_MAX | median latency per call |
|---|---|---|---|---|
| flow v14 (farm) | 55289 | 54384 | 107818 | 5574 ns |
| + =2 + TOKLINK (in-place arm) | 45156 | 44771 | 89553 | 4566 ns |
| **two ports (+ FIFO=3 + OPLINK=2 + TOKLINK_DEPTH=2)** | **25547** | **25197** | **49949** | **2628 ns** |
| against the in-place arm | -43.4 % | -43.7 % | -44.2 % | -42.4 % |
| against flow v14 | -53.8 % (2.16x) | -53.7 % | -53.7 % | -52.9 % |

Prediction (02:58 UTC): 15-40 % below 45156. Missed on the good side. Two kernels, one seed each: test_stdint -44.7 %
against its FIFO arm, mul_example -43.4 % against its in-place arm.

## image_resize s1, the flow preview: P 27037 ps, -50.2 % against flow v14, -33.2 % against the FIFO arm (2026-11-30 10:50 UTC)

Same harness and knobs. Shipped su_image_resize_1_8 (sdf 40dcb1d6; the search found nothing better; 7 trims):
- **status PASS, draws 4 / 4** (each 2 / 2 calls, every 32 x 32 array right, no runt);
- rule-CLEAN, EQUIVALENT, ffmux-clean; LUTs 2669.

| image_resize s1 | P flow column | P measured band | P SLOW_MAX | median latency per call |
|---|---|---|---|---|
| flow v14 (farm v14_1b_r1; item 53b on silicon) | 54301 | 58719 | -- | -- |
| + =2 + TOKLINK + FIFO=3 (local) | 40497 | 39617 | 77759 | 36816 ns |
| **two ports (+ OPLINK=2 + TOKLINK_DEPTH=2)** | **27037** | **26603** | **51685** | **25071 ns** |

Prediction (03:48 UTC): 25-45 % below 54301. Missed on the good side. Three in-place kernels, one seed each, at 2.0-2.6x
flow v14 in the flow's own column.

## share_test_2 s1, the flow preview: P 35170 ps, -53.0 % against the in-place arm, 2.64x flow v14 (2026-11-30 12:50 UTC)

Same harness and knobs. Shipped su_share_test_2_1_8 (sdf 16f63084; the search took BDC_LINK_DEPTHS=ulink_n49__0=2,
ulink_n8__0=3 and BDC_FORK_OUT_LINK=n86__0,n89,n8__1; 10 trims):
- **status PASS, draws 4 / 4** (each 3 / 3 calls, arrays right, no runt);
- rule-CLEAN, EQUIVALENT, ffmux-clean; LUTs 2834.

| share_test_2 s1 | P flow column | P measured band | P SLOW_MAX | median latency per call |
|---|---|---|---|---|
| flow v14 (farm) | 92755 | -- | -- | -- |
| + =2 + TOKLINK (in-place arm) | 74813 | 74348 | -- | 7590 ns |
| **two ports** | **35170** | **34812** | **68170** | **3618 ns** |

Prediction (07:5x UTC): 25-45 % below 74813. Missed on the good side. Four in-place kernels previewed (test_stdint,
mul_example, image_resize, share_test_2), each 2.0-2.6x flow v14, one seed each. The farm A/B confirms test_stdint
and mul_example on every seed run so far.
