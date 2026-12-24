#!/bin/bash
#CLUSTER array=1-48 cores=2 mem=16G time=570
# sel_ab (research; PREPARED by helper selfork 2026-12-23, NOT FILED): loop-header mux selects from the loop test
# (PROGRAM.md 23:16 item 6, first lead; research/data/selfork/README.md "The A/B"; PREDICTION research/data/selfork/
# PREDICTION.md, written 00:48Z before any routed result). BDC_SEL_INIT (research/data/selfork/selinit.patch, made at
# 50388a0c84): every loop header whose loop leaves only at its back-edge test (49 of the 53 headers in the 38 v30 shipped
# forms) reads its mux selects from the test's fork through bdc_pipe_init (2 stages, the last comes up holding the entry's
# index) instead of from the control_merge's index; the 4 loops with a break are refused (binary_search: byte-identical).
# Task N = line N of research/data/selfork/tasks.txt ("kernel seed form arm"): 1-24 the arm sel (6 kernels x seeds 1-4,
# each in its v30 shipped form through suite_one.sh: twoloops x4, fill x2, collatz64 p8, binary_search x2, loop_path x2,
# countloop x4; chosen by kind before any arm result), 25-48 their controls (task N + 24, same checkout, no patch).
# Body research/data/selfork/sel_ab.sh (idx_ab.sh's frame: private worktree $RUNS/wt_sel with the patch COMMITTED).
# time=570: ~3x the longest same-form history (x4all_b twoloops x4 s1-4 1:32-3:08, countloop x4 2:28-2:55; tripcut_a
#   fill x2 0:21-0:23, binary_search x2 0:46-1:38, loop_path x2 0:43-0:58); collatz64 p8 (local part pred8c128, caps 128)
#   has no farm history; locally its routes took ~45-50 min on 2 cores (JOURNAL, pred8c128 progress: "Routes take ~45-50
#   min on 2 cores here"), well inside 570.
# mem=16G: no x8 form in the sample.
# NOT DRY-RUN YET: run tasks 1 / 9 / 25 / 33 locally with a stubbed step first (patch applies at the filing head, lane
#   head = the local selinit commit, BDC_SEL_INIT lines in the arm's compile log, init links > 0 in built_from.txt for the
#   arm and 0 for the ctl, nextpnr 8eb763d9512916cd).
# RE-CUT NEEDED BEFORE FILING (seen 03:05Z): this draft is cut, as briefed, for flow v30 on npnr_a18 8eb763d9512916cd;
#   research has since filed fofall_a* for flow v32 on npnr_a21 (e5015ac1c00ecc25) judged on kwin at ship (63b6bca298).
#   Re-cut as helper heldab re-cut fofall (research/data/fofall/README.md "Re-cut for flow v32", fofall_ab.sh: v32's
#   specs and form, v32_code.sh's checks, v32_tc, the kwin= field from result.txt). selinit.patch applies at ff2f3a1113.
# NOT FILABLE before helper kwin's kernel-window field is in the flow (owner 22:34 / 22:38 UTC): the figure is the
#   kernel-only time per call of the SHIPPED route (core request rise to done rise in GLS); lat_call_sum_ns is reported
#   beside it only.
# DECISION RULE (fixed before any arm result): BDC_SEL_INIT becomes the default if (1) no (kernel, seed) loses PASS,
#   EQUIVALENT or a clean rule against its ctl, and (2) no kernel's geomean ratio (arm / ctl, kernel-only time per call,
#   over the seeds where both built) is above 1.03. A gain is not required. binary_search must come out 1.000 (refused:
#   byte-identical); if not, the request did not build what it says.
# READ: result.txt per task; ratio = task N's kernel-only time per call / task N+24's; built_from.txt (init links).
export RQ=sel_ab
exec bash research/data/selfork/sel_ab.sh
