# bank: image_resize unrolled x2 with its array split into two parity banks (BDC_MEM_BANK, a testbed)

Started 2026-12-06. The opt-in knobs are `FE_UNROLL_MEMOK=1` (bdc/fe_unroll.py) and `BDC_MEM_BANK=1` (bdc/emit.py,
bdc/mem.py `emit_port_2p_bank`). With both unset, bdc's output is byte-identical (emitident.sh, below).

## Why

image_resize is 1.84x Dynamatic in the headline (flow v16, the GLS edge); v19, v20 and v21 do not change that. Its
critical cycle on v20 s1's route is the load's own four-phase ring, P = 21443 ps per iteration
(research/data/memorder/README.md, 2026-12-05):
- the address adds, 4.7 ns;
- the port's read, 7.3 ns;
- the fork, the data link and the hold, back to the adds.

No set of storage stages reaches 1.5x: the best is -11.5 %, and 1.5x needs about -18.5 %. A link on the load's
address was tried as a flow A/B and gave -1.3 % (suite13t_s5a_v20lo, NOT ADOPTED). What would reach 1.5x is two loads in
flight.

fe_unroll (always on, x2, innermost counted loops) refused image_resize because the copies add accessors, and bdc's
port took at most two.

## What

1. **Unroll.** `FE_UNROLL_MEMOK=1 bdc/frontend.sh image_resize` unrolls the j loop x2. The controller then has four
   accessors, all `mem_interface<MC>` with no deps from Dynamatic's own analysis of the unrolled code:
   - load0 and store1 on `a[i][j]`;
   - load2 and store3 on `a[i][j+1]`.

   The result is image_resize_x2.mlir here. It is reproducible: the frontend rerun with the knob gives the same bytes,
   and without the knob it gives cloud/fixtures/frontend/image_resize's bytes.
2. **The proof (bdc/emit.py `addr_bit0`).** Bit 0 of every value is computed by an optimistic fixpoint, as SCCP does
   for whole values. The lattice per value is TOP / 0 / 1 / BOT. Transfers:
   - constants: their value;
   - forks, extensions, truncations, cond_br: their data operand;
   - mux and merge: the meet of their data operands;
   - add, sub and xor: xor; and, or, mul: the obvious rules;
   - a left shift by a constant >= 1: 0;
   - anything else: BOT.

   The address of copy 0 is `trunci(i<<4) + trunci(i<<3) + trunci(i<<2) + trunci(i<<1) + j`, i.e. 30i + j. The address
   of copy 1 is the same plus `j + 1`. Here `j = mux(0, trunci(j + 2))`. The optimistic start settles j at 0, so copy 0
   is even and copy 1 is odd. It is sound by induction over a run: each token is computed from earlier tokens, so its
   bit 0 lies in its value's fixpoint element. On the four fixtures checked unrolled-free (image_resize, fill, memsum,
   gather) every address is BOT, as it must be.
3. **The port (bdc/mem.py `emit_port_2p_bank`).** Two RAM gangs:
   - Bank b holds the words whose address has bit 0 = b, at index addr >> 1.
   - Each bank is BDC_MEM_2PORT's port for its own pair: the load on port A, the store on port B.
   - Each pair is chained load-first, exactly as 2PORT's one pair is: the token, the BDC_MEM_TOKLINK latch,
     BDC_STORE_OPLINK on the store's operands.
   - Nothing orders one bank's pair against the other's. They never touch one word; that is the proof.
   - **The bench's host slot** reaches BOTH banks' port A, and its request is not gated, so no request edge depends on
     an address bit. Each bank's write enable is gated by the host address's bit 0. That is payload: the bench sets
     its address a whole clock before its request (cells/hw/gen_bench.py). The host's read data is muxed by the same
     bit, and its acknowledge is the C-join of both banks' acknowledges. Each bank's acknowledge is split from its
     kernel load by its own uhphase LUT, as 2PORT's is.
   - The delay keys are per RAM: umem0-1 for bank 0 and umem2-3 for bank 1, each with usetup / uco and usetup_b /
     uco_b. tighten.py, xray_delay.py, fasm2net.py and fasm_equiv.py handle bd_mem2p per instance.
   - Cost: 4 RAMB18 instead of 2.

Under the knob, any other four-accessor controller is not banked; bdc says why and builds the arbiter tree instead (research/data/tree). The shapes it does not bank:
- kinds other than load, store, load, store;
- accessors in more than one block;
- an accessor with deps;
- no BDC_MEM_2PORT;
- a parity it cannot prove.

## Checks (2026-12-06, this tree)

