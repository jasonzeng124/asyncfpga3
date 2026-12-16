# Ready-to-paste requests for research/ONCALL/formal.md (unrw helper, 2026-12-03)

Three requests, one call. Paths are relative to the research checkout (branch claude/research, once
research/data/unrw/ is committed). Every input is an unrolled fixture (cloud/fixtures/frontend_unroll2/K/comp/
handshake_transformed.mlir, bdc/frontend.sh BDC_FE_UNROLL=2); every output passed RTL against its C
(research/tools/unrw/rtl_check.sh: rtl_bench.sh, vectors and oracle as suite_one.sh picks them, flow v15's BDC_* knobs).
Import as auto_rewrites.sh does in the flow: BDC_AUTO=1 BDC_RING_FUSE=0, --bdc = research's bdc/.

---

## R1. The plain loop-test move for EQUALITY tests (`ne(i + c, m) -> ne(i, m - c)`), as a pass

**Why.** After LLVM's runtime unroll (bdc/fe_unroll.py runs indvars with a 32-bit data layout), LFTR writes every
counted loop's exit test as `cmpi ne, (i + N*step), m` with m = n - n mod N computed before the loop. plain_pass,
plain_route_pass and plain_const_pass match only `cmpi slt|ult` on `addi I, 1`, so on the unrolled fixtures they print
"no match" (xorshift, countloop, twoloops, quadrec, horner, varshift: plain_pass on the default fixtures; brhash /
nested: plain_route_tv). The test then waits for the counter's add on the loop's critical cycle (xorshift u2 s1: the
fused add+test `ucmpi2` is 6.1 ns of the 21.5 ns cycle; countloop u2 s1: 5.5 ns).

**The edit (untrusted, matched by structure):** `research/tools/unrw/ne_route.py IN OUT [--all]` -- formal's
ring_dec_route.py with two changes: the predicate is ne or eq (either operand order), the step any constant c.
  - test `cmpi P, F#a, B` (or `cmpi P, B, F#a`), P in {ne, eq}, any width w; F a fork (any arity) of `addi I, c`,
    c a constant (directly or through forks of it); B not a constant;
  - B's bound class: the closure of channels carrying B's token through routing only (fork, br, cond_br data,
    mux / merge data); every reader of a class channel is a routing node of the class, a sink, or the test;
  - each entry into the class (a value from outside feeding a class node) becomes `addi e, -c`; the test reads I
    (a new 2-way fork of I before the add); the test's output of F is removed.

**What to prove:** as PlainRoutePass, for every graph the structure matches: every complete run of IN from tokens on the
arguments has a complete run of OUT with the same result tokens, and vice versa (token level, every schedule).
The arithmetic side condition is NONE: for all x, m : BitVec w, `(x + c != m) = (x != m - c)` (and `=` likewise) --
x -> x + c is a bijection mod 2^w. Unlike slt's PlainPass certificate, no entry invariant and no INT_MAX case.
The class condition is the same as ring_dec_route.py's (the bound is never computed on, so carrying m - c is observable
only at the test). Suggested route: PlainRoutePass with the pointwise identity in place of the slt invariant.

**Inputs / outputs** (input md5 -> output md5):

