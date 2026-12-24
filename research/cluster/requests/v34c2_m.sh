#!/bin/bash
#CLUSTER array=1-20 cores=2 mem=16G time=480
# v34c2_m (research, FILED 2026-12-24 by cluster-research-34200543-1: the v34 refresh re-run at v34.1c, research/data/v34c; generator drafted by helper v34flow 2026-12-23): flow v34's refresh (research/data/v34/README.md), wave 2 (the picked forms' seeds 2-5):
# 20 tasks (p8 12, u4 4, x2 4), task i = line ROWS[i] of research/data/v34/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34/v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34/v34_code.sh pins, any nextpnr but npnr m13 9bddef0ae9102339 (v34.1c; the v34.1b refresh: npnr_a21 e5015ac1c00ecc25, then m11 2dc4edc13efbf58f), and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 480 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34/mk_requests_v34.py; hist/hist_a18a21.tsv).  
# READ: research/data/v34/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it.
RQ=v34c2_m
ROWS="199,200,201,202,251,252,253,254,259,260,261,262,267,268,269,270,327,328,329,330"
# DECLARED RERUN of these lines (V34_RERUN=1): its rows replace the earlier results of the same lines in collect_v34.py
V34_RERUN=1
export RQ ROWS
exec bash research/data/v34/v34_build.sh
