#!/bin/bash
#CLUSTER array=4 cores=2 mem=32G time=720
# FILED 2026-12-24 by research (cluster-research-34200543-1): v34w1p_x8's task 4 (row 34, iterative_sqrt u8 s1) again.  On
# the farm it was CANCELLED DUE TO PREEMPTION after 9 h 26 min (results/v34w1p_x8/4/log.txt, exit 143, no result.txt): not a
# verdict, not the 720 cap.  This part runs at its filing commit, i.e. on npnr's m11 (2dc4edc13efbf58f, the C++ sizing round;
# flow code f2f2d732fa0d, rule code 9e84d69e6af3 unchanged) as PROGRAM's owner section of 2026-12-24 requires; the body goes on
# from the row's $SHARED sizer state saved by the npnr_a21 run (same rule code).  The table's nextpnr column shows m11.
# PREDICTION: PASS CLEAN; kwin_smax near its x2 / u4 seed-1 rows (7736581 / 7605236 ps), i.e. within 0.9-1.1 x of them.
# v34w1p_x8_r1 (RESUME PART of v34w1p_x8: file it with array= the task numbers of v34w1p_x8 that ended without a result.txt, the same ROWS so task i is the same line; the body goes on from the $SHARED state of each line; collect_v34.py takes its row because the first had no result.txt) (research, NOT FILED; drafted by helper v34flow 2026-12-23): flow v34's refresh (research/data/v34/README.md), wave 1 PICK part (seed 1 of every form of the several-form kernels):
# 12 tasks (u8 12), task i = line ROWS[i] of research/data/v34/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34/v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34/v34_code.sh pins, any nextpnr but npnr_a21 e5015ac1c00ecc25, and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 720 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34/mk_requests_v34.py; hist/hist_a18a21.tsv).  Rows at the 720 cap may run out of time: their sizer state stays on $SHARED; v34w1p_x8_r1.sh (beside this file) resumes them.
# READ: research/data/v34/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it.
RQ=v34w1p_x8_r1
ROWS="10,18,22,34,37,44,53,56,63,66,70,77"
export RQ ROWS
exec bash research/data/v34/v34_build.sh
