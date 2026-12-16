# Rewrites that work with unrolling (unrw helper, 2026-12-03)

PROGRAM 2026-12-03 02:30 / 03:00 (owner): unrolling's counted-loop gain is real; make the proved loop-test rewrites fire
on unrolled IR, add the exit-test rewrites unrolling calls for, then judge per loop shape again. The unroll A/B
(suite13t_s5a_v15u2, BDC_FE_UNROLL=2 fixtures in cloud/fixtures/frontend_unroll2/) lost every plain_pass /
plain_route_tv rewrite and kept eq2_pass only on copy 1 of collatz / collatz64.

Toolchain for every route here: cells/verify/toolchain.sh all ok, nextpnr-xilinx sha256 6e5d224472232d5d (the
cluster's binary since 2026-11-18). Flow: research HEAD cdd3e74a49 (bdc/ and cells/ identical to cc976908eb, the
commit suite13t_s5a_v15u2 was filed at). Local first route of collatz s1 with v15u2's own memo reproduced the farm's
it_0 byte for byte (sdf 446f2bc6), so local and farm numbers below are one flow.

## A. Why formal's passes refuse the unrolled IR (run: formal/tools-A/rewrite/auto_rewrites.sh, BDC_AUTO=1 BDC_RING_FUSE=0)

