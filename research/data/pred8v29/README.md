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

## The A/B (2026-12-16 07:0x UTC): K = 8 against v29's K = 4, call latency at ship (lat_call_sum_ns)

results_local.txt (every line); nextpnr npnr_a18 8eb763d9512916cd; flow v29 at ad0d044d93; caps 128 for the
cap-dependent kernels; control = v29's routes (control_v29.txt, tripcut_a). Every K = 8 route that built PASSED 4 / 4
draws, rule-clean, bits EQUIVALENT, ffmux-clean.

| kernel | seeds | K = 8 / v29 | range | prediction |
|---|---|---|---|---|
| collatz | 4 | -23.0 % | -21.0 .. -25.4 | -8 .. -18 (beyond: the caps) |
| collatz64 | 4 | -19.3 % | -17.4 .. -22.1 | -8 .. -18 (beyond) |
| sqrtsub | 4 | -19.0 % | -13.1 .. -25.1 | -5 .. -15 (beyond) |
| iterative_division | 4 | -28.1 % | -25.5 .. -29.0 | -5 .. -15 (beyond) |
| while_loop_3 | 4 | -14.5 % | -13.4 .. -16.7 | +10 .. +30 (**wrong sign**) |
| ipow | 3 (s3 BUILD-FAILED) | -5.9 % | -5.1 .. -6.6 | +5 .. +15 (**wrong sign** at 128; at 64 s1 was +24.7 %) |
| branchloop | 4 | +0.6 % | -2.7 .. +7.0 | -5 .. +8 (held) |
| isprime | 0 | not judged | -- | 0 .. -10 |
| gcd | not run in this A/B | -- | -- | (v21: no legal placement at K = 8; at v30's caps 128 its p8 form PLACES: audit T266 built gcd s1 K = 8, PASS 4 / 4 rule-clean EQUIVALENT, 2436 ns against x2's 2394 (+1.8 %, so x2 ships); v30 tries it on every seed and may ship it where it wins, a form no A/B measured; gcd is outside the headline) |

- ipow s3: "Unable to find legal placement" for a sliced multiplier's DSP48E1 (48 / 80 DSPs: the cascades, not the count).
- isprime: all 4 passed the size search (P 108-112 ns against 134-139 at K = 4) and the final equivalence, then hit the
  part's 6 h limit inside the draws (each K = 8 draw ~10x the K = 4 draw's simulation CPU); rerun with 12 h running.
- Our GLS edge on collatz s1 K = 8 (edges_local.txt): 7296 ns against v29's 9912 (-26.4 %), edge / ship 0.897.

## Flow v30 declared (2026-12-16): p8 tried by measurement, caps 128

Flow v30 = flow v29 + (1) research/tools/suite/suite_x4.sh tries every other form the frontend makes of a kernel, in
the order x4 then p8 (cloud/fixtures/frontend_p8: step 4e at FE_PRED_K=8), after a PASSING default route with rw=none,
and ships a form only if it PASSES with a smaller lat_call_sum_ns than the route shipping so far (and is rule-clean
where that route is); (2) bdc/emit.py's MAX_FUSE_NODES / RING_FUSE_MAX default 128 (was 64). No kernel has both an x4
and a p8 form today. Nothing here names a kernel; no knob is added.
- On the A/B above, by-measurement ships K = 8 on collatz, collatz64, sqrtsub, iterative_division and while_loop_3 at
  every seed, ipow on 3 of 4 (s3 fails placement: x2 ships), branchloop on 3 of 4 (by <= 2.7 %); isprime as its rerun says.
- **What it changes nothing on** (v30_adopt/checks.txt): emission old code against new is byte-identical on all 63
  (MLIR, BDC_* knob set) pairs of v29's 229 shipped specs and on every x2 / x4 form and the 3 cap-independent p8 forms
  (140 / 146); the 6 that differ are the cap-dependent p8 forms, and for all 9 p8 forms the new default builds what the
  A/B built with the caps in its environment (none falls back). suite_x4.sh equals v29's (and pre-v29's under
  X4_ALWAYS=1) on every x4-only stub case.
- Costs: a predicated kernel's task runs a second flow (as an x4 kernel's does since v25). isprime's K = 8 GLS draws are
  ~10x its K = 4 ones: set farm `time` for isprime from that, not from v29's history.
- Request bodies from v30 on must save the p8 run too (`for T in "" _u4 _p8`, N=p8, D=$OUT/p8), and the spec makers
  (research/data/tripfuse/mk_cut_specs.sh, mk_comp_specs.sh) now take form=p8 -> p8/auto with the frontend_p8 MLIR.

## Dynamatic's K = 8 route without an edge: that seed is compared both without p8 (2026-12-17 ~02:55 UTC)
Dynamatic's ipow s1 and s2 on the K = 8 input are BUILD-FAILED: nextpnr 6e5d224472232d5d cannot legalize a cascaded
`muli` DSP slice (48 of 80 DSP48E1 used, so not capacity; our ipow s3 K = 8 failed the same way and ships v29's route).
v29's rule (a failed Dynamatic route is left out of Dynamatic's mean only) would then average our K = 8 routes against
Dynamatic's v29-form routes (the ipow row read 0.369 on 2 / 1 routes). assemble_v30.sh now compares such a (kernel,
seed) both without p8: v29's pair for that seed on both sides (PROGRAM: "or with both without it"), listed at the
table head and in headline38/p8_bothwithout.txt. A run still going is not this case (MISSING). Decided on s1 / s2,
before Dynamatic's ipow s4 landed; the rule does not look at s4.

## Flow v30's headline, p8 part complete (2026-12-17 18:15 UTC): 0.829 over 37 kernels (v29 0.856)
research/data/headline38/table_v30s.txt (assemble_v30.sh): every p8 (kernel, seed) paired, ours (npnr_a18
8eb763d9512916cd) against Dynamatic on the same K = 8 input (image nextpnr 6e5d224472232d5d), 4 / 4 seeds each:
collatz **1.279** (v29 1.501), collatz64 **1.453** (1.600), sqrtsub 1.123 (1.342), iterative_division 0.981 (1.130),
while_loop_3 0.780 (1.064), branchloop 0.857 (1.045), ipow 0.352 (0.387; s1 / s2 both without p8, Dynamatic's K = 8
BUILD-FAILED; s3 v29's pair, ours BUILD-FAILED; s4 0.278). The table's PARTIAL is v29's (digitsum s1 ours, fold64 s2-4
Dynamatic). Against Dynamatic's faster form per (kernel, seed) (table_v30best.txt, NOT the headline): 0.840; there
branchloop 1.030, while_loop_3 0.855, ipow 0.380 -- Dynamatic's K = 8 is slower than its K = 4 on those, so part of
their form-matched gain is Dynamatic's loss on the K = 8 input. Above 1.5x: countloop 1.560, fold64 1.626, quadrec
1.641, varshift 1.725 (no p8 form; see research/data/unroll8). Dynamatic's iterative_division s3 ran locally at
DYN38_J=4 (OK, 5077 ns); request dynedge38_p8 (filed for it, never picked up) is withdrawn.
