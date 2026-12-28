# selline INTERIM (written 2026-12-23 ~20:25Z; times below from date -u)

Steps 1-3 of the brief are DONE; step 4 done (patch v2); step 5 (routed proof) RUNNING; step 6 (A/B draft) in progress.

- SITES.md: every one-line-per-mux assumption, file:line at 8cca605118d (A must change, B diagnostics, C already right,
  D old specs fail loudly, E the row-coverage gate).
- CELL.md: four-phase argument per input, the fall / rule F drain of a leg that did not fire, the OR's one-hot
  single-input changes when s changes, per-line sizer checks, cost (mux8 13 -> 19 LUTs at 4/4).
- PREDICTION.txt stamped 2026-12-23T20:06:27Z (before any routed result); a note appended 20:22:03Z (v1 bug; predictions
  not revised). Census (HEAD, flow v32/v33 env): suite 83 kernels -> emission changes on 114 of 125 kernel-forms; set f
  (53 kernels / 90 kernel-forms): 89 change; 1126 mux lines -> 2359 legs; only if_loop_3 umux3 (and expint umux31, not in
  set f) has a divider on ONE mux input.
- Patch: keep/patches/selline_v2.patch (git apply --check OK at origin/claude/research 754cda21975). v1 is superseded.
- NEGATIVE RESULT found on the first routed rows: patch v1 lost every A'm mux row (collatz umux0/1; if_loop_3 umux0-5,
  including the A'm that sizes umux3's divider input). Cause: another input's acknowledge C-element stayed a leg peer;
  no common source pairs it with the leg's tail, so A' saw the consumer's ack line / reset FF reach a peer from outside
  and refused the leg. Unit tests did not catch it (they never ran corner_audit). Fixed in v2 (tighten.other_leg_outs,
  filtered in site_peers, A'/A'm, A'j); new tests + NEG in test_mux_legs.py; keep/rowcover.py is a gate that prints LOST
  for v1's rows (rc 1). On v1's round-1 if_loop_3 route v2's A' gives umux3.uleg1 -231534 ps (link n30, the divider
  input), umux3.uleg0 +1753 ps. On the one-line collatz control route, v2's A' rows and debug lines are byte-identical
  to HEAD's (dbg/hc_*.rows).
- Routed (all npnr_a21 e5015ac1c00ecc25, single seed 1):
  - collatz HEAD control (8cca605118d): PASS, rule clean, so_slow/so_fast CLEAN, EQUIVALENT, luts 1678; routed GLS
    SLOW_MAX PASS 17/17 EQUIVALENT annotate DONE sdf-warn/err 0, kwin 21041415 ps; FAST_MIN PASS, kwin 7743781 ps.
  - if_loop_3 HEAD control: running since 19:54:56Z (in-place sizer round 1, A'm umux3 -180080 ps at slow).
  - if_loop_3 arm v2, collatz arm v2 (c_arm 924d43f9770): running since 20:19Z.
- Next: arm rows through rowcover.py (0 LOST required), GLS of all four routes at SLOW_MAX + FAST, kwin arm vs control,
  rejudge of the one-line control at HEAD vs arm rule code (running), A/B draft (keep/ab/), REPORT.md by 02:00Z.
