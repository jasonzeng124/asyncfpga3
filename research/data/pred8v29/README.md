# pred8v29: K = 8 predication on flow v29 -- should the flow try it by measurement, as it tries x4?

**Why (2026-12-15).** Flow v29's headline row (research/data/headline38/README.md) has 6 kernels above 1.5x Dynamatic at
the GLS edge; two of them, collatz 1.501 and collatz64 1.600, are step 4e's predicated loops at K = 4. The 12-06 A/B of
K = 8 (research/data/pred8, flow v21, before trip fusion) measured collatz -10.0 %, collatz64 -14.4 %, sqrtsub -10.2 %,
iterative_division -14.2 %, isprime -5.7 %, and losses on branchloop +3.5, ipow +10.6, while_loop_3 +23.6 %; K stayed 4
because no structural criterion separated the two groups (iterations per call, a property of the input, does). Flow
v29 since settled the same question for counted loops by measurement (suite_x4.sh routes x2 and x4 and ships the faster
rule-clean PASS; nothing names a kernel), so the criterion is no longer needed: the flow can try K = 8 the same way.
This part asks whether K = 8 still pays under v29 (trip fusion makes a K = 4 trip one fused region; K = 8 doubles it).

**Fixtures.** cloud/fixtures/frontend_p8/K/comp/handshake_transformed.mlir for the 9 kernels step 4e predicates:
HEAD's bdc/frontend.sh with FE_PRED_K=8 (research/data/pred8/fe8.sh's recipe, /tmp/bot/p8/fe8.sh), byte-identical to
research/data/pred8/fixtures (md5.txt there); with FE_PRED_K=4 the same recipe reproduces cloud/fixtures/frontend's
collatz and sqrtsub byte for byte, so the frontend has not changed under these fixtures. All 9 DIFF from K = 4, no LSQ.

**The part** (pred8_v29.sh, run locally: the farm runner has been silent since 12-14 09:34 UTC): flow v29's request
body (x4all_a's from `set -uo pipefail`, the four v29 knobs dropped since they are the code, a v29 code check), 2 cores
per task, suite_one.sh with SUITE_TAG=p8 on the K = 8 fixture. Tasks 1-32: branchloop, collatz, collatz64, ipow,
iterative_division, sqrtsub, while_loop_3, isprime at K = 8, seeds 1-4. Tasks 33-36: isprime at K = 4 (no v29 request ran
isprime). gcd is left out: at K = 8 it found no legal placement on any seed (v21p8; area). Control for the other 7:
v29's own K = 4 route of the same (kernel, seed), tripcut_a (control_v29.txt; same code, the v29 adoption rebuilt
specs to their sdf).

## PREDICTION (2026-12-15 ~20:20 UTC, before any K = 8 build at v29)

Reasoning: v29 collatz s1 (cycsplit_v29s1.txt): P 24114 ps per K = 4 trip = chain 15771 (the fused region's line: about
3.9 ns per step) + wire 6249 + other 2094 (about 8.3 ns per trip, which K = 8 pays once per 8 steps instead of per 4).
If the K = 8 trip is one region with twice the chain: 8.3 + 31.5 = 39.8 ns per 8 steps against 48.2, -17 %. If the
fusion cap (MAX_FUSE_NODES 64; collatz's K = 8 body is 92 instructions) splits it, one more stage on the ring (~2-3 ns):
about -12 %. Calls add fixed costs and the exit trip's wasted copies.
- collatz, collatz64: call latency sum -8 .. -18 %, central -12 %.
- sqrtsub, iterative_division: -5 .. -15 %.
- isprime: 0 .. -10 %.
- branchloop: -5 .. +8 %. ipow: +5 .. +15 % (8 multipliers). while_loop_3: +10 .. +30 % (few iterations per call).
- Every K = 8 route that builds PASSES its 4 draws rule-clean, EQUIVALENT.
- If adopted by measurement (K = 8 ships where it is faster), with Dynamatic on the same K = 8 input (its clock about
  doubles as its cycles halve: within +-5 % of its K = 4 call time): collatz 1.501 -> 1.30-1.45, collatz64 1.600 ->
  1.38-1.50 at the GLS edge.

**Memo rows.** The flow runs with AUTO_PROVED_RW=cache, which stops on a fixture its memo does not know (every K = 8
task did, at 19:25 UTC, in its first seconds). As for the x4 fixtures (rows "unroll4") and the K = 4 predicated ones
("predicate"), the 9 K = 8 fixtures get rows "none ... pred8" in research/data/autorw/cache_v11.tsv: no proved rewrite,
the fixture as it is. The isprime K = 4 control (tasks 33-36) has its row and was not affected.

## 2026-12-15 22:25 UTC: the fusion cap cuts the K = 8 trip -- the rest of the part runs at caps 128

- First K = 8 routes at the default caps (MAX_FUSE_NODES / RING_FUSE_MAX 64; call latency sum against v29's K = 4 route):
  collatz s1 9288 / 10938 (-15.1 %), s2 9108 / 11172 (-18.5 %); collatz64 s1 30882 / 30864 (+0.1 %); iterative_division
  s1 5364 / 7554 (-29.0 %); branchloop s1 5424 / 5466 (-0.8 %), s2 5322 / 5388 (-1.2 %); while_loop_3 s1 792 / 918
  (-13.7 %, predicted a loss); ipow s1 3240 / 2598 (+24.7 %). All PASS 4 / 4 rule-clean, EQUIVALENT.
- **Why collatz64 gained nothing:** its K = 8 cycle (auto/cyc_0.txt) runs through 6 fused regions (uselect5, uselect9,
  uselect13, uori6, uselect0, uselect1) with links between them: inter-wire 21.3 of 56.1 ns. At K = 4 the trip was 2
  regions (tripfuse README: 17 -> 2); at K = 8 the 64-node cap cuts it. collatz's K = 8 trip is cut the same way and still
  gained.
- **The caps at 128** (BDC_MAX_FUSE_NODES=128 BDC_RING_FUSE_MAX=128, the existing overrides): collatz / collatz64's K = 8
  netlist goes from 43 links to 10; the first routes' P: collatz s1 34524 (39641 at 64; v29 K = 4: 48228 per 8 steps),
  collatz64 s1 42376 untrimmed (56089 at 64; v29 55698 per 8 steps).
- **What caps 128 change elsewhere: nothing that ships.** capdiff_run.sh / capdiff_128.txt: bdc's emission of every
  suite kernel's base, x4 and K = 8 forms (83) at the default caps and at 128: 77 byte-identical (every base and x4 form,
  and the K = 8 forms of branchloop, iterative_division, while_loop_3); the 6 that differ are K = 8 forms (collatz,
  collatz64, gcd, ipow, isprime, sqrtsub). So the candidate is "K = 8 tried by measurement, with caps 128", and caps
  128 alone changes no route built today.
- **The part from here:** the 5 affected tasks in flight at 64 were stopped (collatz s3, collatz64 s2, ipow s2, isprime
  s1 / s2); every affected task (collatz, collatz64, ipow, isprime, sqrtsub, all seeds) runs at caps 128 as local part
  pred8c128 (same request body, the two variables in the task's environment); branchloop, iterative_division and
  while_loop_3 stay in pred8_v29 (their K = 8 emission does not depend on the cap). The cap-64 rows above are kept as
  the record, not the candidate.
