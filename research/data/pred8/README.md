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
