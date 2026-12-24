# v34.1a LANDED (main session, 2026-12-23 18:37Z, on 6fda88e0e9): parts 1, 3, 4, 6 of research/data/signoff/v34p1/README.md

v34.1 is split into two rule-code moves, so that the fasm2net fix and the Dynamatic lost-arc reruns need not wait for
carrydi's 21:45Z verdict:
- **v34.1a (this landing):**
  1. ftap_late.patch: rule F's side-tap fall candidate read LATE under the twin (npnr's finding).
  3. strict_fall_subset.patch: audit T273 B1-4's fix for ixrow v2's fall legs.
  4. benchclk3.patch: audit T273 B3-4 / B3-10.
  6. dynbuf4_fasm2net_constlut.patch (+ research/tools/dynsil/test_fasm2net_constlut.sh): fasm2net's const-LUT decode.
- **v34.1b (about 22:00Z):** part 2 (racehole), part 5 (carrydi's CARRY4 DI arcs, if a fail-open), and dyntool's port-B
  READ_FIRST and the dynsta clock-band re-cut. v34's refresh is filed at v34.1b.

**Rule code: 8775aff33888 -> 38b998c0e8d1** (rule_code.txt, rule_code_detail.txt).

Checks on the stack (a fresh worktree at 6fda88e0e9 + the four patches; the tree's diff equals it byte for byte):
- The four patches apply in this order with `git apply`, with no fuzz.
- land34's run_unit.sh (45 tests, every NEG; taskset changed to CPUs 47 / 52 / 53): **exit codes identical to the v34
  landing's run on all 45** (unit_v341a.txt against ../../v34/land34/results/unit_final_main.txt).
- strict_fall: the audit's NEG PASSes (strict_neg.txt; it FAILs at HEAD with 2 MISS, part 3's record). ix_onedge_test
  PASSes.
- ftap_late: cells/verify/test_fastfall_audit.py 9 / 9 (fastfall.txt; HEAD fails the new test, part 1's record).
- benchclk3: tests/run_all.sh rc 0 (bc3.txt; HEAD 24 FAIL, part 4's record).
- fasm2net: not re-run here, because its test needs a Dynamatic build dir. Evidence:
  - dynbuf4 / dyntool: the test FAILs at HEAD and PASSes patched on 4 rebuilt rows; 3 NEGs refuse;
  - dyntool, on 11 of our shipped routes (npnr_a18 8eb763d9512916cd; x2 RAM, x4, p8, x8): netlist, SDF and every
    fasm2net output byte-identical before / after, EQUIVALENT, lost-arc counts unchanged. So no verdict of ours can move.
- Memo keys: rck (rule code), stk and vck (cells/gls, eventgraph) all move. Precondition held: no local AUTO_CKPT flow on
  a worktree tracking HEAD (helpers work in detached worktrees at fixed commits), no pending resume part. Farm requests
  in flight (selab_ab8, fofall_a2 / a8) keep their submission commits.

What it changes:
- Every route's rule verdict carries the new code. No shipped route was CLEAN under v34 either.
- Rule F rows (t_flush) may tighten (npnr measured 24-276 ps at SLOW on one route).
- Ix fall legs that rest on a node outside the accepted rise chain fall back (if_loop_3's 2 rows).
- SLOW_MAX latency columns of p_corner / edge_task / gls.sh are taken at the bench's period.
- Dynamatic lost-arc rows can now be judged (reruns filed after this commit).
