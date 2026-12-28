#!/bin/bash
#CLUSTER array=9-16,21-24,33-40,45-48 cores=2 mem=16G time=720
# FILED by research 2026-12-23T04:22:49Z as pm_ab from claude/research 1ecb617e60 + pm_v32.patch (heldab keep md5 810babb0, committed with this file). Start-test (heldab): task 13 (branchloop s1 pm, 63b6bca298) x2 line PASS rule clean EQUIVALENT, pmark's compare logged; the x2+p8 assembly NOT start-tested.
# pm_ab (research; prepared by helper pmarker; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda, checked at 63b6bca298; NOT FILED): the P-marker A/B
# (research/data/pmarker/README.md "The A/B", "Re-cut for flow v32": the change, the kernels whose decisions it can change,
# the PREDICTION and the decision rule, all written before any arm result). firffm (research/data/ffmem/firffm/REPORT.md
# section 3): auto_size.sh's search ships a route only if P3 < P0 and a trim round is kept only if pnow < pprev, where each
# P is the period of eventgraph.py's auto marker net -- an inner-loop net on one route, an outer-loop net on the other: a
# faster route refused. pmarker.patch: research/tools/auto/pmark.py + auto_size.sh compare on ONE quantity -- P when both
# P's are shown to be periods of one loop, else the latency per call of the same stacks. A fix, not a knob.
# Tasks (research/data/pmarker/tasks.txt "kernel seed set arm"): 1-24 arm pm = this checkout + pmarker.patch committed in a
# private worktree ($RUNS/wt_pm); 25-48 their same-checkout controls (task N + 24). MEMORY KERNELS DROPPED before any result
# (README "Memory kernels DROPPED"): under signoff's gates a memory kernel is never clean (G I-capture unfixable; ffm2_ab
# start-test 25 NOT-CLEAN), auto_size.sh's nneg (:846) counts it and the search ships only a clean route (:1239/1272/1285),
# so edn_fir / countnegative / image_resize (1-8, 17-20, 25-32, 41-44) test nothing. THIS array: branchloop, fold64, twoloops.
# The ctl is the CURRENT flow: v32 (research/data/v32/v32_code.sh v32_check) on npnr_a21 (v32_tc, e5015ac1c00ecc25).
# Forms: the A/B's own (x2, x4, p8): the body takes the x8 fixture out of the task's checkout (README "Re-cut for flow v32":
# no x8 in the P-jump history the kernels come from; fold64 x8 never finished in 720 min). x8 decisions are NOT judged.
# cores=2 mem=16G as ffm_ab2 / if_ab (rebuilds need 16G); time=720: 3x twoloops' 3.9 h (tripcut_a / tripfuse_a 1.7-3.9 h)
# is above the cap; fold64 0.8-1.3 h, branchloop 0.4-0.5 h.
# PREDICTION and decision rule: research/data/pmarker/README.md (PREDICTION 16:58Z kept; the rule restated for the kernel
# window in "Re-cut for flow v32", before any result).
# START-TEST by heldab 2026-12-23 (local, 1 CPU, this file's body, own RUNS/OUT, build/frontend = cloud/fixtures/frontend; tree
# 63b6bca298): task 13 (branchloop s1 pm), from 03:08Z: task.txt "v32_check ok, x8 not tried, at b0c21909b3 = HEAD^ + pmarker.patch
# 5dced10f", nextpnr e5015ac1c00ecc25; the lane logged pmark's compare ("P markers: new P=27086 ... vs base P=27118 ...: same
# marker: P compared: lower"); x2 line status=PASS draws=4/4 P=27086 trims=1 rule=clean bits=EQUIVALENT lat_call_sum_ns=5466
# kwin=4809126; the p8 form's route built past nextpnr (p8_branchloop_1_0 50757cbd, ffmux-clean); the shipped line was not back
# by 04:22Z (marked: x2 + p8 assembly not start-tested).
# READ: python3 research/data/pmarker/pm_judge.py pm_ab research/data/pmarker (tests 1 and 2 on kwin at ship, test 3; skips the
# dropped kernels).
export RQ=pm_ab
exec bash research/data/pmarker/pm_ab.sh
