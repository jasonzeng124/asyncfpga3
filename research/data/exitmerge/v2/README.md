# exitmerge v2: formal A107's Q5 refusals + Q4's widening of the latch condition (exitwide helper, 2026-12-22): PREPARED, NOT applied, nothing filed

## LANDED as flow v33 (2026-12-23, helper land4gh; research/data/v33/README.md)
- emland's research/data/exitmerge/landing/landing_v2_code.patch (v2 + formal A110's fallback (d), FE_EXITMERGE removed:
  unset or 1 passes, any other value exits 2; FE_EXITMERGE_NEG stays the negative control), plus one change: the
  rewritten IR keeps the input's `; ModuleID` line, so clang.opt.ll is deterministic (the handshake is unchanged by it).

fe_exitmerge_v2.patch (bdc/fe_exitmerge.py v2, md5 cb0e9f8f, + the bdc/frontend.sh step-4h hunk with its comment
updated) applies at HEAD ba7eeaec09 (re-cut there after the ifconv landing, step 4f; first cut at ccbf4c05ad, content
identical less hunk offsets) in place of ../fe_exitmerge.patch; fe_exitmerge_v1_to_v2.patch applies on top of
../fe_exitmerge.patch (checked at both heads: HEAD + v1 + incremental and HEAD + full give identical bdc/, diff -r). Step
4h runs after 4f (and 4d / 4e / 4c); 4f converts nothing in prime, expint or ns_search (research/data/ifconv/scan_out.txt,
and their frontend logs at ba7eeaec09), so the arm fixtures made at ccbf4c05ad are remade byte for byte (gen_fx.txt). Opt-in as v1
(FE_EXITMERGE=1); the negative controls are FE_EXITMERGE_NEG=exit / nexti as v1, and =pol (new: %go's exit constant
inverted, so the merged branch goes on looping on a trip that should leave by E1; formal's "pol" mutant). nexti cannot
fail where no live-out at E1 is the induction phi, as on both kernels v2 newly takes, hence pol.

## The change (bdc/fe_exitmerge.py's docstring is exact)
- **L3 widened (Q4).** The latch T may hold, besides its branch, one-entry phis (copies: every use of the copy reads its
  value, and the phi leaves with T) and any instructions whose opcode is add / sub / mul / shl / lshr / ashr / and / or /
  xor / icmp / select / zext / sext / trunc, with any flags. Refused, as before: udiv / sdiv / urem / srem (they fault:
  formal's ctl_T_faults), load, store, call, fence, atomics, and now also getelementptr and freeze (not on the allow-list),
  phis of more than one entry, anything else. T's branch condition may be any i1 value (v1: an icmp of the induction
  against a bound). These are the Lean's three hypotheses: T total, T writes only its own registers, %f defined in H.
- **What is kept of v1's update / bound-test detection:** only where something reads it -- FE_EXITMERGE_NEG=nexti's choice
  of the induction phi (v1's bound-test phi when there is one, else every phi of H whose T entry is `add %i, C`, through
  T's copies), and the printed line, which marks a loop v1 would not have taken with `; latch widened: OPS`. The back-edge
  phi mapping needs no detection (H's phis take their T entries from H; T's copies are replaced by their values first).
  A loop v1 took is rewritten byte for byte as v1 rewrote it, with v1's text.
- **Q5 (1):** succs() reads a block's last line only, so the kernel is written out unchanged when its function holds a
  switch / indirectbr / callbr, or any block whose last line is not a one-line br / ret / unreachable.
- **Q5 (2):** a loop is left as it is when a phi of H, T, E1 or E2 parses to another number of entries than its block has
  predecessors (phi_entries drops constant-expression entries).

## What v2 changes (scan_v2_out.txt; scan_v2.sh: research/data/exitmerge/scan.sh's 125 kernels, x2, the flow's path)
Three lanes at HEAD ccbf4c05ad (before the ifconv landing; 4f changes none of the kernels below that 4h touches) in scratch trees: base (no patch), v1, v2. Per kernel: frontend rc, handshake md5, final
IR md5 (less its ModuleID line 1, which names fe_exitmerge's temp dir), cond_br count.
- **v2 = v1 on 123 kernels** (all four), and v1 = base on the same 123 (v1 rewrites only binary_search and ns_search).
- **Changed by v2: 2 kernels**, each by the widening alone (no kernel reaches either Q5 refusal):
  - **prime** (validation row 11): T = `%7 = mul i32 %10, %10` + `%.not = icmp ugt i32 %7, %n` -- the C's `i * i <= n`
    (the update `i += 2` already sits in H). Form a (E1 = .loopexit, E2 = ._crit_edge: X dispatches on the break test).
    Handshake c35d32d4 (control a15a9076); cond_br 12 = 12 (X's dispatch steer takes the latch's back steer's place).
  - **expint** (validation row 17; no row in ours_val.tsv: no shipped route, PNR-TIMEOUT / BUILD-FAILED on all seeds):
    T = five one-entry phis + `icmp ult i32 %.03, 101` (the x > 1 leg's `i <= 100`). Form a. Handshake ee0d9663 (control
    e5a8c3bd); cond_br 57 -> 53.
  - Both: u4 / p8 forms the same as x2, and the frontend without the patch remakes both control fixtures byte for byte
    (gen_fx.txt).
- **Still refused:** kmp (both latches hold `getelementptr` + `load kmpNext[q]`), insertion_sort (the latch holds the
  body's loads and its store); the multi-block bodies (isprime, lfsrfind, iterative_sqrt) and ns_search's outer loops
  as in v1 (L1).
- **binary_search and ns_search byte-identical to v1's committed arm fixtures** (gen_fx.txt, bottom: GEN_WRITE=1
  FIXDIR=scratch v2/gen_fx.sh K x2, every file of fixtures_x2/K compared: handshake, exitmerge.txt, unroll.txt,
  predicate.txt identical; clang.opt.ll identical less line 1). So loopexit_ab's routes stand for v2 too.

## Checks
- **Q5 refusals can fire** (q5/, hand-written IR, fe_exitmerge.py run directly; q5_results.txt):
  - sw.ll: a switch in the entry jumping to E, whose phi has equal constant H / T entries. **v1 rewrites it and is
    silently wrong** (verify passes; the switch's phi entry is dropped: s = 7 returns 5 where the input IR returns 9);
    **v2 refuses** ("a terminator succs() cannot read: entry holds switch") and writes its input byte for byte.
  - ce.ll: an exit phi with a constant-expression entry. v1 aborts (KeyError 'H'); v2 leaves the loop ("a phi of E
    parses to 1 entries for 2 predecessors") and writes its input byte for byte.
- **The allow-list** (q5/latch_allowlist.txt, mklat.py): a latch holding add / sub / mul / shl (nuw) / lshr (exact) / ashr /
  and / or / xor / select (also reading %f) / trunc+zext / trunc+sext / icmp+zext / a one-entry phi is taken; udiv, sdiv,
  urem, srem, load (and its getelementptr), getelementptr alone, call, store, freeze, fence are refused. Each accepted
  output against its input (q5/latch_allowlist_diff.txt): 0 mismatches / 100000 random calls at -O0 and -O2, 14 shapes;
  NEG=exit / nexti / pol fail on the three tried (100000, 15498-47128, 15498-47128 / 100000).
- **IR-level differential of the two kernels v2 newly rewrites** (irdiff/, run.sh; the rewritten IR compiled with
  Dynamatic's clang at -O0 / -O1 / -O2 against the kernel's C compiled with -O1 -fwrapv; expected values from the C only):
  - **prime: 0 mismatches over 3218361 calls at each of -O0 / -O1 / -O2** (out_prime.txt): every n < 2^20, 2M random
    32-bit n, the squares of all 6541 odd primes < 65536 and their +-2 / +-4 neighbours and adjacent-prime products
    (i * i == n at the bound), and every n in [65535^2, 2^32) whose loop ends within 150000 trips -- **5319 of those calls
    run past i = 65535, i.e. on trips where the C's own `i * i` has wrapped** (the overflow at the bound; 534 longer ones
    skipped). The moved `mul` has no flags (unsigned, wraps in the C too); on the trip that breaks it computes (i+2)^2 off
    the C's path, never read. Harness control (base IR) 0. Mutants: NEG=exit 1629614, NEG=pol 1445434 mismatches.
  - **expint: 0 mismatches over 35466 inputs at each of -O0 / -O1 / -O2** (out_expint.txt): the inputs of a 100579-point
    grid (n, x in ranges and extremes, cand_expint.py) on which the C is UB-free (gcc -fsanitize=undefined, one fork per
    input, ubf_expint.c). 406 of them take the rewritten x > 1 leg (394 return on trip 1, 12 on trip 2; the C defines that
    leg only where it returns early: a run to the bound overflows h first). The moved op is one icmp on a copy of i + 1
    (<= 101): nothing can overflow. Harness control 0. Mutants: NEG=exit and NEG=pol each fail 325 / 406 leg calls, all
    whose expected value is not 0; the 81 others have expected value 0 and the mutants' wrong path returns an
    undef-derived value (LLVM), which read 0 there (cnt_expint.c).
  - **NEG=nexti cannot fail on either kernel**: its IR equals the arm's (less line 1) -- no live-out at E1 is the induction
    phi (prime returns a constant there, expint h * -x). NEG=pol (new) is the second must-fail mutant for them.
  - **Scratch kernels with wider latches** (irdiff/src/t_w*, out_scratch.txt; through the frontend with 4d's fallback,
    as v1's "rolled"): t_wmul (`i * i < 4000`: add, mul, icmp), t_wlcg (an LCG update s = 5 s + 3 and a counter: mul, add,
    add, icmp), t_wshx (xorshift: shl, xor, lshr, xor, or, lshr, xor, add, icmp), t_wsel (a short index: icmp, add, mul,
    add, select, ashr, xor, add, icmp), t_wovf (`for (i = 46340 - n; i * i <= 2147395600; i++) if ((a[i & 63] == x) |
    (i >= 46340)) break;`: the moved `mul nsw` overflows on the trip that breaks at i = 46340). All five rewritten by v2;
    **arm 0 mismatches / 200000 calls each at -O0 / -O1 / -O2** (t_wovf: 80090 calls leave on the overflowing trip).
    Base 0. NEG=exit 200000 each; NEG=nexti 24150-200000; NEG=pol 24150-142086, and on t_wovf it loops past the guard
    (killed after 7 min 51 s: a hang, which is its failure).
- **bdc RTL** (rtl/: research/tools/suite/rtl_bench.sh via rtl_run.sh, BDC_AUTO=1, zero delay; expected values from the C:
  oracle.sh for prime (two-word format), oracle_mem.sh for expint; both remake the committed vec.exp byte for byte):
  - prime, 30 extended vectors (rtl/prime_ext.hex: 0-15, squares of primes 25 / 49 / 121 / 10201 and their neighbours,
    primes 1009 / 10007 / 65521, 65535^2, 2^31 + 1, and composites at the top of the 32-bit range): **arm PASS 30/30**
    (5012 cycles, 1087 s); **control PASS 30/30** (5356 cycles, 925 s). NEG=exit **FAIL 8/30** (the 8 that pass never
    run a trip of the loop: the even 0, 2, 4, 2^32 - 2, and the odd 1, 3, 5, 7, where 9 > n). NEG=pol
    on the 22 of them below 2^20 (rtl/prime_small.hex, GATE_NRUNS=1): **FAIL 12/22** (all 10 odd composites fail). On the
    large ones NEG=pol runs its loop far past the bench's wait (its hang is its failure); that run was killed, and its
    "negpol_ext ... FAIL 9/30" line in rtl_prime.txt is the killed run's, not a result.
  - prime, the committed kernels/prime/vec.hex (12 calls, rtl/prime_default.exp from the C; up to 357 trips): **arm PASS
    12/12** (29276 cycles, 6397 s = 1 h 47); **control PASS 12/12** (31744 cycles, 6436 s).
  - expint, 24 extended vectors (rtl/expint_ext.hex: the 12 defined x > 1 calls that return on trip 2, 10 that return on
    trip 1 with extremes of n and x, 2 on the else leg): **arm PASS 24/24** (4628 cycles, 1812 s); **control PASS 24/24**
    (4628 cycles, 1516 s). NEG=exit (GATE_NRUNS=1) **FAIL 2/24**: the 2 that pass are the
    else-leg calls (x <= 1: n=50 x=1, n=1 x=-7), which do not run the merged loop. NEG=pol on 4 of the x > 1 calls (rtl/expint_small.hex: it runs that leg to its
    100th trip; GATE_NRUNS=1) **FAIL 0/4**.
  - expint, the committed kernels/expint/vec.hex (15 calls, rtl/expint_default.exp from the C; GATE_NRUNS=1): **arm PASS
    15/15** (7368 cycles, 3121 s); **control PASS 15/15** (7368 cycles, 3243 s). (A first arm run was stopped at 17:17 UTC
    with no result line, to free a core for the re-cut, and rerun.)
  - Results as printed: rtl/rtl_prime.txt, rtl_expint.txt, rtl_all.txt ("[N s]" = wall time; "FAIL a/b" = a of b
    calls right). Crude predictor only (bench cycles, not speed).

## The A/B (PREPARED, not filed): em2_ab.sh, tasks.txt, gen_fx.sh, cache_em.tsv, fixtures_x2/{prime,ns_search}, dryrun/
Re-cut at HEAD ba7eeaec09 (17:17-17:25 UTC) on the coordinator's 17:20Z request: after the ifconv landing, and with
ns_search s1 / s2 added. Request draft: the helper's keep/em2_ab_request.sh (array=1-12).
- **Kernels.** prime: the one kernel v2 newly changes that has a row in the headline or validation tables (validation,
  set v). expint has no row in ours_val.tsv (no shipped route on either side; its arm fixture is kept in
  fixtures_x2/expint for reference). **ns_search s1 / s2** (set v): loopexit_ab lost its s1 / s2 arm tasks (5, 6) to
  preemption at ~14:33Z; v2's ns_search handshake is v1's (61e2ac30, gen_fx.txt), so v2's arms complete the 4-seed
  ns_search figure, with s3 / s4 from loopexit_ab (tasks 7 / 8: s3 0.861 against its own same-checkout ctl, s4 0.834
  against v30's val_build_s4m/62, its ctl lost; all 7 of loopexit_ab's ctls that came back reproduce v30 exactly). binary_search: v2 = v1, loopexit_ab has its 4 seeds.
- **tasks.txt**: 1-4 prime s1-4 em, 5-6 ns_search s1-2 em, 7-12 the same (kernel, seed) as ctl in the same order (task
  N + 6 is task N's control, at the same checkout).
- **em2_ab.sh** = ../em_ab.sh with v2's directory, patch (fe_exitmerge_v2.patch), gen_fx.txt check, tasks and memo;
  nothing else changed. **cache_em.tsv** = cache_val.tsv at ba7eeaec09 (163 lines, with the ifconv rows) + 2 rows "none
  ... exitmerge_v2" (prime c35d32d4, ns_search 61e2ac30); its first 163 lines cmp equal to cache_val.tsv, which
  em2_ab.sh checks.
- **Fixtures** (gen_fx.txt, at ba7eeaec09 with the re-cut patch): prime x2 c35d32d4 (12 cond_br, as the control) and
  ns_search x2 61e2ac30 (35, the control 34) SAME as the committed fixtures_x2; their u4 / p8 the same as x2; without the
  patch both remake the control's fixture byte for byte (prime a15a9076, ns_search c8f42261), which did not change
  between ccbf4c05ad and ba7eeaec09.
- **Dry run** (dryrun/dryrun.txt, dryrun.sh + suite_x4_stub.sh): a clone at ba7eeaec09 + this directory + the stub in
  place of research/tools/suite/suite_x4.sh, committed locally; em2_ab.sh run for tasks 1 / 5 / 7 / 11 (prime and
  ns_search, em and ctl) in a clean checkout each, toolchain.sh and flow-code checks included (17:22-17:24 UTC): all four
  reach the step. em: the lane's HEAD is the local commit (HEAD^ + fe_exitmerge_v2.patch 54d8d835 + the arm's fixtures),
  fe_exitmerge.py cb0e9f8f, build/frontend prime c35d32d4 / ns_search 61e2ac30 (12 / 35 cond_br), memo rows
  prime/none/exitmerge_v2 and ns_search/none/exitmerge_v2; ctl: the checkout without step 4h, a15a9076 / c8f42261 (12 / 34
  cond_br), memo rows .../none/5b4c68912 from cache_val.tsv; no u4 / p8 form on either side; vec kernels/K/vec.hex;
  nextpnr 8eb763d9512916cd. The first attempt (17:21Z) failed every task at the flow-code check, which greps
  suite_x4.sh's form loop: the stub now carries that line as a comment (it stands in for the step; nothing else in
  em2_ab.sh was changed). **Repeated at 898e9480de** (18:03-18:05 UTC; dryrun/dryrun_898e.txt: storeonly landed in
  bdc/emit.py; frontend.sh, cache_val.tsv, the validation fixtures and kernels/ unchanged since ba7eeaec09; the patch
  applies; the v30 flow-code check passes): the same four lines.
- **Reproduction reference** (ab_judge.py's pin: the farm task each shipped spec's header names): v30 prime s1-s4 =
  val_build_s1/2 522762, val_build_s2/19 558708, val_build_s3/36 558282, val_build_s4m/53 538662 ns (sdf 8a83762f /
  cf3777d2 / 23c64706 / 4921dac2). ours_val.tsv's lat_ship (507588 ...) is the edge stage's figure, not the pin.
- **Farm:** prime's v30 builds took 2 h 46 - 5 h 05 (val_build status.txt; max 305 min, x3 = 915 > 720), ns_search's up
  to 5 h 07: one request, 12 tasks, cores=2 mem=16G time=720 (as loopexit_ab).
- **PREDICTION** (PREDICTION_1524Z.txt, written 15:24:38 UTC by date -u, before any routed arm result and before any RTL
  cycle count of prime): **geomean 0.91 (range 0.82-1.02)**; mechanism: T's chain (break steer, link, 32-bit multiply
  region, bound compare, back steer, link: est. 15-35 ns of a ~272 ns trip) leaves the cycle and runs beside the divider.
  Named risks: v30's period is ~50 % one delay element (UCMPI4, rule E's select walk through the divider's ack:
  research/data/ackscan, divack), whose sizing is redone on the arm's graph; seed scatter +-3.5 %. Decision rule there.
  **ns_search** (ADDED to that file at 17:18:56 UTC, AFTER seeing loopexit_ab's s3 0.861 / s4 0.834, so not independent):
  s1 / s2 each 0.84 (0.78-0.92); 4-seed geomean 0.83-0.87.
- **No local pilot**: prime s1's v30 build took 5 h 05 on the farm (divack's local run 3 h 49); it would end after this
  helper's 19:00 UTC deadline, and the 3-core budget was taken by the RTL runs (1 h 47 per prime default-vector run).

## NOT shown
Any route of v2 (timing, cost); the edge stage; u4 / p8 / u8 form fixtures of other kernels under v2 (the scan is x2, as
scan.sh; prime's and expint's own u4 / p8 equal their x2); the formal proof of v2's text (the Lean model covers any total
T; the regexes are covered only by the differentials above); RTL of the wrap-region prime inputs (>= 103620 trips each:
IR level only); a switch reaching 4h in a real kernel (none of the 125 has one); the A/B itself (filed by no one yet; the
dry run stubs the flow step: no build, route or draw ran); an independent ns_search prediction (the s1 / s2 line was written
after s3 / s4 were known).
