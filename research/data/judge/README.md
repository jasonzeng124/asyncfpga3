# Helper judge: the 4.3 controls (A, LANDED 2026-12-23) and the sign-off verdict (B, not landed)
The main session saved this from the helper's final message (the harness refused a REPORT.md). MANIFEST.txt has the
md5s. Base 0d67f4aebb. A_ctl.patch is c5980a90; B_verdict.patch is 356ae128.

## A: every judged route proves its judge can fail (PROGRAM 4.3; owner 12-22 23:16 item 4)
- research/tools/ctl/route_ctl.sh runs after a route's verdict. suite_one.sh and kw_task.sh call it; it is outside
  bench_gate.sh, draw() and rule().
  - ctl_fail: every trimmable delay line at 1 element, bitstream rebuilt; the judge must FAIL.
  - ctl_flip: one expected word, chosen by hash from the C values with degenerate words skipped, XORed with 0x5a5a5a5a.
    The judge must fail at exactly that call; on the vvp fallback it must also pass with the original words.
  - Either BAD makes the status CONTROL-FAILED.
- Dynamatic: research/tools/ctl/dyn_ctl.sh, called from dynsta_task.sh, runs edge38's two controls: 0.5x STA must fail,
  and judge38 --flip.
- Tests:
  - test_suite_ctl.sh: 9 / 9 patched, 6 fail at HEAD (stubbed; the main session re-ran it: 9 PASS, rc 0);
  - test_flip.py: 6 / 6, NEG fails 4 cases (re-run by the main session);
  - test_route_ctl.sh and test_dyn_ctl.sh: with a judge patched to always PASS, both controls report BAD on every route.
- Sample, ctl_fail=ok ctl_flip=ok on all 5 (ours npnr_a18 8eb763d9512916cd):
  | route | point | flip call | wall / CPU |
  |---|---|---|---|
  | lfsrfind s1 x2 | meas | 4 | 700 s / 133 s |
  | fold64 s1 x4 | meas | 7 | 390 s / 231 s |
  | gather s4 (memory) | meas | 7 | 952 s / 125 s |
  | mul_example s1 (DSP + RAM) | meas | 2 | 812 s / 113 s |
  | collatz s1 p8 | v1 | 3 | 659 s / 90 s |
  - Dynamatic rows 1 and 89 (npnr_a21 e5015ac1c00ecc25): ok / ok, about 5-7 s wall. fasm and static columns are
    identical to HEAD.
- Cost on ours: about 90-230 s CPU per route, mostly the all-1 bitstream; the fasm antlr parser makes that step
  cheaper.
- The all-1 runs mostly fail by hanging or by memory errors, not by wrong data.

## B: the verdict becomes the static sign-off at both corners (NOT landed)
- signoff_verdict.sh, variant (a) until Q-S2 is answered; auto_size's rule stays a precondition.
- The m50 draws are replaced by two SLOW-corner vertex simulations (corner_tri.py): v1 has chains at MIN and the rest at
  MAX, v2 the reverse. A failing simulation always blocks. The FAST vertices are not simulated.
- Sample: all 5 routes go PASS -> NOT-CLEAN. Gating rows under (a), SLOW / FAST:
  | route | SLOW | FAST |
  |---|---|---|
  | lfsrfind | 5 | 4 |
  | mul_example | 3 | 10 |
  | gather s4 | 6 | 7 |
  | collatz | 2 | 2 |
  | fold64 | 20 | 36 |
  All 10 vertex simulations PASS. Sign-off CPU: 94-217 s on x2 / p8, 2003 s on fold64 x4.
- B needs, before it lands, at a flow version:
  1. xray_fastmax and A113 (done 12-23, a113v2);
  2. the Q-S2 answer, which sets VARIANT;
  3. a sizer that targets the sign-off, without which every route is NOT-CLEAN;
  4. a re-cut, since it no longer applies after the 12-23 landings.

## Prediction (PREDICTION.txt, 07:47:27Z)
- Right: NOT-CLEAN 5 / 5; vertex simulations 10 / 10 PASS.
- Wrong: variant (c) "LUT-only routes CLEAN" (fold64 has 2 FAST rows below 0, worst -174 ps); sign-off cost "5-20 min".
- countloop x4 was replaced by fold64 x4, for rebuild cost, after the prediction but before any of fold64's results.

## Does NOT show
- No board.
- One seed per route.
- kw_task.sh's hook was syntax-checked only, not run end to end.
