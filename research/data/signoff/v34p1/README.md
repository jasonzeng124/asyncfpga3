# v34.1: the next rule-code move after v34 (5b6a08845e, rule code 8775aff33888). PENDING, not landed.

Parts are collected here and land as ONE rule-code move, before v34's refresh is filed.

## 1. ftap_late.patch (main, 17:20Z 12-23; npnr's question 12-23 17:15, FOR-RESEARCH)
- Rule F (cells/verify/tighten.py audit_fastfall) reads the side tap through arc_later, which the corner sign-off's twin
  replaces with the corner's MIN. That is right where the tap is SUBTRACTED (max(ripple_in) - min(tap_in): the fastest
  tap). But the same MIN value was also the tap's FALL CANDIDATE, and fall = min(candidates) must be an upper bound.
  Read at MIN it made fall, and so t_flush, early: an optimistic bound. The ripple and head candidates already use the
  LATE arcs. The band rule is unaffected: arc_later is the identity there.
- Fix: the candidate takes the tap's LATE arc (arc_of); the subtraction keeps arc_later.
- Test: test_fastfall_audit.py::test_rule_f_tap_candidate_is_late_under_the_twin. With arc_later at w/2 (a stand-in for
  the twin), t_flush must not drop below its identity value. HEAD's tighten.py FAILS it (2020 -> 2005 ps on the "stage
  still high" line); patched, 9 / 9 PASS. The other 8 tests pass on both, so nothing changes under the identity.
- npnr's flow build already reads the candidate LATE: 24-276 ps tighter t_flush at SLOW and 9-115 ps at FAST on all 25 F
  rows of cyc4_sel_s1_r1, sizes unchanged there. Not measured here: how many shipped routes' F rows move.
- cells/verify is in RULE_PATHS and in the memo keys: rule-code move.

## 2. racehole's fail-closed patches (due 20:00Z): race_find silent skip, AUTO_RACE_Z unset, hold coverage
