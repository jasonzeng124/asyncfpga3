# storegen: fill's store-loop predicated form made by the frontend (2026-12-06; PROGRAM working target <= 1.5x Dynamatic)

**Why.** fill is the headline's worst memory kernel. Two hand-written forms of it passed their A/Bs:
- **twostore** (suite13t_s5a_v21ps): two stores on the RAM's two ports, -21.5 % call latency against v20;
- **deadsel** (suite13t_s5a_v21pd): its x / j holds dropped, -18.0 % more (-35.6 % against v20, 4 / 4 seeds).

Both rules say the form goes into the frontend's generator by the usual A/B: the flow builds kernels from the original C,
so until the frontend makes the form, none of this is the flow's. This is that generator, and its A/B.

## The change (opt-in: FE_PRED_STORE=1 at the frontend, BDC_PSTORE=1 at bdc; each unset changes nothing)

1. **bdc/fe_predicate.py (frontend step 4e).** It now also takes a single-block innermost loop, counted or not, whose body
   is pure but for ONE store through a getelementptr of a loop-invariant base, in a kernel with no other load, store or
   call. Such a loop gets:
   - K = 2;
   - raw phis, as FE_PRED_RAWPHI=1 (research/data/rawphi);
   - copy 2's store as `a[go_1 ? j_2 : j_1] = go_1 ? x_2 : x_1`: off the path it repeats copy 1's write (the same word,
     the same value, nothing between them), which changes no memory state;
   - holds of the values used after the loop AFTER the loop (exit_holds). The exit block's lcssa phi becomes one phi per
     copy and one per go flag, and the hold's select runs there, once, not in the loop every trip.

   Only loops that continue on true are taken, so the selects' false arms are copy 1's own operands. The output line
   says "store-predicated".
2. **bdc/frontend.sh.**
   - Step 7 lowers a store-predicated kernel with `--force-memory-interface=force-mc=true`. The pair aliases off the
     path, so mark-memory-interfaces would give it an LSQ, and bdc lowers none. The kernel has no other memory access,
     so force-mc changes only that pair: one mem_controller, with Dynamatic's deps list store0 <-> store1 at distance 0.
   - At the end, bdc/fe_pstore_check.py runs bdc's own pstore_rewrite (the match and its proof, below) on the handshake
     MLIR. If it fails, or an LSQ appears, the kernel is made again from the start with the knob unset. Chained on one
     port the pair was +16.9 % (research/data/storepred), so an unproven form must not ship.
3. **bdc/emit.py pstore_rewrite (BDC_PSTORE=1): the port-collision assertion is now a PROOF.**
   - Before, the knob asserted that the two RAM ports never touch one word (twostore README: "the knob is a testbed,
     not a general rule").
   - Now store0's address and store1's own address (the select's true arm; with the guard off the access still runs
     there, as a read) must each have a constant bit 0 in every token, by addr_bit0, BDC_MEM_BANK's analysis, and the
     two bits must differ. Otherwise the pair is left as it was (chained).
   - fill's dead-on-exit form is proven (j's bit 0 is always 1, j1's always 0). twostore's fill_x2, whose j hold
     `j1 + (7 & m)` varies bit 0, is not: with BDC_PSTORE=1 it is now chained.
   - Proven fixtures emit byte-identical Verilog to before: deadsel's fill_x2d and its negative control, flow v21's
     knobs.

## How the form was chosen (RTL call cycles, flow v21's knobs + BDC_PSTORE=1, 500 ps per arc; crude, one delay per arc)

The hand-written deadsel form, as a yardstick: 721 (350 at 0 ps, 2 runs per call).

| generated variant | 500 ps | 0 ps |
|---|---|---|
| first: the hold of s in the loop (go-chain `select(c1, c2, false)`) | 1078 | 494 |
| const_split off (diagnosis) | 1078 | 496 |
| branch on c2 alone (diagnosis: NOT exact, i+2 wraps when n = INT_MAX) | 833 | 397 |
| + i+2 and (j+14)&31 folded (diagnosis) | 833 | 397 |
| hold of s not kept at all (diagnosis: WRONG, FAIL 3/5) | 601 | 304 |
| exit-block hold + exact go_2 as copy 2's test in i64 (sext, no wrap) | 804 | 386 |
| the same + masked accumulator (s_2 = s_1 + (go_1 ? d_2 : 0)) | 920 | 434 |
| **exit-block hold, go-chain as in step 4e (chosen)** | **715** | **352** |

The hold of s inside the loop was the cost: its select joins s_1, s_2 and c_1 every trip, and the forks of s_1 / s_2
wait for it. After the loop it costs nothing per trip. The two exact variants that changed the exit test or the
accumulator were slower, so the chosen form keeps step 4e's go-chain.

## Checks
- **Census** (all 111 cloud/fixtures/frontend kernels, FE_PRED_STORE=1, the final code): fill changes; 108 are
  byte-identical to their flow fixture. sum3 and test_memory_12 differ from their cloud fixtures by the same bytes with
  the knob unset (a pre-existing difference, as in research/data/unrollmem). The 9 while-loop predicated kernels are
  unchanged, and FE_PRED_RAWPHI=1 still reproduces research/data/rawphi's fixtures (collatz, gcd, ipow checked).
- **fill_gen.mlir** (md5.txt; fill_gen.ll is its step-4e IR): no LSQ, one mem_controller, bdc/fe_pstore_check.py:
  "store0 / store1 predicated on the RAM's two ports, proven on disjoint words".
- **RTL against the ORIGINAL C** (rtl.sh, rtl_results.txt; oracle_mem.sh, every array after every call, n = 32, 40, 7, 1,
  0): plain (no knob) PASS 5/5, flow (v21 + BDC_PSTORE=1, 2 runs per call) PASS 5/5, flow500 PASS 5/5.
- **Negative control** (FE_PRED_STORE=neg: copy 2's store not held, `a[j_2] = x_2` always; fill_gen_neg.mlir): FAIL 3/5,
  plain and flow, memory wrong in calls 2 and 3 (n = 7 and 1, the odd counts).
- **The proof's negative control:** fill with `j = (j + 6) & 31` (both stores' addresses odd). bdc refuses ("address bit
  0: store0 1, store1 1"), and the frontend falls back to output byte-identical to the knob unset (md5 fd3213f7 both).

## The A/B: suite13t_s5a_v21sg (fill x seeds 1-4); prediction and rule in its header