- **RTL** (rtl.sh; rtl_bench.sh against the ORIGINAL C, every array read back after every call;
  image_resize_rtl.hex, 4 calls of 900 words; flow v21's BDC_ knobs). Runs per call are odd, because a = c - a applied
  twice is the identity. Results:

  | mode | runs per call | ps per arc | result |
  |---|---|---|---|
  | bank | 1 | 0 | PASS 4/4 |
  | bank | 3 | 0 | PASS 4/4 |
  | bank | 1 | 500 | PASS 4/4 |
  | base (the flow's fixture, no unroll, no bank) | 1 | 0 | PASS 4/4 |
  | neg: BDC_MEM_BANK_NEG=keepbit | 1 | 0 | **FAIL 0/4**, memory wrong in every batch |

  No RAM COLLISION line in any log. Under keepbit the kernel's slots index their bank by the whole address, so half the
  words the host reads were never written. Results are in rtl_results.txt.
- **A negative control that could not fail, recorded.** The first control (`swap`: each pair on the other parity's
  bank) PASSED 4/4. It is not a control: on an elementwise in-place kernel, a one-to-one relabelling of words is
  invisible, because each pair stores to the cell its own load read. A wrong parity proof shows only when it makes the
  map from words to cells not one-to-one, which keepbit does.
- **Byte-identity** (emitident.sh): with BDC_MEM_BANK unset, all 112 fixtures (cloud/fixtures/frontend plus
  image_resize_x2) emit identically to HEAD's bdc, plain and as the flow emits: 65 identical, 47 refused by both. With
  it set, only image_resize_x2 changes: HEAD refuses it, this tree emits it.

## Prediction (written before any route)

Each bank's ring is v20's one load ring, now carrying two iterations per trip; the forks of i and j are wider. Estimate:
- 22-26 ns per trip, i.e. 11-13 ns per iteration, against 21.4 ns;
- image_resize call latency **-35 % (-20 .. -50)** against v20's same seeds (v18's routes: 20106 / 21192 / 19626 /
  21432 ns, seeds 1-4).

1.5x Dynamatic needs about -18.5 %.

## RESULT (suite13t_s5a_v21bk, farm, done 2026-12-06 by 09:3x UTC; flow v21 + BDC_MEM_BANK=1 + image_resize_x2, nextpnr a18 8eb763d9512916cd)

**The rule is MET.** 4 / 4 PASS, 4/4 m50 draws rule-CLEAN, EQUIVALENT against the ORIGINAL C, ffmux-clean (rw=none,
memo@bank). Call latency (lat_call_med_ns, 2 calls; results/suite13t_s5a_v21bk on claude/cluster):

| seed | arm (sdf) | v20 | change | P (ps, per-row marker) | per trip (15) |
|---|---|---|---|---|---|
| 1 | 11352 (47f513fa, as the local task 1) | 20106 | -43.5 % | 374241 | 24.9 ns |
| 2 | 10992 (90d61bb8) | 21192 | -48.1 % | 362941 | 24.2 ns |
| 3 | 11289 (08d1a410) | 19626 | -42.5 % | 372689 | 24.8 ns |
| 4 | 10824 (d506853d) | 21432 | -49.5 % | 360288 | 24.0 ns |

Mean **-45.9 %** (predicted -35 %, -20 .. -50: inside the range, faster than its middle); every seed faster. Per trip
24.0-24.9 ns, i.e. 12.0-12.5 ns an iteration against 21.4 (predicted 22-26 ns a trip). Trims bought 0-1.7 % of P.

image_resize on v20's headline (table38.py, the GLS edge) is 1.815x Dynamatic (ours 39366, Dynamatic 21689). Scaled by
this A/B's mean, about **0.98x**: below 1.5x with room. That is an estimate, not the headline's own number: the headline is
a separate measurement (ouredge38), rerun on the next flow version.

By the rule the pair of knobs goes forward. The survey is done (research/data/unrollmem census: the bank takes six
kernels, image_resize, mul_example, share_test_2, test_stdint, vector_rescale and video_filter), and the A/B on the suite
kernels the pair changes is suite13t_s5a_v21um_a / _b (filed, waiting for farm cores). BDC_MEM_BANK is code since 2026-12-06
(no knob; taken whenever BDC_MEM_2PORT is; byte-identical on all 111 flow fixtures, research/data/storegen/adopt.txt).
FE_UNROLL_MEMOK follows if um_a / um_b pass.

## Not shown yet

- The routed numbers for the other banked kernels (um_a / um_b).
- Silicon: no banked image_resize has been on the board.
