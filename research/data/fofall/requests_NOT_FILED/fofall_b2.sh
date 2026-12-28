#!/bin/bash
#CLUSTER array=217-224,297-320,345-352,361-400 cores=2 mem=16G time=720
# fofall_b2 (research; prepared by helper fofall 2026-12-22, NOT FILED): part "B2: memory port, needs ffm in the checkout, step 2-8 h (countnegative crc32buf edn_fir fir if_loop_3 nested_loop ns_search share_test_1 share_test_2 video_filter: 80 tasks)" of the fork-output fast-fall A/B
# (research/data/fofall/README.md "The A/B": the change, the census of the kernels it changes, the PREDICTION and the
# decision rule, all committed before any arm result). Task N = line N of research/data/fofall/tasks.txt ("kernel seed
# set arm"); every fof task's CONTROL is the ctl task on the next line (same kernel, seed and checkout), in this request.
# Arm fof: the checkout's per-kernel step (suite_x4.sh: x2, then x4 / p8 where the kernel has them, the faster PASSING
# one ships) with research/data/fofall/fofall.patch committed in a private worktree of the task (ffm_ab.sh / divack_ab.sh's
# mechanism: every lane checks out HEAD, so an uncommitted patch never reaches a netlist). ctl: the checkout as it is.
# Body research/data/fofall/fofall_ab.sh = divack_ab.sh's (the same toolchain checks, flow-v30 code checks and export
# line); task.txt names the checkout's fast fall (v30 / ffm); built_from.txt the lane head, the compile steps' "fork out
# fast fall" lines and each netlist's fork-output links with RFAST. A part-B kernel (a memory port) at a v30-fast-fall
# checkout is refused (FLOW-FAILED, 0 min): file part B only once ffm.patch has landed.
# cores=2 mem=16G as ffm_ab2 / divack_ab; time=720: 3x the longest farm run of these kernels' step at v29 / v30 / ffm_ab2
# (research/data/fofall/farm_time.txt, cap 720).
# PREDICTION: research/data/fofall/README.md "The A/B" (per kernel 0.96-1.00, none above 1.03, no PASS / EQUIVALENT /
# clean lost, no RUNAWAY).
# LOCAL CHECK: tasks 19 (collatz64 s2), 113 (twoloops s1), 153 (fibcall s1), arm fof, run as the farm would from a
# private worktree at f3c7be6ebc + these files (README "Local pilots").
# READ: python3 research/data/fofall/fof_judge.py (all parts; --ref adds v30's build figures).
exec bash research/data/fofall/fofall_ab.sh
