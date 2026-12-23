#!/bin/bash
#CLUSTER array=1-32 cores=2 mem=16G time=300
# selab_ab (FILED by research 2026-12-23T16:06:19Z, parent 573a103eee; drafted by helper selab 2026-12-23): loop-header mux selects from the loop test (BDC_SEL_INIT), the speed
# A/B at flow v33 (PROGRAM 5 item 10, compiler leads; owner 12-22 23:16 item 6, first lead). Part "x2 / p8" (fill, collatz64,
# binary_search, loop_path; 4 seeds; sel + ctl): 32 tasks. Part x8 (twoloops, countloop) is selab_ab8 (32G).
# research/data/selab/README.md: the change (research/data/selfork, re-based on 1bc7e86ca7 as selinit_v33.patch), the emission
# census at 1bc7e86ca7 (census_raw.tsv), the PREDICTION and decision rule (PREDICTION.txt, written 2026-12-23T11:10:23Z
# before any routed result), the start-test.
# Task N = line N of research/data/selab/tasks.txt ("kernel seed form arm expect"); every sel task's CONTROL is the ctl task
# on the next line, in this request (same kernel, seed, form and checkout).
# The control arm is the CURRENT flow: v33 (research/data/v33/v33_code.sh v33_check) on its nextpnr npnr_a21 (v32_tc:
# e5015ac1c00ecc25, toolchain.sh with BD_NPNR_REQUIRE=a21 into toolchain.txt). Arm sel: the same step with
# research/data/selab/selinit_v33.patch COMMITTED in a private worktree of the task (fofall_ab.sh's mechanism: every lane
# checks out HEAD), BDC_SEL_INIT=1; the arm's tree must pass v33_check with the knob unset. Each task refuses (FLOW-FAILED,
# 0 min) an emission that differs from the census's (the expect column).
# Forms: each kernel's v33 SHIPPED form (headline38/ours_u8m.tsv; binary_search x2 at v33), built alone through suite_one.sh as
# suite_x4.sh builds that form; fill / binary_search / loop_path x2, collatz64 p8 (SUITE_TAG=p8).
# cores=2 mem=16G as fofall_a1 / v33b; time=300: ~3x the longest farm run of these kernels' forms: binary_search x2 0:46-1:38
#   (tripcut_a, v30's break netlist; v33's netlist 0:17-0:21, v33b 1-4), loop_path x2 0:43-0:58 and fill x2 0:21-0:23
#   (tripcut_a), collatz64 x2 + p8 in one task 0:32-1:07 (fofall_a1 17-24, flow v32); local start-test (3 cores, shared):
#   see research/data/selab/README.md.
# PREDICTION (PREDICTION.txt): fill 0.80-0.93, collatz64 0.88-0.96, binary_search 0.86-0.98, loop_path 0.93-1.02 (kwin
#   geomean sel / ctl). DECISION: default iff (1) no (kernel, seed) loses PASS / EQUIVALENT / clean against its ctl, (2) no
#   kernel's 4-seed kwin geomean above 1.03 (fewer than 4 kwin pairs = UNDECIDED), (3) every pair built as the census says.
# LOCAL CHECK (start-test, helper selab): tasks 1 / 2 (fill s1 sel / ctl) and 49 / 50 (twoloops x4 s1, start-test lines) run
#   farm-like from a checkout at 1bc7e86ca7 + research/data/selab committed (README "Start-test").
# WHEN: after research/data/selab/ is committed (the farm checks out the head at submission); the head must still be flow v33
#   (v33_check) with bdc/emit.py where selinit_v33.patch applies, else every task refuses: re-cut.
# READ: python3 research/data/selab/sel_judge.py selab_ab,selab_ab8 (fetch origin claude/cluster first).
# START-TEST RESULT (helper selab, before filing; one seed each, npnr_a21): fill x2 s1 kwin sel/ctl 0.918 (inside its range);
#   twoloops x4 s1 1.027 (OUTSIDE the 0.78-0.95 start-test range: loop 2's ring closed again through the 4-way select
#   fork's acks). All 4 routes PASS GLS at SLOW_MAX / FAST_MIN; the init-link NEG FAILs at both. research/data/selab/REPORT.md.
export RQ=selab_ab
exec bash research/data/selab/sel_ab.sh
