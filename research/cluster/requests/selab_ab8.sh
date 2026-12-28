#!/bin/bash
#CLUSTER array=33-48 cores=2 mem=32G time=720
# selab_ab8 (FILED by research 2026-12-23T16:06:19Z, parent 573a103eee; drafted by helper selab 2026-12-23): part x8 of the BDC_SEL_INIT speed A/B at flow v33 (selab_ab's
# header holds the rest): twoloops and countloop, which ship x8 since flow v32 (headline38/u8m_rule.txt: all 4 seeds of
# both), seeds 1-4, sel + ctl: 16 tasks. Task N = line N of research/data/selab/tasks.txt; ctl on the next line.
# Body, checks, nextpnr pin (npnr_a21 e5015ac1c00ecc25), figure (kwin at ship) and decision rule: as selab_ab.
# Form x8 alone through suite_one.sh with SUITE_TAG=u8 on cloud/fixtures/frontend_u8/K (as suite_x4.sh runs it).
# mem=32G: x8 rebuilds need 32G (16G OOM-killed the sizer silently, 12-20; fofall_a8 / ship_v32s234x8 ran at 32G).
# time=720 = the cap: 3x the longest farm run exceeds it: twoloops x8 0:57-6:45 (fofall_a8 457-464, flow v32; 459 = 6:45:18),
#   countloop x8 1:24-3:46 (fofall_a8 425-432; cluster ref 58a1f91c15, read 2026-12-23T15:04Z). EXPECT a TIMEOUT on a
#   twoloops arm task now and then: it is a row (UNDECIDED for test (2) until rerun), never a 0.
# PREDICTION (PREDICTION.txt): twoloops x8 0.84-0.97, countloop x8 0.95-1.03 (kwin geomean sel / ctl).
# No local start-test of an x8 task (the helper's 16 GB budget); the x8 path of the body is the x4 path with another tag
#   (start-tested on twoloops x4 s1, tasks 49 / 50).
# READ: python3 research/data/selab/sel_judge.py selab_ab,selab_ab8.
# START-TEST RESULT (helper selab, before filing; one seed each, npnr_a21): fill x2 s1 kwin sel/ctl 0.918 (inside its range);
#   twoloops x4 s1 1.027 (OUTSIDE the 0.78-0.95 start-test range: loop 2's ring closed again through the 4-way select
#   fork's acks). All 4 routes PASS GLS at SLOW_MAX / FAST_MIN; the init-link NEG FAILs at both. research/data/selab/REPORT.md.
export RQ=selab_ab8
exec bash research/data/selab/sel_ab.sh
