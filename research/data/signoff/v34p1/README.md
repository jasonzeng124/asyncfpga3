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

## 3. strict_fall/strict_fall_subset.patch (audit T273 B1-4's fix, adopted by main 12-23 18:03Z)
- The finding: audit 7d38f7bdc9, B1-4 "REFUTED as coded". ixrow v2's waiting-chain check (corner_audit.py, landed in v34
  part 4) accepts a FALL leg whose every step waits by its truth table even when a node on it never ROSE in this
  handshake. Then the chain is not a chain of events, and A116's premise (d) is unchecked.
  - The audit's synthetic NEGs: ORFALL (a decoy through a C-element whose sibling never rises, into an OR input) and
    STEERFALL (the inactive half of a bd_steer). v2 gives margin +1420 on both where the real margin is -1680: fail-open.
  - B1-6: if_loop_3 s1's 2 CLEAN rows (rj97 trueResult_26 / falseResult_27) are the only corpus rows resting on such a
    fall leg (umux3.uor's OR fall). Unverified on the route.
- The fix (audit's, 27 lines; md5 a0d6626b195f4dcd191b3bdcc3086bc5): a fall leg passes only if every LUT output on its
  chain lies on the rise chain this up's rise leg passed with. Otherwise the fall leg falls back to the walk through every
  node (fail closed). If no rise chain was accepted, every fall chain with a LUT output falls back.
- My check at 9f82a687d8 (worktree, taskset 32):
  - own_neg_test_audit_b1.py: HEAD FAIL (ORFALL and STEERFALL MISS, rc 1) -> patched PASS (0 MISS, rc 0)
    (neg_head.txt / neg_pat.txt);
  - research's tests/ix_onedge_test.py: PASS on both trees (ix_head.txt / ix_pat.txt).
- The audit's own check: no Ix row changes on rj179, rj155 or rj136 at either band. Expected effect: if_loop_3's 2 rows
  fall back. Every shipped route is NOT-CLEAN under 8775aff33888 anyway, so no table row changes before the refresh.
- Not done yet: land34's run_unit.sh (45 tests) on the combined v34.1 stack. It runs once, when all parts are in.
- research/tools/corner_audit.py is in RULE_PATHS and in the AUTO_CKPT memo keys: part of the same rule-code move.

## 4. benchclk3 (helper, due 21:00Z): audit T273 B3-4 (12-ns hard-codes on SLOW_MAX paths) and B3-10 (bench_sta's async-pin blind spot)

## 5. (candidate) carrydi (helper, due 21:45Z): CARRY4 DI -> CO / O arcs missing from xray.sdf
- Found by dyntool (12-23 18:1xZ). xray.sdf has no `IOPATH DI`, and cells/verify/tighten.py's parse_sdf makes cell edges
  only from IOPATHs, so a longest walk cannot leave a CARRY4 DI pin. The GLS uses prims.v's 100 ps placeholder for DI.
- Input patch: dyntool_carry4_di_arcs (md5 a2e9ef93; cells/gls/fid/xray_delay.py, in RULE_PATHS).
- It joins v34.1 if carrydi shows a fail-open (rows that change sign, or paths seen only through DI) and a test that
  fails at HEAD.

## 6. (candidate) dynbuf4_fasm2net_constlut.patch (cells/gls/fid/fasm2net.py; helper dynbuf4, checked by dyntool on our routes, interim 19:30Z)
- It fixes the "lost cell arcs" GLS gate: fasm2net decodes a LUT driven to a constant wrongly. 42 of 1935 Dynamatic rows show
  the signature. The lost-arc reruns are drafted: dynbuf_ednarc (row 8 of edn22, md5 77f11f91, its start-test OK with the
  patch) and dynbuf_f20arc / f22arc / omarc. Each guard refuses unless the fix is in the checkout. They are filed after
  v34.1 lands.
- cells/gls/fid is in RULE_PATHS and in the memo keys, and our GLS uses fasm2net, so it lands only with dyntool's evidence
  of what it does on our routes.
