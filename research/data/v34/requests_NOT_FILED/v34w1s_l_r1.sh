#!/bin/bash
#CLUSTER array=@ROWS_WITHOUT_RESULT@ cores=2 mem=16G time=720
# v34w1s_l_r1 (RESUME PART of v34w1s_l: file it with array= the task numbers of v34w1s_l that ended without a result.txt, the same ROWS so task i is the same line; the body goes on from the $SHARED state of each line; collect_v34.py takes its row because the first had no result.txt) (research, NOT FILED; drafted by helper v34flow 2026-12-23): flow v34's refresh (research/data/v34/README.md), wave 1 SINGLE part (seeds 1-4 of the one-form kernels):
# 108 tasks (x2 108), task i = line ROWS[i] of research/data/v34/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34/v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34/v34_code.sh pins, any nextpnr but npnr_a21 e5015ac1c00ecc25, and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 720 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34/mk_requests_v34.py; hist/hist_a18a21.tsv).  Rows at the 720 cap may run out of time: their sizer state stays on $SHARED; v34w1s_l_r1.sh (beside this file) resumes them.
# READ: research/data/v34/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it.
RQ=v34w1s_l_r1
ROWS="1,11,12,13,14,15,19,23,24,25,26,27,38,39,40,41,45,46,47,50,57,58,67,78,81,82,87,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,173,174,175"
export RQ ROWS
exec bash research/data/v34/v34_build.sh
