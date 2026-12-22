# T269 ecount: rule-E rows of flow v30's shipped routes under skew.py's GUARD_LO / GUARD_HI (audit.md item 6)

Helper report for the auditor, 2026-12-22 (final @@TIME@@ UTC). Question: how many of flow v30's shipped routes have
rule-E rows negative under skew.py's GUARD_LO / GUARD_HI (0.772 / 1.155) at FAST_MIN, meas and SLOW_MAX, under the
flow's 0.90 / 1.10, and under the owner's corner-check derates (0.95 / 1.05, 1.0 / 1.10)? Is it flow-wide?

## Answer

1. **Yes, under skew.py's GUARD_LO / GUARD_HI it is flow-wide, and it follows from how the flow sizes rule E.**
   - Farm records (part A, no builds): of 231 shipped v30 routes with a build record carrying the spec's SDF and
     a lines file of the shipped state, **190 have a delay line bound by rule E, 188 have one at its shipped
     length**. The smallest such margin per route (flow guard 0.90 / 1.10, at its band) has a median of 42 ps.
     A row with margin m under 0.90 / 1.10 has 1.05 m - 0.173 R under 0.772 / 1.155 (R = t_req - t_c), so it is
     negative once R > 6.07 m. Taking R >= the line's own delay D_ps (the farm record holds no R), **175 of the 231
     routes have an E-bound row that is negative under 0.772 / 1.155 at its band**. This is an upper bound on
     that margin, so the true count can only be higher.
   - Measured (part B, @@NB@@ seed-1 routes rebuilt byte for byte, corner_audit report-only as run2.sh runs it):
     **@@NFM@@ of @@NB@@ routes have negative kernel E rows under 0.772 / 1.155 at FAST_MIN, @@NME@@ at meas and
     @@NSM@@ at SLOW_MAX.** The worst row is prime's ucond_br12 (behind UCMPI4's 512-element line) at -6592 ps at
     FAST_MIN and -10382 at SLOW_MAX. The census predictor (a route has a row with 1.05 m - 0.173 D_ps < 0) agreed
     with the FAST_MIN measurement on every rebuilt route.
2. **Under the flow's own 0.90 / 1.10, and under the owner's 0.95 / 1.05 and 1.0 / 1.10: 0 negative rows on every
   rebuilt route at all three corners. Raw (1.0 / 1.0): also 0.** Every guard was run as its own corner_audit run
   at FAST_MIN on every route; at meas and SLOW_MAX, prime has all five guards run and the other routes have
   0.90 / 1.10, 0.95 / 1.05 and 1.0 / 1.10 computed from the raw rows. Where both exist, the run and the arithmetic
   agree to the ps on every row (b_check.tsv).
3. **Smallest raw headroom: the largest S/R = (t_sel - t_c) / (t_req - t_c) over all measured rows is @@QMAX@@**
   (@@QWHERE@@). That row has +@@QRAW@@ ps raw and @@Q90@@ under 0.90 / 1.10. With no guard it fails only if the
   select leg runs @@QPCT@@ % slow relative to the request leg against their modelled delays (request x @@QA@@ /
   select x @@QB@@ split evenly). Thresholds: S/R <= 0.818 passes 0.90 / 1.10, <= 0.668 passes 0.772 / 1.155,
   <= 0.905 passes 0.95 / 1.05, <= 0.909 passes 1.0 / 1.10. **Every measured row has S/R <= @@QMAX@@ < 0.818.**
   The rows that fail 0.772 / 1.155 all sit in (0.668, 0.818], so whether the routes are clean depends only on
   which guard is taken as the decided one.
4. Which lines: **@@NONE@@ of the @@NNEG@@ rows that are negative under 0.772 / 1.155 at FAST_MIN have a delay line
   on their request leg that the flow's shipped lines files call E-bound** (attribution from skew.py's own
   recorded request walks; b_lines_of.tsv). The rest sit behind lines that the shipped lines files bind by another
   rule, hold at their floor or keep ("trim: kept"): 11 bd_mux join rows, plus horner's 14 ucond_br21-27 rows
   behind UCMPI3 at "floor 1", which fail 0.772 / 1.155 with the line at one element. Most negatives are the
   sizer's own E targets, not a side effect.

