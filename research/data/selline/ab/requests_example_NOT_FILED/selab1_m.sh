#!/bin/bash
#CLUSTER array=1-12 cores=2 mem=16G time=405
# selab1_m (research, NOT FILED; drafted by helper v34flow 2026-12-23): the selline A/B ARM (research/data/v34sel/README.md; control: the v34 refresh, same lines):
# 12 tasks (x2 12), task i = line ROWS[i] of research/data/v34sel/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34sel/arm.sh (base checkout = v34_check rc 0; selline.patch committed in the task checkout), then v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34sel/v34_code.sh pins, any nextpnr but npnr_a21 e5015ac1c00ecc25, and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 405 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34sel/mk_requests_v34.py; hist/hist_a18a21.tsv).  
# READ: research/data/v34sel/compare_sel.py --rows research/data/v34sel/tasks_v34.txt against the v34 refresh's results of the same lines.
RQ=selab1_m
ROWS="4,187,188,189,64,343,344,345,35,267,268,269"
export RQ ROWS
exec bash research/data/v34sel/arm.sh
