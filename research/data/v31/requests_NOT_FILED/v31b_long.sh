#!/bin/bash
#CLUSTER array=1-20 cores=2 mem=16G time=720
# v31b_long (research, NOT FILED; prepared by helper v31prep 2026-12-22): flow v31 = v30 + M3 (fcb428e871) + ffm (ffm.patch,
# adopted in <ADOPTION COMMIT>) -- the builds flow v31's re-time still lacks (research/data/v31/README.md), long kernels:
# lines 1-20 of research/data/v31/tasks_build.txt: fir, share_test_1, sumi3_mem (set h: suite_x4.sh, the flow's per-kernel
# step) and ns_search, crc32buf (set v: suite_one.sh x2, as vbuild.sh), seeds 1-4. Body research/data/v31/v31_build.sh:
# ffm_ab.sh's / vbuild.sh's toolchain checks and export line; it refuses a checkout whose bdc does not emit v31's netlists
# (research/data/v31/v31_code.sh) and a fixture that does not emit the md5 its task line expects.
# FILE ONLY AT A HEAD THAT CARRIES ffm IN bdc/emit.py (the request checks out HEAD at submission; the lanes build HEAD).
# Sizing: cores 2, mem 16G (ffm_ab2 / val_build / suite_v27); time 720 = the cap: 3x the farm's longest build of each
# kernel is fir 716 (fold_v28a/39 4.0 h), share_test_1 531, sumi3_mem 519, crc32buf 604 (val_build_s4m/60 3.4 h), ns_search
# 920 (val_build_s1/11 5.1 h: over the cap; 2.3x margin). ffm_ab2's arm tasks took 0.7-2.8x their own ctl's time (if_loop_3 2.8x).
# LOCAL CHECK (dry run, the flow step stubbed: research/data/v31/dryrun/): tasks 1 (fir s1 h) and 13 (ns_search s1 v) at a
# local stand-in for the adoption commit (2106402e04 + ffm.patch): v31_check passes, the fixture / form / memo / step are
# the right ones; the same tasks at 2106402e04 (v30 + M3) FLOW-FAIL "not flow v31's bdc".
# PREDICTION: <research, before filing> (helper's draft in research/data/v31/README.md "PREDICTION draft").
# READ: result.txt per task; research/data/v31/mk_v31_specs.sh e2 v31b_long v31b_short makes the edge specs and part e2's lines.
RQ=v31b_long exec bash research/data/v31/v31_build.sh
