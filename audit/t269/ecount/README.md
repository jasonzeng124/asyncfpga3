# T269 ecount: rule-E rows of flow v30's shipped routes under skew.py's GUARD_LO / GUARD_HI (audit.md item 6)

INTERIM (written 15:0x UTC 12-22; part B, the rebuilt routes, is still building). Final by 17:15 UTC.

## Findings so far (part A: farm records, no builds)

1. **The flow sizes rule E down to a few ps on most shipped routes.** Of 231 shipped v30 routes that have a farm
   (or research-kept) build record with the spec's SDF and a lines file of the shipped state, **190 have at least one
   delay line whose binding constraint is rule E**, and **188 have such a line at its shipped length** (proposed =
   size, so the lines file's "ps left" is the shipped route's own E margin, under the flow's guard 0.90 / 1.10 at that
   band). Per route, the smallest such margin: median 42 ps, p90 138 ps, max 378 ps; 107 routes are at <= 50 ps,
   155 at <= 100 ps.
2. **Arithmetic: those rows are negative under skew.py's guard at the same band whenever the request leg is longer
   than ~6 x the margin.** With m = 0.90 R - 1.10 S (R = t_req - t_c, S = t_sel - t_c), skew.py's guard gives
   0.772 R - 1.155 S = 1.05 m - 0.173 R. A non-negative row needs S/R <= 0.818 at 0.90 / 1.10, <= 0.668 at
   0.772 / 1.155, <= 0.905 at 0.95 / 1.05, <= 0.909 at 1.0 / 1.10. The farm records do not hold R; with R >= the
   line's own delay D_ps (the sized line is on the request leg), **175 of the 231 routes have an E-bound row that is
   negative under 0.772 / 1.155 at its band** (an upper bound on its margin, 1.05 m - 0.173 D_ps, is < 0). The same
   rows stay >= 0 under the owner's derates at that band (0.95 / 1.05: 0.0909 R + 0.9545 m; 1.0 / 1.10: 0.1 R + m).
   Whether they hold at FAST_MIN / meas / SLOW_MAX (every arc at one prjxray corner) is part B.
3. Not covered by part A: 24 shipped routes have no build record on this disk (the p8 routes built in local parts
   pred8_v29 / pred8c128, /tmp/bot/lp/...), 3 are local reruns whose farm original is not the shipped route (sdf
   differs: share_test_2 s1, s2, image_resize s4), and video_filter s2's shipped state's lines files were overwritten
   by a later trim round that was reverted. 8 validation builds that did not ship (no spec) are excluded.

## Part B (rebuilt routes, corner_audit report-only at FAST_MIN / meas / SLOW_MAX): in progress

## Files
- census.py, census_sum.py: part A. census_routes.tsv (one row per route), census_lines.tsv (every E-bound line,
  each band, with ps left, D_ps and the 0.772 / 1.155 upper bound).
- build.sh (adapted from audit/t205/build.sh), queue.sh, ca_run.sh, mk_sizes.py, parse_ca.py, xcheck.py: part B.