Every default fixture's counted loop tests `cmpi slt (i + 1), n`. fe_unroll.py runs indvars WITH a data layout after
the unroll, so LFTR rewrites the unrolled loop's exit to an equality on the counter after its step against the trip
bound: `cmpi ne (i + 2), m`, m = n - (n & 1) (`subi n, andi(n, 1)` in the preheader, on the loop's ring through a mux);
plus a remainder copy guarded by `n & 1 != 0` and a guard `n - 1 <u 1` skipping the unrolled loop. The matchers:
plain_pass (ring_dec.py --plain) wants `cmpi slt` on a 2-way fork of `addi I, 1`; plain_route_pass (ring_dec_route.py)
`cmpi slt|ult` on `addi I, 1`; plain_const_pass `ult(i + 1, c)` with c constant; eq2_pass `cmpi eq (.., 1)` on an update.
On the unrolled fixtures all four print "no match" (A/A_run.log, scratch /tmp/bot/runs/unrw/A):

| kernel | default fixture (md5) -> pass | unrolled fixture (md5): the test | why no match |
|---|---|---|---|
| xorshift | 601170a0 plain_pass PROVED | 034b3d62: `cmpi ne (i+2), m` (bb3 cmpi2) | predicate ne (not slt/ult), step 2 (not 1) |
| countloop | edcfff62 plain_pass PROVED | a5d1e922: same shape | same |
| twoloops | 75d3430c plain_pass PROVED | 631b0e53: loop 1 same; loop 2 `ne (j+2), extsi(m9)` | same; loop 2's bound is an i9 ring extsi'd at the test |
| quadrec | 769ce794 plain_pass PROVED | 0f09522b: same shape | same |
| horner | 1899a2c8 plain_pass PROVED | 5c808b3e: same shape | same |
| varshift | 7c652eb0 plain_pass PROVED | f1323093: same shape | same |
| brhash | cbb11a70 plain_route_pass PROVED (memo: A34's plain_route_tv) | 8acf9197: `ne (i+2), m`, m through 21 routing channels (two if/else diamonds per trip) | same |
| collatz | eb4865d5 eq2_pass PROVED | 384f9e10: copy 1 `step(n)==1` (bb1), copy 2 `step(n1)==1` (bb2) | eq2 proves copy 1; run again it matches copy 2 but eq2_check REFUSES ("normal forms not the same graph"): its plan_out took the FIRST `x == 2` test, copy 1's (planner bug, R2 below) |

## B. The rewrites on unrolled loops

Two placements, both exact for EVERY value because x -> x + c is a bijection mod 2^w: `(i + c) != m <=> i != m - c`
(no entry invariant, no INT_MAX case -- simpler than slt's plain move):

1. **Handshake level (used in D):** `research/tools/unrw/ne_route.py IN OUT [--all]` = formal's ring_dec_route.py with
   predicate ne/eq (either order) and any constant step: the bound class carries m - c (each entry gets `addi e, -c`),
   the test reads i before the add. Matches xorshift, countloop, twoloops (loop 1), quadrec, horner, varshift, brhash
   (class of 21), nested (inner c=2 and outer c=1), nest3 (outer). Refuses twoloops loop 2 / fold64 (bound = extsi of an
   i9 ring: carrying m - c in i9 needs a range fact). Outputs: `u2/K.mlir`; memo `cache_u2rw.tsv` (cache_u2.tsv with
   those 9 rows -> ne_route, "unproved-rtl", + collatz -> C).
   **RTL against the C** (`research/tools/unrw/rtl_check.sh`: rtl_bench.sh, suite_one.sh's vectors / oracle, v15's
   BDC_* knobs): xorshift 19/19, countloop 10/10, twoloops 11/11, quadrec 10/10, horner 11/11, varshift 10/10, brhash
   10/10, nested 11/11, nest3 12/12 PASS. Negative controls: xorshift with -1 for -2 FAIL (hang, 3/19); countloop with
   0 for -2 FAIL 3/10.
2. **LLVM level (frontend; the owner's "inside the pipeline"):** `research/tools/unrw/pre_inc_test.py` as
   bdc/frontend.sh step 4f, `BDC_FE_PREINC=1` (patch `frontend_exitmerge.patch`, with 4e below; unset = byte-identical).
   `icmp ne (add x, C), m` with m loop-invariant -> `icmp ne x, m - C`, m - C in the preheader. Moves the same tests
   AND twoloops loop 2 and fold64 (Dynamatic's bitwidth pass then sizes m - C itself). Fixtures: scratch
   /tmp/bot/runs/unrw/B2/K/. RTL against the C: xorshift 19/19, countloop 10/10, twoloops 11/11 (both loops moved),
   quadrec 10/10, horner 11/11, varshift 10/10, brhash 10/10, fold64 10/10, nested 11/11, nest3 12/12 PASS.
   Same graphs as (1): with names normalised, xorshift and quadrec are op-for-op identical to ne_route's output,
   countloop / horner / varshift / brhash / nested differ by 1-2 ops (a constant / add placed differently), twoloops by
   its second loop's move, nest3 by two more inner tests moved. No memo and no handshake proof needed if the frontend
   step is trusted like the unroller (the BitVec identity is the whole argument) -- the cleaner home for B.

## C. One exit test per trip for unrolled data-dependent loops (collatz)

Cause: unrolled collatz is two blocks, each copy's test gating the next copy (v15u2 collatz s1 cycle, 35.0 ns per trip:
ucmpi2 3.07 ns, uaddi2 2.70, ucmpi4 (copy 2's step fused with its test) 6.15 + 2.14, two cond_br / control_merge
stages). Rolled v15 collatz s1: 13.8 ns per iteration.

**Design (speculation, pure bodies only):** `research/tools/unrw/exit_merge.py` = frontend step 4e,
`BDC_FE_EXITMERGE=1`. A loop whose blocks are a chain of copies B1 -> B2 -> .. -> Bk -> B1, each ending
`br c_i, EXIT, B_{i+1}`, copies 2..k pure (arithmetic, compares, selects, casts; no memory, call or division), becomes
one block: all copies, `any = x_1 | .. | x_k`, exit values `select x_1, v_1, select x_2, v_2, .., v_k`, one branch.
nsw/nuw/exact dropped on speculated copies. Then eq2's edit (eq2_pass.rewrite) on copy 2's test: `step(n1) == 1 ->
n1 == 2`, so both tests read n1 (beside copy 2) and the cycle is mux -> step -> step -> cond_br.
Files: `u2/collatz_em_only.mlir` (exit merge), `u2/collatz.mlir` (+ eq2 edit; the memo row); collatz64 likewise.
RTL against the C: collatz em PASS 17/17, em+eq2 PASS 17/17; collatz64: see below.
**Estimate** (from the v15 collatz s1 cycle, not a route): rolled cycle 13.8 ns, of which the step is ~4.7 ns
(uaddi0 + link + uselect0); the merged loop adds one step and one hop: ~19.5-20.5 ns per trip of 2 iterations, i.e.
~-28 % per iteration against rolled and ~-43 % against v15u2's 35.0 ns trip. D measures it.
**Coverage:** the merge applies to every unrolled data-dependent loop of the suite (frontend with BDC_FE_UNROLL=2
BDC_FE_EXITMERGE=1): collatz, collatz64, gcd (3 exit values), isprime (its inner loop; the outer has two exits),
sqrtsub, lfsrfind (3 copies), iterative_sqrt (4 copies), iterative_division, ipow, branchloop (inner), while_loop_3.
RTL against the C, exit merge alone: collatz 17/17, collatz64 18/18, gcd 8/8, isprime 18/18, sqrtsub 13/13, lfsrfind
10/10, iterative_sqrt 12/12, iterative_division 15/15, ipow 17/17, branchloop 14/14 PASS; while_loop_3 (arrays) 7/7
PASS with BDC_MEM_FASTFALL unset (rtl_bench.sh has no bd_mem_ff model; the unmodified u2 fixture fails to compile
there the same way). (exit_merge.py renumbers LLVM's numbered values after removing a block; without that, 4 of these
failed to parse.)
**Proved alternative (two blocks, both tests moved):** with `eq2_check_multi.patch` (formal's planner; Lean still
checks), eq2_pass run twice PROVES copy 2's move on the unrolled collatz and collatz64: `u2/collatz_eq2x2.mlir`,
`u2/collatz64_eq2x2.mlir`, RTL collatz 17/17 PASS. Keeps both cond_br stages on the cycle.
**What a proof of the merge needs:** see formal_requests.md R3: the speculated copies are total and pure; the select
chain returns the first exiting copy's values; one merged trip = k iterations. Per kernel, translation validation
(tv_gate.sh against the C) is the natural route. The eq2 edit inside the merged block is NOT provable by eq2_check
even patched: bdc's fusion plan fuses copy 2's test into the exit `or`.
**A second edit the merged loop calls for (found in D):** the local collatz s1 route's cycle runs through `usource3`
and `ulink_n23__7`: Dynamatic's ONE `source -> fork -> constant 1 -> fork [9]` per block now feeds both copies, so the
fork's next token waits for copy 2's readers and couples them to copy 1's. `research/tools/unrw/const_split.py IN OUT`
gives every final reader of a source-fired constant its own `source -> constant` (sink readers dropped; constants
fired by control left alone). Token level a source-fired constant is an endless stream of one value, so the forked
copies and the split ones deliver the same tokens; only the fork's synchronisation goes. collatz: `constant6 (1)` -> 8
copies, two booleans unforked: `u2/collatz_cs.mlir`, RTL PASS 17/17; negative control (copy 1's `3n+1` constant set
to 3) FAIL 9/17 (wrong values, then a hang); collatz64 (`constant9 (1 : i64)` -> 7 copies, `u2/collatz64_cs.mlir`) RTL PASS 18/18. Memo `cache_u2cs.tsv` =
cache_u2rw.tsv with collatz -> `u2/collatz_cs.mlir`.

## D. Local measurements (research/tools/suite/local_part.sh on unrw_rw_sS.sh = suite13t_s5a_v15u2.sh to the letter,
AUTO_PROVED_RW_CACHE=research/data/unrw/cache_u2rw.tsv; each part pinned to 2 CPUs as a farm task)

Toolchain: cells/verify/toolchain.sh all ok before the first build; nextpnr-xilinx sha256 6e5d224472232d5d (the farm's
binary). Seeds are suite_one.sh's seeds, the same as the farm lines compared against (v15u2: unrolled, no loop-test
rewrite; v15: rolled, proved rewrites). P is per loop trip (TWO iterations for u2 / unrw, one for v15); compare call
sums. Status 2026-12-03 18:30 UTC (stopped early on the owner's usage request):

| run | kernel | seed | status | rule | P ps | P_untrimmed | call sum ns | LUTs | v15u2 P / call / LUTs | v15 P / call | call vs v15u2 | call vs v15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| unrw_rw | collatz | 1 | PASS 4/4 | clean | 27378 | 28147 | 23472 | 1831 | 35045 / 29556 / 1859 | 13808 / 23334 | -20.6 % | +0.6 % |
| unrw_rw | collatz | 2 | PASS 4/4 | clean | 24718 | 25909 | 20850 | 1818 | 36971 / 30744 / 1865 | 13620 / 22896 | -32.2 % | -8.9 % |
| unrw_rw | collatz | 3 | PASS 4/4 | clean | 32061 | 37824 | 27156 | 2052 | 34913 / 28290 / 1820 | 16425 / 26502 | -4.0 % | +2.5 % |
| unrw_rw | collatz | 4 | PASS 4/4 | clean | 25751 | 26309 | 22254 | 1836 | 36852 / 31092 / 1853 | 15192 / 25854 | -28.4 % | -13.9 % |
| unrw_rw | countloop | 1 | PASS 4/4 | clean | 19329 | 25174 | 4560 | 4668 | 18786 / 4512 / 4078 | 17490 / 7470 | +1.1 % | -39.0 % |
| unrw_rw | countloop | 2 | PASS 4/4 | clean | 23029 | 23029 | 5196 | 4034 | 21948 / 5304 / 4732 | 15623 / 6732 | -2.0 % | -22.8 % |
| unrw_rw | xorshift | 1 | PASS 4/4 | clean | 19490 | 20297 | 19866 | 2913 | 21480 / 22194 / 3400 | 15448 / 29604 | -10.5 % | -32.9 % |
| unrw_rw | xorshift | 2 | PASS 4/4 | clean | 19984 | 25848 | 20094 | 3341 | 22880 / 23388 / 3312 | 18042 / 34506 | -14.1 % | -41.8 % |
| unrw_rw | xorshift | 3 | PASS 4/4 | clean | 22752 | 23909 | 22752 | 2860 | 19414 / 19614 / 2868 | 17250 / 32274 | +16.0 % | -29.5 % |

| kernel (rewrite) | seeds | call sum mean (range) ns | v15u2 same seeds | v15 same seeds | vs v15u2 geomean (range) | vs v15 geomean |
|---|---|---|---|---|---|---|
| collatz (exit merge + eq2 edit) | 1-4 | 23433 (20850 .. 27156) | 29920 | 24646 | -22.0 % (-32.2 .. -4.0) | -5.2 % (-13.9 .. +2.5) |
| xorshift (ne move) | 1-3 | 20904 (19866 .. 22752) | 21732 | 32128 | -3.7 % (-14.1 .. +16.0) | -34.9 % |
| countloop (ne move) | 1-2 | 4878 (4560 .. 5196) | 4908 | 7101 | -0.5 % (-2.0 .. +1.1) | -31.4 % |

collatz has 4 seeds; xorshift 3 and countloop 2 are NOT yet a result (CLAUDE.md: 4 seeds), only an indication.
All PASS 4/4 draws, rule clean, EQUIVALENT. LUTs: as v15u2 within scatter (collatz 1818-2052 vs 1820-1865).

What the routes show:
- **counted loops: the ne move buys little.** The moved test `cmpi ne i, m-2` is NOT short on the route: its line is
  13-15 elements (5.2-6.5 ns; xorshift s1 cmpi2 6473 ps, countloop s1 5194 ps), as long as the fused add + test was in
  v15u2 (6.1 / 5.5 ns). Its size is "bound by E" at the steer LUTs of the cond_brs it feeds (lines_*: `bound by E
  ucond_br15.u$LUT5/A1`, `ucond_br18.u$LUT5/A2`), plus A'j bumps from the body's adds: the condition's request must
  reach every steered cond_br after the condition (a fork [7] across the fabric) and the data it steers. The shipped
  cycles are now cmpi2 -> cond_br -> link -> fork -> cmpi2 (the condition broadcast), not the counter's add. So the
  equality move is exact and cheap but not where a counted unrolled loop's time goes.
- **data-dependent loops: the exit merge recovers what unrolling lost.** v15u2's two-block collatz trip (35.9 ns mean)
  becomes one block, 27.5 ns per two iterations (13.7 ns per iteration against v15's 14.8): call sum -22 % against
  v15u2, -5 % against rolled v15 (one seed of four worse than v15). Below the C estimate (19.5-20.5 ns per trip): in
  3 of 4 seeds (s2, s3, s4) the shipped cycle runs through Dynamatic's shared `source -> fork` of the constant 1
  (usource2 / ufork6, usource3 / ufork7) that both copies read -- what const_split.py removes (C above; RTL PASS; not
  routed: farm_draft_suite13t_s5a_v15u2cs.sh). s3 (P 32061, 44 trims) is the worst and has both source forks on it.

Still running when stopped (local, no new launches; results land in $SHARED/local_parts/unrw_rw/K_S.result, logs
/tmp/bot/runs/unrw/logs/unrw_rw_K_S.log, parts /tmp/bot/runs/unrw/lp/unrw_rw/K_S): countloop 3 (CPUs 46,47),
countloop 4 (44,45), xorshift 4 (40,41). `python3 /tmp/bot/runs/unrw/table2.py` prints the table above with them.
The const_split local runs (unrw_cs, collatz 1-4) were queued and cancelled before starting.

## Judgement on the unroll switch (BDC_FE_UNROLL=2)

Adopt it only per loop shape, not globally, and not yet on these data. Counted loops: unrolling alone (v15u2) is the
gain (countloop -35 %, xorshift -31 % call sum against v15 on the farm's 4 seeds) and the ne move adds little on top
(above), so for counted loops the switch stands on v15u2's own A/B. Data-dependent loops: unrolling alone LOSES
(collatz +21 % call sum against v15); with the exit merge it is about even with rolled (-5 %, 4 seeds, one seed worse),
and const_split may make it a gain -- unmeasured. Needed before adopting it for data-dependent loops: (1) the
v15u2cs farm A/B (8 tasks) or the whole-suite v15u2pe A/B (84 tasks; predictions written in both drafts); (2) formal
R3 (or a per-kernel tv_gate) for the exit merge, which is unproved; (3) countloop 3-4 and xorshift 4 from the runs above
to close the counted-loop comparison.

## The whole set as fixtures (for a farm A/B)

`fixtures/K/comp/*.mlir` (21 kernels): bdc/frontend.sh BDC_FE_UNROLL=2 BDC_FE_EXITMERGE=1 BDC_FE_PREINC=1 with the
patch applied (scratch tree /tmp/bot/runs/unrw/fe_tree). Each equals the fixture checked above (B2 or C2), so all 21
passed RTL against the C. Memo `cache_u2pe.tsv` = cache_v11.tsv + 21 rows: formal's auto_rewrites.sh (b576246d35 +
eq2_check_multi.patch) matches nothing on them (the moves are already in; collatz's eq2 refused, the test is fused
into the exit `or`), so the rows are none, except collatz / collatz64 -> `u2/K.mlir` (the eq2 edit, unproved).
`farm_draft_suite13t_s5a_v15u2pe.sh`: suite13t_s5a_v15u2.sh with these fixtures and memo -- a DRAFT, not filed.

## E. Formal request texts

`formal_requests.md` (R1 ne/eq plain move as a pass; R2 the eq2_check planner patch; R3 exit merge + eq2 inside it).

## Files

- research/tools/unrw/ne_route.py, pre_inc_test.py, exit_merge.py, const_split.py, rtl_check.sh
- research/data/unrw/cache_u2rw.tsv (D's memo), cache_u2cs.tsv (+ const_split on collatz / collatz64), cache_u2pe.tsv,
  u2/*.mlir (incl. collatz_cs / collatz64_cs), farm_draft_suite13t_s5a_v15u2cs.sh, farm_draft_suite13t_s5a_v15u2pe.sh, frontend_exitmerge.patch (bdc/frontend.sh steps 4e / 4f),
  eq2_check_multi.patch (claude/formal formal/tools-A/rewrite/eq2_check.py), formal_requests.md
- local requests (not farm requests): /tmp/bot/runs/unrw/req/unrw_rw_s{1..4}.sh; parts under /tmp/bot/runs/unrw/lp,
  state under $SHARED/local_parts/unrw_rw
