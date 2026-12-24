#!/bin/bash
#CLUSTER array=21-56 cores=2 mem=16G time=370
# v31b_short (research, NOT FILED; prepared by helper v31prep 2026-12-22): flow v31 = v30 + M3 (fcb428e871) + ffm (ffm.patch,
# adopted in <ADOPTION COMMIT>) -- the builds flow v31's re-time still lacks (research/data/v31/README.md), the shorter kernels:
# lines 21-56 of research/data/v31/tasks_build.txt: binary_search, dot2, if_loop_2, loop_path, mul_example, single_loop,
# vector_rescale (set h: suite_x4.sh) and test_memory_10, test_memory_18 (set v: x2, as vbuild.sh), seeds 1-4. Body v31_build.sh:
# ffm_ab.sh's / vbuild.sh's toolchain checks and export line; it refuses a checkout whose bdc does not emit v31's netlists
# (research/data/v31/v31_code.sh) and a fixture that does not emit the md5 its task line expects.
# FILE ONLY AT A HEAD THAT CARRIES ffm IN bdc/emit.py (the request checks out HEAD at submission; the lanes build HEAD).
# Sizing: cores 2, mem 16G; time 370 = 3x the farm's longest build among these: binary_search 369 (suite_v26/1 2.1 h),
# vector_rescale 353, loop_path 342, single_loop 286, mul_example 210, if_loop_2 200, dot2 195; test_memory_10 / 18 at most
# 1162 s in ffm_ab2 / mt_ab / val_build (58 min). ffm_ab2's arm tasks took 0.7-2.8x their own ctl's time.
# LOCAL CHECK (dry run, the flow step stubbed: research/data/v31/dryrun/): tasks 21 (binary_search s1 h) and 49 (test_memory_10 s1 v) at a
# local stand-in for the adoption commit (2106402e04 + ffm.patch): v31_check passes, the fixture / form / memo / step are
# the right ones; the same tasks at 2106402e04 (v30 + M3) FLOW-FAIL "not flow v31's bdc".
# PREDICTION: <research, before filing> (helper's draft in research/data/v31/README.md "PREDICTION draft").
# READ: result.txt per task; research/data/v31/mk_v31_specs.sh e2 v31b_long v31b_short makes the edge specs and part e2's lines.
RQ=v31b_short exec bash research/data/v31/v31_build.sh
