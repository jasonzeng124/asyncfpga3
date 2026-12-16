# pred8: the predicated form at K = 8 copies per trip instead of 4 (2026-12-06; a probe)

**Why.** collatz64 (2.57x Dynamatic on v20's partial headline) and collatz (1.63x) are predicated loops. bdc/frontend.sh
step 4e makes them at K = 4. On the collatz testbed, K = 2 gave 9.89 ns per iteration and K = 4 gave 8.01. Counted
loops at x4 (research/data/unroll4) gave xorshift s1 -34 %.

**The knob.** bdc/frontend.sh `FE_PRED_K` (opt-in) sets step 4e's K; the default is 4. Unset, nothing changes.

**Fixtures.** fe8.sh: all 9 predicated kernels predicate x8 with no LSQ (census.txt, fixtures/, md5.txt). Step 9's
const_split runs as usual.

**RTL** (rtl8.sh, rtl/results.txt; the flow's own vectors and oracle per kernel; while_loop_3 with the memory oracle):
9 / 9 PASS in plain, flow and flow500.

**Predictor** (pred_rtl500.txt: K8 / K4 call cycles at 500 ps per arc; crude): geomean 1.069.
- Faster: collatz 0.94, collatz64 0.95, iterative_division 0.90, sqrtsub 0.92.
- Slower: gcd 1.38, branchloop 1.17, ipow 1.16, while_loop_3 1.29. These are loops with few iterations per call, where
  a trip of 8 copies wastes up to 7 of them on the exit.

The flow cannot choose K per kernel by name, so a global K = 8 is not predicted to pass an A/B. Next: local probes of
collatz64 s1 and collatz s1 at iteration 0 decide whether there is enough on the table to look for a structural
criterion for K.

## RESULT (suite13t_s5a_v21p8, farm, done 2026-12-06 11:51 UTC; tasks 31 / 32 rerun locally): rule NOT met, K stays 4

Flow v21 plus the K = 8 fixtures, nextpnr a18 8eb763d9512916cd. Tasks 31 / 32 (branchloop s3 / s4) failed on the farm in
10 s with empty logs, an infrastructure failure. They were rerun here, in worktrees at the request's commit 4ba7cdb713
(results_local/31, /32). Every route that built is PASS, draws 4/4 rule-CLEAN, EQUIVALENT. Call latency
(lat_call_sum_ns) against v20's K = 4 route of the same (kernel, seed), control_v20.txt:

| kernel | s1 | s2 | s3 | s4 | mean |
|---|---|---|---|---|---|
| branchloop | 5748 / 5742 (+0.1) | 6000 / 5418 (+10.7) | 5814 / 5610 (+3.6) | 5478 / 5496 (-0.3) | +3.5 % |
| collatz | 13788 / 15318 (-10.0) | 13176 / 14886 (-11.5) | 13542 / 15174 (-10.8) | 14142 / 15306 (-7.6) | -10.0 % |
| collatz64 | 43644 / 52308 (-16.6) | 46086 / 50952 (-9.6) | 43776 / 50142 (-12.7) | 41802 / 51474 (-18.8) | -14.4 % |
| gcd | BUILD-FAILED / 2802 | BUILD-FAILED / 2844 | BUILD-FAILED / 2856 | BUILD-FAILED / 2772 | - |
| ipow | 3552 / 3222 (+10.2) | 3564 / 3216 (+10.8) | 3600 / 3252 (+10.7) | BUILD-FAILED / 3282 | +10.6 % |
| isprime | 35088 / 37176 (-5.6) | 34422 / 38304 (-10.1) | 35856 / 37110 (-3.4) | 35472 / 36870 (-3.8) | -5.7 % |
| iterative_division | 9804 / 10560 (-7.2) | 9906 / 11250 (-11.9) | 8820 / 11244 (-21.6) | 9612 / 11484 (-16.3) | -14.2 % |
| sqrtsub | 4224 / 4692 (-10.0) | 4296 / 4752 (-9.6) | 4380 / 4716 (-7.1) | 4374 / 5082 (-13.9) | -10.2 % |
| while_loop_3 | 2004 / 1566 (+28.0) | 2040 / 1674 (+21.9) | 1914 / 1590 (+20.4) | 1884 / 1518 (+24.1) | +23.6 % |

**Geomean -3.3 % over 31 pairs.** Five tasks are BUILD-FAILED (nextpnr found no legal placement): gcd on all 4 seeds,
and ipow s4. The rule needed <= -5 % with no kernel above +3 %. It fails on both counts:
- while_loop_3 +23.6 %, ipow +10.6 %, branchloop +3.5 %;
- gcd does not build.

So a global K = 8 is not adopted, as the RTL prediction said before any route ("not predicted to pass", geomean 1.069).
The predictor got the sign right on 7 of 8 kernels (isprime: predicted +2.2 %, routed -5.7 %), and it understated
every gain.

**A structural criterion, as the rule asked:** none found in these 9.
- The kernels that gain are the long loops: collatz64, iterative_division, sqrtsub, collatz and isprime, -5.7 .. -14.4 %.
- The ones that lose run few iterations per call, so an exit trip wastes up to 7 copies.
- But iterations per call are a property of the input, not of the code. RTL cycles per call at 0 ps put sqrtsub (45,
  gains 10 %) beside branchloop (47, loses 3.5 %).
- What fails to build is area: gcd's remainder and ipow's multipliers x 8 copies. That excludes kernels that would lose
  anyway, and keeps while_loop_3 and branchloop in.
- K = 4 stays step 4e's K. The long-loop gains (collatz 1.63x -> ~1.47x, sqrtsub 1.63x -> ~1.46x, iterative_division
  1.53x -> ~1.31x, scaling v20's headline) need a criterion this A/B does not supply.
- **A hypothesis, NOT tested, written after the fact from these same 9 kernels:** the two losers by more than +3 %
  have a multiplier in the loop body (ipow; while_loop_3, `i * i < bound`). while_loop_3 and sqrtsub follow the same
  sqrt-law trip count, but only while_loop_3 has a multiplier and only it loses. branchloop (+3.5 %) has no multiplier,
  and gcd fails on area. Fitted on the A/B's own kernels, this would need fresh evidence (its own A/B) before it could
  be a rule.

## 2026-12-08: flow v25's x4 criterion (O share >= 0.5) does not transfer to K -- a negative result

research/tools/unroll/oshare.py, unchanged, on the K = 4 control routes (oshare_k4.txt). The routed winners of K = 8 have
LOW O share: collatz64 0.21-0.24, collatz 0.23-0.25, sqrtsub 0.24-0.29, iterative_division 0.26-0.29, isprime 0.27-0.34.
The loser branchloop is the only one at >= 0.5 (0.56-0.60); gcd (no build at K = 8) 0.32-0.35. The rule's latch test
finds no latch in the predicated form (every exit test is per copy, so D), which is why: in a predicated loop the per-trip
overhead the counted-loop criterion measures is not what K = 8 removes. So this is not a criterion for K (it would pick
branchloop and nothing else), and K stays 4. What still separates winners from losers is the iterations per call, a
property of the input, which T156 rules out as a selector. Lead closed unless a structural measure of the predicated
trip appears.
