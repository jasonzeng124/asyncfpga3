# A second RAM port for in-place loads and stores (2026-11-30, opt-in, RTL only so far)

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
| image_resize, vector_rescale | running | running |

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
