#!/bin/bash
#CLUSTER array=1-48 cores=2 mem=16G time=720
# pm_ab (research; prepared by helper pmarker, NOT FILED): the P-marker A/B (research/data/pmarker/README.md "The A/B": the
# change, the kernels whose decisions it can change, the PREDICTION and the decision rule, all written before any arm
# result). firffm (research/data/ffmem/firffm/REPORT.md section 3): auto_size.sh's search ships a route only if P3 < P0 and a
# trim round is kept only if pnow < pprev, where each P is the period of eventgraph.py's auto marker net -- an inner-loop
# net on one route, an outer-loop net on the other (edn_fir u4: 886707 vs 26796 ps): a faster route refused (bench latency
# per call 0.884 / 0.784 of v30's shipped). pmarker.patch: research/tools/auto/pmark.py + auto_size.sh compare on ONE
# quantity -- P when both P's are shown to be periods of one loop (the same net, or a marker rising as often per period of
# the other route's graph as that graph's own marker: exactly the comparison made before), else the latency per call of
# the same stacks (BENCHRES, sum of latmin). A fix, not a knob: the A/B is its guard.
# Tasks (research/data/pmarker/tasks.txt "kernel seed set arm"): 1-24 arm pm = this checkout + pmarker.patch committed in a
# private worktree ($RUNS/wt_pm); 25-48 their same-checkout controls (task N + 24). Kernels: those whose search / trim
# decision can change -- the farm's P-level jumps (firffm scan_pjumps.txt: edn_fir u4 s1 s2 s4 / v30 s2, countnegative x2
# 4/4, fold64 x2, branchloop x2 and image_resize x2 trims) and two sequential loops (twoloops: a switch between its loops
# leaves the P ratio near 1, invisible to that scan). atax (memorder_cov s2, 43.8x) is outside the table (no set here).
# cores=2 mem=16G as ffm_ab2 / if_ab (rebuilds need 16G); time=720: 3x the longest history is above the cap (edn_fir
# ffm_ab2 61-64: 6.9-8.3 h; countnegative if_ab 1-4: 2.3-3.5 h; twoloops tripcut_a / tripfuse_a 1.7-3.9 h; fold64,
# branchloop, image_resize under 1.7 h).
# PREDICTION and decision rule: research/data/pmarker/README.md (written and timestamped before any arm route is built).
# READ: research/tools/ab_pair_ctl.py pm_ab research/data/pmarker (tests 1 and 2) and research/data/pmarker/pm_judge.py
# pm_ab research/data/pmarker (test 3: a pair whose arm logged no changed comparison is the same task twice).
export RQ=pm_ab
exec bash research/data/pmarker/pm_ab.sh
