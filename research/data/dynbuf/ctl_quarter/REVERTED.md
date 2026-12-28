# The P/4 step (e6596cb031) is REVERTED (2026-12-23, after audit T272 A3-4)

PROGRAM.md:185 (owner, 12-22 23:16 item 4) sets the must-FAIL point at "Dynamatic: 0.5x STA". The P/4 step moved it to
0.25x without an owner line. Audit T272 A3-4 (origin/claude/audit 70d9a817fb) showed what that costs: with every GLS
delay x0.5 (a GLS 2x too optimistic), the old dyn_ctl.sh says ctl_neg=BAD(passed_at_P/2) and the P/4 step says ok.

- research/tools/ctl/dyn_ctl.sh, test_ctl_widen.sh and research/tools/static/dynsta_task.sh are back to e6596cb031^
  (9dd33e6c0f's ctl_widen; dyn_ctl.sh md5 5dc099e1d3cb). test_ctl_widen.sh there: 10 / 10 PASS, rc 0
  (test_ctl_widen_reverted.txt).
- Withdrawn before they started: dynbuf_altr (6 rows) and dynbuf_f20ar (23 rows), which existed only to run the step.
  No other part used it: f20c checked out 926dc7528f; f20d, f22c and f22d checked out ac3573f94f.
- The rows that pass at 0.5x STA stay CONTROL-FAILED, as PROGRAM says. Count after every wave (grep of "passed at P/2"
  over all results, 12-23 16:59Z): f20a 23 / 71, f22a 4 / 70, f22b 5 / 240, altb 6 / 124 (alta 0 / 4), f22c 8 / 240,
  f22d 3 / 168, f20b 18 / 240, f20c 30 / 240, f20d 5 / 74: 102 of 1471 (6.9 %). An earlier "11 of 240 f22b" counted 6
  judge38 errors (X / PLUMBING) as passes, and f22a was not counted. The question of whether to move the point is with
  the owner (journal ASK OWNER).
- The files in this folder (start-test of altr task 101, test outputs) are the record of the step's own checks.
