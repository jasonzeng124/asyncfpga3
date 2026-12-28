# Unrolling: counted loops into the flow with no knob (PROGRAM, owner 2026-12-04 16:00 UTC, item 1)

`counted_only.patch` (bdc/fe_unroll.py, bdc/frontend.sh) is for the first flow version after v18. It is not landed:
bdc is flow code, frozen while v18's parts and resumes take the head.
- **frontend.sh:** step 4d always runs, with N = 2. The knob BDC_FE_UNROLL is gone (research/tools/unrw/ne_route.py
  still sets it; it is now ignored).
- **fe_unroll.py:** an innermost loop whose backedge-taken count SCEV cannot compute (`opt print<scalar-evolution>`:
  "Unpredictable backedge-taken count", a data-dependent exit) is kept rolled, by the same llvm.loop.unroll.disable
  marker the outer loops get.
  - So only counted loops unroll: one exit test per two iterations, plus the remainder.
  - Data-dependent loops wait for the predicated form (research/data/unroll_collatz/). The unroller would put an exit
    test and a steer in every copy of them.

**What it changes (`counted_only_class.txt`):** the patched frontend run on all 111 kernels under build/frontend,
2026-12-04, compared with cloud/fixtures/frontend/ (DEFAULT) and cloud/fixtures/frontend_unroll2/ (UNROLL2, v15u2's
fixtures). The knob run and the no-knob run are identical on all 111.
- **12 kernels: byte-identical to their v15u2 fixture** (unrolled as in the A/B): brhash countloop fold64 horner
  iterative_sqrt lfsrfind nest3 nested quadrec twoloops varshift xorshift.
- **9 kernels: byte-identical to today's default** (kept rolled now; v15u2 unrolled them LLVM-style): branchloop
  collatz collatz64 gcd ipow isprime iterative_division sqrtsub while_loop_3.
  - In the v15u2 A/B, collatz +23.5 % and collatz64 +14.7 % were losses this avoids.
  - ipow -22.8 %, and isprime and sqrtsub ("gained more than predicted"), were gains it gives up until the
    predicated transform.
- **2 non-suite kernels unroll** (sum3, test_memory_12: no suite vectors, so never built by the flow). HEAD's
  fe_unroll unrolls them identically.
- **The other 88: unchanged** (default).
- So for the suite the change is exactly checked fixtures: v15u2's 12 (RTL against the C, research/JOURNAL.md
  2026-11-30; countloop re-run here: PASS 10/10) and the 9 defaults.

**Landing recipe (the first flow after v18):**
1. Apply counted_only.patch.
2. Copy cloud/fixtures/frontend_unroll2/K/comp/ over cloud/fixtures/frontend/K/comp/ for the 12. The patched frontend
   reproduces them byte for byte.
3. Add the 12 kernels' rows of research/data/autorw/cache_u2.tsv to the flow's proved-rewrite memo.
4. Re-check by the usual A/B on that version, gcd included (PROGRAM item 1). The A/B's control is v18's same
   (kernel, seed).

## RESULT: the A/B on flow v19 (suite13t_s5a_v19u_1..4, done 2026-12-05 12:10 UTC; nextpnr npnr_a18 8eb763d9512916cd)

The 12 kernels x seeds 1-4 on flow v19 (unrolled), each against flow v18's same (kernel, seed). 47 of 48 tasks PASS 4 / 4
m50 draws rule-CLEAN, EQUIVALENT, ffmux-clean; twoloops s1 PNR-TIMEOUT (nextpnr's in-place sizer: the rule 81.6 % of the
task's 6 h; refiled on resources only as suite13t_s5a_v20_tl1). Call latency (lat_call_sum_ns) v19 / v18:

| kernel | mean | per seed (s1..s4) | LUTs | task wall |
|---|---|---|---|---|
| xorshift | **-45.3 %** | 0.600 0.560 0.519 0.510 | x1.95-1.97 | 0.36-0.58 |
| countloop | **-42.4 %** | 0.590 0.600 0.533 0.583 | x2.16-2.22 | 1.19-2.92 |
| quadrec | **-37.3 %** | 0.611 0.654 0.764 0.478 | x1.90-1.96 | 0.87-2.09 |
| twoloops | -36.3 % (n=3) | PNR-TIMEOUT 0.657 0.600 0.653 | x2.49-2.50 | 2.12-2.21 |
| horner | -35.5 % | 0.601 0.647 0.688 0.643 | x2.27-2.35 | 2.13-2.32 |
| lfsrfind | -26.2 % | 0.736 0.782 0.716 0.715 | x1.40-1.41 | 0.57-1.32 |
| nested | -25.7 % | 0.766 0.736 0.748 0.724 | x2.12-2.15 | 1.01-2.74 |
| fold64 | -17.0 % | 0.852 0.820 0.800 0.849 | x2.61-2.63 | 0.98-2.26 |
| varshift | -11.8 % | 0.779 0.934 0.903 0.910 | x2.58-2.66 | 1.13-8.86 |
| brhash | -11.7 % | 0.854 0.863 0.882 0.933 | x2.69-2.71 | 1.36-2.87 |
| iterative_sqrt | -10.9 % | 0.935 0.872 0.859 0.899 | x1.56-1.64 | 0.28-1.33 |
| nest3 | -7.3 % | 0.929 0.938 0.932 0.911 | x1.51-1.52 | 0.64-1.53 |

- **Geomean over the 12: -26.8 %** (predicted -20 %, range -12 .. -30: inside). No kernel's mean is worse than +5 %; every
  one of the 47 pairs is faster (worst 0.938, nest3 s2). Flow v19 keeps unrolling (it landed with it; this is its A/B).
- **Against the prediction:** inside the range; every task PASS rule-clean was predicted and twoloops s1 is a PNR-TIMEOUT
  (rule-bound, as v18pr's gcd s3 / isprime s1). xorshift -45.3 % (local s1 -40.0 %), countloop -42.4 % (v15u2 -35.9).
  LUTs x1.40-2.71, task wall median x1.39 (0.28-8.86; varshift s2's 8.86 is the outlier).
- v15u2's order (countloop, quadrec, xorshift, nested, lfsrfind, horner) holds roughly, each 5-15 points better on v19.
