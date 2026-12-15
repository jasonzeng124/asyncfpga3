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
