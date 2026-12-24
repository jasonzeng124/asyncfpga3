#!/bin/bash
#CLUSTER array=35-51,83-89 cores=2 mem=16G time=720
# val_build_s3 (research, 2026-12-21 08:3x): val_build_a's tasks of seed 3 (x2 lines 35-51, x4 / p8 lines 83-89 of
# tasks_build.txt). val_build_a waited for 192 free cores (the farm runs floor(200 / cores) of
# a request's tasks at a time), so it was withdrawn unrun and split by seed; past this header, val_build_a.sh unchanged.
# val_build_a (research, 2026-12-21): flow v30 on the validation set (research/data/validation/README.md: the list and its
# PREDICTION committed before any build; these kernels never join suite_x4.sh, an A/B or an adoption rule). Task N = line N
# of research/data/validation/tasks_build.txt ("kernel seed form": 17 kernels x2 x seeds 1-4 = tasks 1-68, then per seed x4
# on fibcall / usqrt / crcu8 / edn_fir / test_memory_12 / matrix and p8 on bit_count = 69-96). Body research/data/
# validation/vbuild.sh (u8_v30.sh's body: the same toolchain checks, export line and suite_one.sh call; the validation
# fixture, its memo cache_val.tsv and if_loop_3's vectors supplied), run by exec. modul64 is built (ours-only column).
# cores=2 mem=16G: the v27 suite's builds (suite_v27: 2 cores, 16G, 152 tasks, at most 7.3 h; suite_v26b at most 11.5 h),
# time=720: 3 x their maximum is above it.
# LOCAL CHECK: vbuild.sh task 1 (fibcall s1 x2) in a worktree at HEAD until auto_size started (memo row found, nextpnr
# 8eb763d9512916cd), and an x4 task through this file; see the filing commit's journal entry.
# READ: result.txt per task; suite_x4.sh's rule (another form ships only if x2 PASSes with rw=none and the form PASSes with a
# smaller lat_call_sum_ns, rule-clean where x2 is) applied when the rows are assembled; then our GLS edge on what ships.
exec bash research/data/validation/vbuild.sh
