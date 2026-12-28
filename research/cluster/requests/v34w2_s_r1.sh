#!/bin/bash
#CLUSTER array=10 cores=2 mem=16G time=720
# v34w2_s_r1 (RESUME PART of v34w2_s, FILED 2026-12-24 by research, cluster-research-34200543-1): v34w2_s's task 10 (row 360,
# usqrt u4 s3) again, the same ROWS so task 10 is the same line.  On the farm it was CANCELLED DUE TO TIME LIMIT at 225 min (no
# result.txt) while v34w2_s's other 19 tasks took 23-30 min: phases.txt shows 7214 s in signoff_netsplit.py and 1844 s in
# signoff_size.py (the sign-off sizing loop, Python), 5993 s in nextpnr.  So this part gets the 720 cap, not 225; the body goes
# on from the row's $SHARED sizer state (same rule code, m11 both times).  Body = v34w2_s.sh's but RQ.
# PREDICTION: PASS CLEAN, or NOT-CLEAN by the sign-off loop if it does not converge; either way a result.txt this time.
# ---- v34w2_s.sh's header follows ----
# v34w2_s (research, NOT FILED; drafted by helper v34flow 2026-12-23): flow v34's refresh (research/data/v34/README.md), wave 2 (the picked forms' seeds 2-5):
# 20 tasks (p8 12, u4 4, x2 4), task i = line ROWS[i] of research/data/v34/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34/v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34/v34_code.sh pins, any nextpnr but npnr_a21 e5015ac1c00ecc25, and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 225 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34/mk_requests_v34.py; hist/hist_a18a21.tsv).  
# READ: research/data/v34/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it.
RQ=v34w2_s_r1
ROWS="183,184,185,186,191,192,193,194,359,360,361,362,371,372,373,374,403,404,405,406"
export RQ ROWS
exec bash research/data/v34/v34_build.sh
