#!/bin/bash
#CLUSTER array=127 cores=2 mem=16G time=720
# FILED 2026-12-25 by research (cluster-research-34200543-1): v34c1_l's task 127 (row 166, countnegative x2 s4) again. On the
# farm it was preempted once (16:30Z 12-24), resumed, and ran to the 720-min cap (TIMEOUT 12:00:10 at 08:38Z 12-25, no
# result.txt). phases.txt: signoff_size.py 60438 cpu-s of 72587. Its sizer state for rule code f21ecea3e632 is on $SHARED
# (v34state/f21ecea3e632/166: 152 files, sizes_final.vh and trim_1_final.txt written 08:34Z, 4 min before the cap: the
# sizer had finished; the verdict / rj / kwin steps had not). This part goes on from that state. At the filing head the rule
# code (f21ecea3e632) and flow code (c8694ee0c33b) are the pinned ones (rule_code.sh, v34_flow_code, v34_check OK). Its v34c
# siblings s1 / s2 / s3 (tasks 48 / 125 / 126) took 6520 / 4479 / 4669 s. RQ is v34c1_l_r3 so that rj/spec.txt names this
# part's results dir. PREDICTION: PASS CLEAN, done in under 3 h (the sizer is finished); kwin_smax within +-15 % of s1-s3's
# mean; if it hits the cap again, the step after the sizer hangs on this route (a finding, not a rerun).
# v34c1_l_r1 (RESUME PART of v34c1_l: file it with array= the task numbers of v34c1_l that ended without a result.txt, the same ROWS so task i is the same line; the body goes on from the $SHARED state of each line; collect_v34.py takes its row because the first had no result.txt) (research, NOT FILED; drafted by helper v34flow 2026-12-23): flow v34's refresh (research/data/v34/README.md), wave 1:
# 130 tasks (p8 3, u4 6, x2 121), task i = line ROWS[i] of research/data/v34/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34/v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34/v34_code.sh pins, any nextpnr but npnr m13 9bddef0ae9102339 (v34.1c; the v34.1b refresh: npnr_a21 e5015ac1c00ecc25, then m11 2dc4edc13efbf58f), and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 720 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34/mk_requests_v34.py; hist/hist_a18a21.tsv).  Rows at the 720 cap may run out of time: their sizer state stays on $SHARED; v34c1_l_r1.sh (beside this file) resumes them.
# READ: research/data/v34/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it.
RQ=v34c1_l_r3
ROWS="1,6,8,9,11,12,13,14,15,16,17,19,20,23,24,25,26,27,28,29,30,32,38,39,40,41,42,43,45,46,47,49,50,51,52,54,55,57,58,59,67,73,74,78,79,80,81,82,87,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,173,174,175"
# DECLARED RERUN of these lines (V34_RERUN=1): its rows replace the earlier results of the same lines in collect_v34.py
V34_RERUN=1
export RQ ROWS
exec bash research/data/v34/v34_build.sh
