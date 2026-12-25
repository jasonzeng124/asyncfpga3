#!/bin/bash
#CLUSTER array=1-59 cores=2 mem=16G time=720
# FILED by research (cluster-research-34200543-1): v34d = flow v34.1d's A/B SAMPLE against v34c (v34.1c), PROGRAM 4.4 ("time
# only the kernels whose circuit it changes; if many change, a sample by kind chosen before the result"). v34.1d = the rule
# part (polf + F' gate-only + elem_arc + tie order; research/data/signoff/v341d/LANDING.md), the pair look-ahead in search.py
# (13 d (a); research/data/h13d/pair_search/README.md) and npnr's two judge fixes; npnr m15 45dd5ccbebff744a; pins rule
# 349d36eebe26 / flow 8cd4fb746747 (4787f6f37e3). 60 lines of tasks_v34.txt, chosen before any v34.1d result:
#   (a) the 9 memory kernels h13d's storage search reads (dot2 memsum gather fir sumi3_mem share_test_1 share_test_2
#       crc32buf loop_path) x2 s1-4 (36);  (b) the rule part's kernels: if_loop_3, digitdiv, prime x2 s1-4 (12) and
#       binary_search x2 s1-4 (4; also selline's control kernels);  (c) 8 control kernel-forms picked by md5("v34d K F"):
#       while_loop_3 x2, if_loop_1 x2, xbingcd p8, fold64 x2, countnegative x2, varshift u4, fill x2, modul64 x2 (seed 1).
# Control: the same lines' v34c rows (v34c1_* / v34c2_* / v34c3_*, npnr m13). DECLARED RERUN: at the v34.1d head these rows
# replace the v34.1c ones in collect_v34.py; the v34c table is made at a v34.1c tree.
# PREDICTION (written 2026-12-25T15:25:51Z, before any v34.1d route):
#   - every row: the C++ round accepted (sizer=rulec:N/N), 0 FLOW-FAILED; verdicts as at v34c except by scatter
#     (prime stays NOT-CLEAN: its skipped race check is cov34's, not landed).
#   - (a) memory kernels, kwin_smax gain v34c / v34d per kernel (4-seed means) 1.00-1.10, geomean 1.03-1.05 (search_pairs
#     README); no kernel slower beyond its seed scatter.
#   - (b) if_loop_3: N30_UACK 15-60 elements (v34c 1100-1300 on s1 / s3-class seeds), kwin within -5 .. +2 % (the select
#     line's slow mode on s1 / s2 stays: that is selline's); digitdiv, prime, binary_search within scatter.
#   - (c) controls: verdict unchanged, kwin within +-3 % per row.
# DECISION: v34.1d stays (it is landed as a plain fix + a measured search change) unless a clear regression: a kernel's
#   4-seed mean kwin worse than v34c by more than its seed range, or a CLEAN -> NOT-CLEAN row caused by the new rows; then
# START TEST (main, 15:25-15:58Z 12-25): task 59 (fill x2 s1) at f8eaee2a57d (these pins), fresh worktree, scratch SHARED (npnr /
#   research_tc / dyn38 / rcache linked), 2 CPUs: PASS CLEAN sizer=rulec:5/5, 1972 s; sdf e59a6dd3 / fasm db69695f / kwin_smax 1938755 =
#   v34c1_l task 8 (the same line at v34.1c) byte for byte, as predicted for a control. research/data/v34/starttests/v34d_task59_*.
#   the part that caused it is reverted.
# v34d_l (research, NOT FILED; drafted by helper v34flow 2026-12-23): flow v34's refresh (research/data/v34/README.md), wave 2 (the picked forms' seeds 2-5):
# 59 tasks (p8 1, u4 1, x2 57), task i = line ROWS[i] of research/data/v34/tasks_v34.txt ("n kernel seed form wave expect").
# Body research/data/v34/v34_build.sh: refuses (FLOW-FAILED, at once) a checkout whose rule code / flow code are not the ones
# research/data/v34/v34_code.sh pins, any nextpnr but npnr m13 9bddef0ae9102339 (v34.1c; the v34.1b refresh: npnr_a21 e5015ac1c00ecc25, then m11 2dc4edc13efbf58f), and a fixture that does not emit the line's
# netlist.  Each task: the corner sizer (auto_size.sh rule() at RULE_CORNERS="slow fast", in place), suite_one.sh's verdict
# (sign-off at both corners, the two SLOW vertex runs, the controls), rj/ (rejudge_rule.sh, same rule code), the kernel
# window at SLOW_MAX and at the measured band (bench_sta.py's period), area (reported, never gated).  One result line.
# Time 720 = 3 x the longest farm build of these (kernel, form)s x 1.43 (the corner sizer's mean slowdown from the start-tests),
# max 720 (research/data/v34/mk_requests_v34.py; hist/hist_a18a21.tsv).  Rows at the 720 cap may run out of time: their sizer state stays on $SHARED; v34d_l_r1.sh (beside this file) resumes them.
# READ: research/data/v34/collect_v34.py (mk_kernel_table.sh does it); a row is CLEAN only as collect_v34.py re-derives it.
RQ=v34d_l
ROWS="1,89,90,91,78,158,159,160,11,92,93,94,13,98,99,100,15,104,105,106,19,107,108,109,87,173,174,175,38,125,126,127,39,128,129,130,67,155,156,157,45,137,138,139,46,140,141,142,50,146,147,148,59,24,74,16,82,55,14"
# DECLARED RERUN of these lines (V34_RERUN=1): its rows replace the earlier results of the same lines in collect_v34.py
V34_RERUN=1
export RQ ROWS
exec bash research/data/v34/v34_build.sh
