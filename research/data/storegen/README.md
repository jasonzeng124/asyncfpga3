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

## The A/B: suite13t_s5a_v21sg (fill x seeds 1-4); prediction and rule in its header (suite13t_s5a_v21sg.sh here)
Run on the research node, not the farm: 128 farm tasks were waiting for cores, and the flow is deterministic per seed. Each
task ran in a worktree at 51fc0a47e5, with flow v21 + BDC_PSTORE=1, nextpnr a18 8eb763d9512916cd and toolchain.sh passing
(results/N/toolchain.txt).

**RESULT (done 2026-12-06 09:3x UTC): the rule is MET.** 4 / 4 PASS, 4/4 m50 draws rule-CLEAN, EQUIVALENT, ffmux-clean,
rw=none(memo@storegen). Call latency (lat_call_sum_ns, 5 calls):

| seed | storegen (sdf, P per 2-iteration trip) | v20 | change | v21pd (hand form) | change |
|---|---|---|---|---|---|
| 1 | 1260 (db5be452, 19624) | 1884 | -33.1 % | 1182 | +6.6 % |
| 2 | 1260 (cc81a696, 20732) | 1794 | -29.8 % | 1128 | +11.7 % |
| 3 | 1242 (100f767d, 19847) | 1752 | -29.1 % | 1122 | +10.7 % |
| 4 | 1206 (ad5249cd, 19341) | 1698 | -29.0 % | 1152 | +4.7 % |

- **Against v20:** mean -30.2 %; predicted -35 % (-28 .. -42). Inside the range, and no seed is worse, so by the rule the
  frontend makes the form (FE_PRED_STORE) and bdc pairs it (BDC_PSTORE, the proof) in the next flow version.
- **Against the hand form (v21pd):** mean +8.4 %, outside the predicted +-5 %. The generator leaves about 8 % on the table.
  The RTL model put the two forms within 1 % (715 / 721), so the difference is routed. Candidates, untested:
  - j's and i's chained adds where the hand form has (j + 14) & 31 and i + 2;
  - the hold of s after the loop (three values cross the exit per trip) where the hand form masks s's increment;
  - const_split's source-fired constants.
  P per trip is measured here (19.3-20.7 ns, 9.7-10.4 ns per iteration); cycdecomp failed on the hand form's routes,
  so P cannot be compared.
- **fill on the headline:** v20's 2.43x x 0.697 (the geomean ratio to v20's seeds) = about 1.69x, still above the 1.5x
  target. The hand form would be about 1.56x.

## Not shown yet
Silicon; the generator's form on any kernel but fill (the census finds no other).

## IV-test exit (NEGATIVE, 2026-12-06; run locally, 4 seeds; the code reverted, kept as ivtest/fe_predicate_ivtest.diff)

**Why.** v21sg's form is +8.4 % against the hand form. On s1's route, the critical cycle runs through copy 1's i + 1 unit
(uaddi3), and then through the fused exit test (uandi2) that decides the trip's branch. The hand form tests `i + 2 < n` in
one cell. The variant (FE_PRED_IVTEST, only on store loops whose loop continues on true) has the last copy's go flag
test the trip's own i: `(i + 2 < n) && (i + 2 > i)`. The second compare keeps it exact at the type's top, where
i + 2 wraps. Fixture ivtest/fill_gen_iv.mlir (md5 38956f3d...); fe_pstore_check proves the pair.

**Checks.** RTL against the C PASS 5/5 plain / flow / flow500. RTL cycles at 500 ps per arc: 806, against storegen's 715
(+12.7 %). The RTL model had misjudged this ring before, so it was routed anyway.

**Routed** (storegen's request with the fixture swapped, ivtest/suite13t_s5a_v21sgiv.sh, worktrees at 51fc0a47e5, nextpnr
a18 8eb763d9512916cd; results ivtest/results/1-4): 4 / 4 PASS, draws 4/4 rule-CLEAN, EQUIVALENT, ffmux-clean.

| seed | IV-test (sdf) | storegen | change | P | storegen P |
|---|---|---|---|---|---|
| 1 | 1434 (f1c22653) | 1260 | +13.8 % | 24860 | 19624 |
| 2 | 1350 (3a9732c7) | 1260 | +7.1 % | 23223 | 20732 |
| 3 | 1392 (1d1d8db4) | 1242 | +12.1 % | 24742 | 19847 |
| 4 | 1392 (250fdd1d) | 1206 | +15.4 % | 24537 | 19341 |

Mean **+12.1 %** call latency and +22.6 % P against storegen: slower on every seed. The RTL-500 model's +12.7 % was right
this time.

**Why it is slower (s1's cycle_wire).** The ring is longer: P 24860, 57 arcs, against 19624 and 53. It no longer runs
through uandi2. It now runs through i's forks:
- the extra consumer (the guard `i + 2 > i` reads the trip's i) widens i's fork;
- i's value needs a storage link with two stages (ulink_n60__1.many) to reach the add;
- the cycle closes through two fork acknowledge trees (ufork23 and ufork5) back to the loop's mux.

Removing a unit from the request path does not shorten the ring if it adds a consumer, and with it a fork arm and its
acknowledge, to the value the ring carries.

Not adopted: v21sg's form stands. The ~8 % gap to the hand form stays open. The hand form tests i + 2 < n with no guard,
which is exact only where i + 2 cannot wrap (fill's declared range), so part of the gap is the price of exactness over
the type. Not tried: comparing i against a loop-invariant n - 2, which adds one consumer of i, not two.

## ADOPTED (2026-12-06, after v21sg's RESULT; "a fix is just fixed": no knob)

- **bdc/fe_predicate.py:** store loops always take the store form. FE_PRED_STORE is gone.
  - FE_PRED_STORE_NEG=1 is the negative control.
  - FE_PRED_STORE_FALLBACK=1 is frontend.sh's own fallback switch, used when bdc would not take the pair or an LSQ
    appears.
- **bdc/emit.py:** pstore_rewrite runs whenever BDC_MEM_2PORT does, and BDC_PSTORE is gone. BDC_MEM_BANK went the same
  way (research/data/bank RESULT).
- **cloud/fixtures/frontend/fill** is now the store form, c682beac (as the A/B routed it). research/data/autorw/
  cache_v11.tsv has its "none" row.
- **Checks (adopt.txt):**
  - flow emission is byte-identical on all 111 fixtures; only the two new forms differ;
  - the frontend remakes fill_gen and fill_gen_neg byte for byte;
  - the proof negative falls back;
  - RTL against the C: PASS 5/5 plain / flow / flow500 (cycles 178 / 352 / 715, as before); the negative control
    FAILS 3/5.
- The scripts above (fesp.sh, rtl.sh) ran at 51fc0a47e5 with FE_PRED_STORE=1 / neg and BDC_PSTORE=1. At this tree they
  need FE_PRED_STORE_NEG=1 for the negative, and nothing else.
