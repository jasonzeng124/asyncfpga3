#!/bin/bash
#CLUSTER array=1-24,41-48,65-96,105-112,129-168,177-192 cores=2 mem=16G time=360
# FILED by research 2026-12-23T02:47:45Z as fofall_a1 from claude/research 8c6f564d15 + fofall_v32.patch (heldab keep md5 d9878882, committed with this file; start-test lines: heldab's, results of 145 / 481 pending at filing)
# fofall_a1 (research; prepared by helper fofall 2026-12-22; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda; NOT FILED): part "A1: no memory port, step <= 2 h (16 kernels x 4 seeds x 2 arms = 128 tasks)" of the fork-output fast-fall A/B
# (research/data/fofall/README.md "The A/B" and "Re-cut for flow v32": the change, the census of the kernels it changes, the PREDICTION and the
# decision rule, all committed before any arm result). Task N = line N of research/data/fofall/tasks.txt ("kernel seed
# set arm [form]"); every fof task's CONTROL is the ctl task on the next line (same kernel, seed, form and checkout), in this request.
# The control arm is the CURRENT flow: v32 (research/data/v32/v32_code.sh v32_check: v30 + x8 + M3 + ifconv,storeonly) on its
# nextpnr npnr_a21 (v32_tc: e5015ac1c00ecc25, toolchain.sh with BD_NPNR_REQUIRE=a21 into toolchain.txt). Arm fof: the same
# step with research/data/fofall/fofall.patch committed in a private worktree of the task (ffm_ab.sh / divack_ab.sh's
# mechanism: every lane checks out HEAD, so an uncommitted patch never reaches a netlist). ctl: the checkout as it is.
# Forms: these lines are form "main" = suite_x4.sh's step less x8 (x2, x4 / p8 where the kernel has them); x8 runs as its
# own tasks in fofall_a8 / fofall_a8l and fof_judge.py applies suite_x4.sh's rule to the per-form lines (x8 after x4).
# A part-B kernel (a memory port) at a v30-fast-fall checkout is refused (FLOW-FAILED, 0 min).
# cores=2 mem=16G as ffm_ab2 / divack_ab; time=360: 3x the longest farm run of these kernels' step at v29 / v30 / ffm_ab2
# (research/data/fofall/farm_time.txt, cap 720); x8 is not in these tasks, so the history still prices them.
# PREDICTION: research/data/fofall/README.md "The A/B" (per kernel 0.96-1.00, none above 1.03, no PASS / EQUIVALENT /
# clean lost, no RUNAWAY); the figure is now the KERNEL WINDOW at ship (kwin=), restated before any result in README
# "Re-cut for flow v32".
# LOCAL CHECK (v30 era): tasks 19 (collatz64 s2), 113 (twoloops s1), 153 (fibcall s1), arm fof, run as the farm would from a
# private worktree at f3c7be6ebc + these files (README "Local pilots").
# START-TEST by heldab 2026-12-23 (this body, TASK=145 = crcu8 s1 v fof main, own sparse worktree at 7cdcb5acda + these files uncommitted, build/frontend = cloud/fixtures/frontend, RUNS/OUT/TMPDIR on /tmp, FOF_LOCAL_JOBS=1, 1 CPU, node load ~75; started 02:35Z): v32_check ok, toolchain.sh ok on npnr_a21 e5015ac1c00ecc25 (task.txt within 30 s); lane sl_crcu8_1 at the local fofall commit (fofall-line 1), compile 'fork out fast fall 1', the lane's netlist 4/4 fork-output links RFAST(1); the first lane routed past nextpnr (bitstream at 02:42Z). Result line: <RESULT>
# READ: python3 research/data/fofall/fof_judge.py (all parts; --ref adds v30's build figures).
exec bash research/data/fofall/fofall_ab.sh
