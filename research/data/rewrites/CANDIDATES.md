# Rewrite candidates, measured on the cycles that use them (PROGRAM 2026-12-03 02:30: "keep a list of candidates
# with the ns each would save"; started 2026-12-03 10:00 UTC)

**Data:** the critical-cycle decomposition (auto/cyc_IT.txt) of every PASS route of flow v16 (168 routes, the shipped
iteration of each (kernel, seed), resumes superseding parts; origin/claude/cluster results/suite13t_s5a_v16_*).
`cycle_shares.py DIR` -> cycle_shares_v16.txt, DIR made by: for each results/suite13t_s5a_v16_*/T whose result.txt
says status=PASS, `git show origin/claude/cluster:results/R/T/auto/cyc_IT.txt > DIR/K_S.cyc` (IT = the line's it=;
parts sorted by name, so a resume overwrites its part) ->
per operator type, on how many routes it is on the critical cycle, its mean share of the
cycle when there, and its chain (matched-delay) part.

| on the cycle | routes | mean share when there | of it in delay chains |
|---|---|---|---|
| links (channels, incl. fork / mux links) | 168 | 0.26 | 0.65 |
| addi | 63 | 0.30 | 0.85 |
| cmpi | 85 | 0.29 | 0.83 |
| memory controller | 72 | 0.27 | 0.00 |
| divui / divsi / remsi | 14 | 0.62-0.79 | 0.98 |
| mux | 143 | 0.10 | 0.62 |
| muli | 13 | 0.24 | 0.92 |
| select | 25 | 0.21 | 0.82 |

## Candidates

1. **Exit tests on the cycle** (cmpi, 85 routes; the loop test `slt` / `ult` on 19 kernels at 3-17 ns, 11-58 % of the
   cycle: while_loop_3 14.8 ns / 0.58, if_convert 17.0 / 0.47, sqrtsub, countloop, xorshift 6.3-7.0 / 0.40,
   single_loop / nested_loop 12.4-12.8 / 0.35). **History, so not a fresh lead:** the `!=` loop test (LLVM indvars,
   BDC_FE_EXITCOND, exit1 A/B against suite13t, journal 2026-11-19..21) gave no gain where it kept the widths and +7 %
   where it widened them; formal's plain_pass (the test on i, in parallel with the increment) replaced it. What is
   left: the test itself is still the long pole on these cycles after plain_pass (xorshift: ucmpi1 6.2 ns of 17.0, no
   addi on the cycle). A shallower test (zero-detect of a down-counter: ~2 LUT levels against a 32-bit carry chain) is
   the remaining move; it needs a proof (an extra counter, n - i) and must not widen anything. Not started.
2. **Unrolled loops' tests** -- the current lead (helper unrw, journal 07:3x): rewrites that fire on unrolled IR, and
   exit-test speculation for unrolled data-dependent loops.
3. **Division** (14 routes, divui / divsi / remsi at 62-79 % of the cycle: digitsum, digitdiv, divmodu, divmods): the
   divisors are variables (digitsum's base), so no constant-divisor rewrite. `v % b` and `v / b` of one pair are two
   dividers; only the quotient is on the cycle, so sharing them saves area, not time. A shorter divider (radix-4,
   non-restoring in CARRY4) is a cell change (cells/rtl is frozen: needs a stated reason and a routed GLS). Listed.
4. **Links** (26 % of every cycle, 65 % of it matched delay): not a rewrite; this is the sizer's (npnr's in-place sizing
   targets exactly these).
