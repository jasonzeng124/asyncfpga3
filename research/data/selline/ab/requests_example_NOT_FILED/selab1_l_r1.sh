#!/bin/bash
#CLUSTER array=@ROWS_WITHOUT_RESULT@ cores=2 mem=16G time=720
# selab1_l_r1 (RESUME PART of selab1_l: file it with array= the task numbers of selab1_l that ended without a result.txt, the same ROWS so task i is the same line; the body goes on from the $SHARED state of each line; collect_v34.py takes its row because the first had no result.txt) (research, NOT FILED; drafted by helper v34flow 2026-12-23): the selline A/B ARM (research/data/v34sel/README.md; control: the v34 refresh, same lines):
# 52 tasks (x2 52), task i = line ROWS[i] of research/data/v34sel/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34sel/arm.sh (base checkout = v34_check rc 0; selline.patch committed in the task checkout), then v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34sel/v34_code.sh pins, any nextpnr but npnr_a21 e5015ac1c00ecc25, and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 720 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34sel/mk_requests_v34.py; hist/hist_a18a21.tsv).  Rows at the 720 cap may run out of time: their sizer state stays on $SHARED; selab1_l_r1.sh (beside this file) resumes them.
# READ: research/data/v34sel/compare_sel.py --rows research/data/v34sel/tasks_v34.txt against the v34 refresh's results of the same lines.
RQ=selab1_l_r1
ROWS="87,173,174,175,61,331,332,333,20,227,228,229,32,255,256,257,67,155,156,157,42,279,280,281,51,299,300,301,11,92,93,94,30,247,248,249,39,128,129,130,19,107,108,109,1,89,90,91,58,152,153,154"
export RQ ROWS
exec bash research/data/v34sel/arm.sh
