# ctlfix: judge38 and dyn_ctl fail closed (audit T272 A3; helper ctlfix, 2026-12-23)

**LANDED 2026-12-23** as ctlfix.patch (md5 1839f7856b8d2f629f9ab1798bd5768f). The main session saved the helper's
keep/ here; MANIFEST.txt gives every file's md5. Its prediction, P1-P7 plus the decision rule, was written at 15:41:42Z,
before any run.

## What changes (research/tools/ctl/dyn_ctl.sh, research/tools/dyn38/judge38.py, exp38.py; new test_judge38_fc.sh)
- **Must-FAIL point:** ctl_neg is unchanged: P/2 only (PROGRAM:185's 0.5x STA), no second point, no env knob.
- **A3 (b), missing expectations:** exp38.py writes either the expected file or `mem/none_J_M.txt` (the oracle's reason)
  for every (call, array). judge38.py gives ERROR (exit 2) for a pair that has neither.
- **A3 (e), dead read-back:** exp38.py loads a canary past each array, in parity bits 17:16 that the kernel cannot see.
  judge38.py checks it in the dumps. It refuses vector dirs without a canary, and logs with a `$readmemh` "Unable to open"
  or a wrong word count.
- **A3-2, the flip:** ctl_flip flips only an element the call changes. If none exists, the control is BAD.
- **A3 (a)(c)(d)(f):** ctl_flip also re-judges the same passing P run with no new simulation, against the last call's
  result, its cycles + 1, and the last element of each array.
- **X parsing:** `cycles=X` and upper-case X give FAIL (before: "0 calls run" ERROR, judge38.py:60's regex). An
  unreadable DYNRES line gives ERROR.

## Helper's evidence (npnr_a21 e5015ac1c00ecc25, toolchain.sh BD_NPNR_REQUIRE=a21 rc 0)
- **Census (census/):** 0 of 302 (call, array) pairs lack an expectation over the 72 kernel/fronts where exp38 runs. The
  other 5 (crcu8 x2, expint, xbingcd x2) fail exp38 here and are scalar. 11 kernel/fronts move their flip off an
  unchanged element; none end up with nothing flippable.
- **Real GLS, DYN38_STOP=0, ompb 37 matrix and ompb 61 test_memory_12 (real/real_negs.txt):** HEAD's dyn_ctl gives ok/ok
  on (a), (b), (c), (d) and (f), and also on (b) with STOP=1. The patched one catches every case, with the wrong circuit
  and with the correct one. Baselines stay ok/ok.
- **(e) on real dumps with slice 1 zeroed (real/e_dump.txt):** HEAD's judge says PASS, the patched one FAIL. This is a
  simulated defect, not a real bench fault.
- **Stub, 72 vector dirs (stub/):** the real judge is ok/ok on all 72. The four broken judges: HEAD missed 14/26, 20/20,
  34/34 and 34/34; the patch catches all.
- **Farm rows (real/rows_ctl/):** 7 rows re-run from their request scripts (ompb 37, 61, 1, 32; alta 1; f22b 172, 278).
  All are OK and ok/ok, with fasm_md5 and sta_meas identical to the farm.
- **X rows (real/xrows.txt):** f22a/2, f22b/112, 250, 274, 294 and f22c/437 go from ERROR to FAIL. f22b/184 and 191
  (crcu8, PLUMBING FAILED at P/2) stay ERROR.
- **vvp shadow with canary vectors:** SAME (log, judge, mem and trace identical).

## Main-session checks at landing (on 82f02dd95a + the patch)
- test_judge38_fc.sh: patched 15/15 PASS (land_test_judge38_fc_patched.txt). The same test against HEAD's judge38.py
  fails 12 of 15 (land_test_judge38_fc_headjudge.txt; the helper's count was 13).
- test_ctl_widen.sh: 10/10 PASS, rc 0 (land_test_ctl_widen.txt).
- py_compile and bash -n: OK.
- selab's annot_gate_fastmax.patch was meant to land with this as one DYN_TOOLS change. It is NOT needed: annot_gate.py
  has accepted the FAST_MAX tails since 7b3066d2a5 (11:50Z, helper tlfail). selab's worktree, 1bc7e86ca7, predated that
  fix, and the patch no longer applies.

## Side effects
- research/tools/dyn38 is in the rcache DYN_TOOLS key: Dynamatic routes cached before this commit miss. Farm requests
  already running (dynbuf_f20b / f20c at 926dc7528f, selab_ab / ab8 at 2f6cb8163e) keep their own checkout.
- The canary changes sweep38's run ID, so the vvp shadow picks different periods. That, not the re-judges (0.05 s
  each), is why ctl wall time rose on the two timed rows: crc32buf 1 s -> 59 s, loop_path 0 s -> 21 s.
- test_ctl_widen's optional VECDIRS part reports 33 changed flip choices: A3-2's intended change.

## Not shown
- (e) is a simulated defect (zeroed dumps).
- crcu8's PLUMBING FAILED at P/2 is out of scope.
- Proposal, not implemented (A3-6): record `ctl_neg_kind=hang|data`, so a P/2 hang is visible.
