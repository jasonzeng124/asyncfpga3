#!/bin/bash
#CLUSTER array=1 cores=2 mem=64G time=720
# v34rr1_x8_r2 (RESUME PART of v34rr1_x8, FILED 2026-12-24 by research, cluster-research-34200543-1): row 18, fold64 u8 s1,
# again, from the row's $SHARED sizer state.  History: v34w1p_x8 task 2 OUT_OF_MEMORY at 32G after 10045 s (a21, Python
# sizer, 93.6 % python-other); v34rr1_x8 (m11) FAILED at the Slurm level after 4 h 50 min at 64G with no result.txt and an
# empty summary.txt (phases.txt partial: signoff_size.py 18054 cpu-s with 6 processes at peak, signoff_audit.py 4999, gensim
# 4421).  The cause is not visible from here (no sacct).  v34rr1_x8_r1 asked 96G and was rejected (the farm allows 1G to 64G);
# an OOM at the 64G cgroup would read OUT_OF_MEMORY as at 32G, not FAILED like the transient failures, so 64G once more.
# If this fails too, fold64 u8 becomes a stated refusal (tool limit) and fold64's pick is decided without it, said in the table.
# ---- the drafted header follows ----
# mem=64G (main, 12-24): fold64 u8 s1 was OUT_OF_MEMORY at 32G after 10045 s in v34w1p_x8 task 2 (a21 + the Python sizer).
# v34rr1_x8_r1 (RESUME PART of v34rr1_x8: file it with array= the task numbers of v34rr1_x8 that ended without a result.txt, the same ROWS so task i is the same line; the body goes on from the $SHARED state of each line; collect_v34.py takes its row because the first had no result.txt) (research, NOT FILED; drafted by helper v34flow 2026-12-23): flow v34's refresh (research/data/v34/README.md), wave 1:
# 1 tasks (u8 1), task i = line ROWS[i] of research/data/v34/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34/v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34/v34_code.sh pins, any nextpnr but npnr_a21 e5015ac1c00ecc25, and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 720 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34/mk_requests_v34.py; hist/hist_a18a21.tsv).  Rows at the 720 cap may run out of time: their sizer state stays on $SHARED; v34rr1_x8_r1.sh (beside this file) resumes them.
# READ: research/data/v34/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it.
RQ=v34rr1_x8_r2
ROWS="18"
# DECLARED RERUN of these lines (V34_RERUN=1): its rows replace the earlier results of the same lines in collect_v34.py
V34_RERUN=1
export RQ ROWS
exec bash research/data/v34/v34_build.sh