| kernel | IN (frontend_unroll2 fixture) | OUT | tests moved |
|---|---|---|---|
| xorshift | 034b3d623b1eba8682ec303e570d2241 | research/data/unrw/u2/xorshift.mlir 5b062a8e954d47d9045baf1a103f1f37 | cmpi2 (c=2) |
| countloop | a5d1e922e1a9b1cecea58aa5d9734cbf | u2/countloop.mlir c7395f43b89febffb90e10b3411e72ef | cmpi2 |
| twoloops | 631b0e53b772f0c4bf0b48b963de0c1b | u2/twoloops.mlir 13aaefa0721e297fae8cd28963184fd7 | cmpi2 (cmpi6 refused: its bound is an extsi of an i9 ring) |
| quadrec | 0f09522b3f2acfa6b075633285dc27e5 | u2/quadrec.mlir e7709b6b10c606270df4f48e9ebc0ada | cmpi2 |
| horner | 5c808b3e4f630eabe7fc1f003f1dd9dd | u2/horner.mlir 77b20328f55bbb22c70dfc30fd3313cd | cmpi2 |
| varshift | f1323093e2a6582086b5d7ee7f0fc099 | u2/varshift.mlir 5495f26c6be14734556f7961fb941e90 | cmpi2 |
| brhash | 8acf919786bd56a1ca7317201f42e7e0 | u2/brhash.mlir 01295b5d0c87c721af7312f3681b5983 | cmpi4 (bound class of 21 channels: two if/else diamonds) |
| nested | 88647fb596d9ce9e3613d001f182f7e0 | u2/nested.mlir 7ec9b6cd7a11bdbd870875195bf731ad | cmpi3 (inner, c=2), cmpi5 (outer, c=1, class of 23) |
| nest3 | 466b274fbe218939c389ebcd7d812368 | u2/nest3.mlir e750c060643bd5ef240ed0a287a6bd42 | cmpi7 (outer, c=1) |

RTL against the C: all nine PASS (xorshift 19/19, countloop 10/10, twoloops 11/11, quadrec 10/10, horner 11/11,
varshift 10/10, brhash 10/10, nested 11/11, nest3 12/12). Negative controls FAIL (xorshift with -1 for -2: hangs,
3/19; countloop with 0 for -2: 3/10).

(Alternative placement, no graph proof needed beyond the identity: the same move in LLVM IR, bdc/frontend.sh step 4f
`BDC_FE_PREINC=1` -> research/tools/unrw/pre_inc_test.py, patch research/data/unrw/frontend_exitmerge.patch. If research
adopts that, the request shrinks to the one-line BitVec identity above; say which you prefer.)

---

## R2. Review / adopt a planner patch for eq2_check.py (two tests of the identity's shape in one graph)

