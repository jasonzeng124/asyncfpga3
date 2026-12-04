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
