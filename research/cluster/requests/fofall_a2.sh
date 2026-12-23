#!/bin/bash
#CLUSTER array=25-40,49-64,97-104,113-128,169-176 cores=2 mem=16G time=720
# FILED by research 2026-12-23T02:47:45Z as fofall_a2 from claude/research 8c6f564d15 + fofall_v32.patch (heldab keep md5 d9878882, committed with this file; start-test lines: heldab's, results of 145 / 481 pending at filing)
# fofall_a2 (research; prepared by helper fofall 2026-12-22; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda; NOT FILED): part "A2: no memory port, step 2-6 h (countloop digitdiv fold64 horner prime quadrec twoloops varshift: 64 tasks)" of the fork-output fast-fall A/B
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
# cores=2 mem=16G as ffm_ab2 / divack_ab; time=720: 3x the longest farm run of these kernels' step at v29 / v30 / ffm_ab2
# (research/data/fofall/farm_time.txt, cap 720); x8 is not in these tasks, so the history still prices them.
# PREDICTION: research/data/fofall/README.md "The A/B" (per kernel 0.96-1.00, none above 1.03, no PASS / EQUIVALENT /
# clean lost, no RUNAWAY); the figure is now the KERNEL WINDOW at ship (kwin=), restated before any result in README
# "Re-cut for flow v32".
# LOCAL CHECK (v30 era): tasks 19 (collatz64 s2), 113 (twoloops s1), 153 (fibcall s1), arm fof, run as the farm would from a
# private worktree at f3c7be6ebc + these files (README "Local pilots").
# START-TEST by heldab: the same body as fofall_a1 (start-tested there, TASK=145); form main.
# READ: python3 research/data/fofall/fof_judge.py (all parts; --ref adds v30's build figures).
exec bash research/data/fofall/fofall_ab.sh