**Patch:** research/data/unrw/eq2_check_multi.patch (against claude/formal b576246d35,
formal/tools-A/rewrite/eq2_check.py; the planner only -- Lean checks what it finds, as before).
  1. `plans_in` / `plans_out` yield every candidate plan (plan_in / plan_out = the first, unchanged for callers);
     `run()` tries every (IN plan, OUT plan) pair until rules_iso.py says the normal forms are the same graph.
     Why: on an unrolled collatz the first eq2_pass run rewrites copy 1's test; the second run matches copy 2's
     (`step(n1) == 1` in bb2), but plan_out picked the FIRST `x == 2` test -- copy 1's, already rewritten -- and
     the normal forms differed ("rules: 47 vs 47, NOT MATCHED").
  2. `plans_out`: when the value's fork also feeds readers outside the update's region (another test), the region and
     the test are split off it first (the shape plan_in's collapse leaves).
**Checked here** (Lean v4.35.0, formal's lake build in a detached checkout at b576246d35, standard axioms only):
  - eq2_pass run twice on research/data/autorw/u2/collatz.mlir and .../collatz64.mlir: PROVED; outputs
    research/data/unrw/u2/collatz_eq2x2.mlir (e36a865c3df5bfb908933ee222e3a63c) and collatz64_eq2x2.mlir
    (88fab0df647e1baea1f73355a7d0e61f);
  - regression: the default collatz fixture -> research/data/autorw/collatz.mlir still PROVED; eq2_pass on the default
    collatz64 fixture still PROVED, output byte-identical to research/data/autorw/collatz64.mlir.
**Ask:** apply it on claude/formal (or fix the planner your way), re-run auto_rewrites.sh with eq2_pass repeated while
it proves (as plain_route_pass is), and give the memo rows for the unrolled collatz / collatz64.

---

## R3. Exit-test speculation for unrolled data-dependent loops (collatz, collatz64)

**The edit (LLVM IR, frontend):** research/tools/unrw/exit_merge.py (bdc/frontend.sh step 4e, `BDC_FE_EXITMERGE=1`,
patch research/data/unrw/frontend_exitmerge.patch). An unrolled loop whose copies 2..k are pure (arithmetic, compares,
selects, casts) becomes ONE block: all copies computed, `any = x_1 or ... or x_k` (x_i: copy i takes the exit), each exit
value `select x_1, v_1, select x_2, v_2, ..., v_k`, one branch on `any`. Then the eq2 identity on copy 2's test
(`step(n1) == 1 -> n1 == 2`) by eq2_pass's own edit function (eq2_pass.rewrite), so neither test waits for copy 2.

**Files:**
  - IN: cloud/fixtures/frontend_unroll2/collatz/comp/handshake_transformed.mlir (384f9e10b6854f43bcbd81075a558811)
  - MID: research/data/unrw/u2/collatz_em_only.mlir (db61e5b6941831f1c75d5b17ab1132e0): the frontend's handshake with
    step 4e (exit merge only)
  - OUT: research/data/unrw/u2/collatz.mlir (e24f513da029cbbd3c1470dc44bb55af): MID + the eq2 edit on cmpi4
  - collatz64: research/data/unrw/u2/collatz64_em_only.mlir -> collatz64.mlir (same two steps)
  RTL against the C: collatz MID PASS 17/17, OUT PASS 17/17 (collatz64: see README).

**What a proof needs:**
  (3a) MID computes the C (tv_gate.sh, translation validation against kernels/collatz/collatz.c) -- or MID == IN.
       The facts it rests on: (i) the speculated copy is total and pure (no memory port, no divider, no trap), so its
       tokens are produced and consumed every trip whether or not the exit is taken, with no observable effect;
       (ii) the select chain returns the live-out of the FIRST copy whose test is true (x_1 checked first);
       (iii) one merged trip = k source iterations while no copy exits; on exit at copy i the back edge is not taken.
       A pass-level statement (any graph) would be about the LLVM-level chain -> block transform; per kernel, tv is
       the natural route since IN and MID differ in block structure (2 blocks with 2 branch stages vs 1 block).
  (3b) OUT == MID: the library identity `step(x) == 1 <=> x == 2` (collatz step, any width >= 3; already in eq2's
       library) applied to copy 2's test. eq2_check (even with R2's patch) finds no IN plan: bdc's fusion plan fuses
       the test into the exit `or` (one comp `ori(a, cmpi eq(y, 1))`), so the test is not a comp of its own. Needed:
       the identity applied to a sub-term of a fused comp (or an import with that fusion off).

---

## R4 (small; only if research files suite13t_s5a_v15u2cs). Split a source-fired constant per reader

**The edit (untrusted, matched by structure):** `research/tools/unrw/const_split.py IN OUT`: every `constant` fired by a
`source` (directly or through forks of sources only) and read through forks by k readers becomes k `source -> constant`
pairs, one per reader; a sink reader is dropped; the constant, its forks and its output of the source's fork are removed.
**What to prove:** token level, a source-fired constant is an endless stream of one value; a fork of it delivers that
stream to each reader, so k separate source -> constant pairs deliver the same token sequences to every reader, for every
schedule (only the fork's synchronisation goes). Pass-level (any graph), no side condition.
**Inputs / outputs:** research/data/unrw/u2/collatz.mlir (e24f513da029cbbd3c1470dc44bb55af) -> u2/collatz_cs.mlir
(9ff18ebf8820cf625765d06949671dba); u2/collatz64.mlir (17000919d2c76fec274307c4d98f78fa) -> u2/collatz64_cs.mlir
(eebe5e027bbcefee00c3213761a962d8). RTL against the C: PASS 17/17 and 18/18; negative control FAIL 9/17.
