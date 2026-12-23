#!/bin/bash
#CLUSTER array=425-496 cores=2 mem=32G time=720
# FILED by research 2026-12-23T02:47:45Z as fofall_a8 from claude/research 8c6f564d15 + fofall_v32.patch (heldab keep md5 d9878882, committed with this file; start-test lines: heldab's, results of 145 / 481 pending at filing)
# fofall_a8 (research; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda; NOT FILED): part "A8: the x8 form
# alone (countloop horner iterative_sqrt lfsrfind twoloops xorshift crcu8 fibcall usqrt: 9 kernels x 4 seeds x 2 arms = 72 tasks)"
# of the fork-output fast-fall A/B (research/data/fofall/README.md "The A/B" and "Re-cut for flow v32"). Task N = line N of
# research/data/fofall/tasks.txt ("kernel seed set arm u8"); every fof task's CONTROL is the ctl task on the next line.
# Why x8 is in: flow v32's step tries x8 (suite_x4.sh 'for f in u4:x4 u8:x8 p8:p8') and ships it on 23 (kernel, seed) of
# 7 part-A kernels (headline38/u8m_rule.txt); fofall changes every one of these x8 netlists (census research/data/fofall/em8_v32.txt) except
# crcu8's (no fork-output link; run in both arms because its shipped form depends on the main lines). x2 + x4 + x8 does
# not fit one 720-min task, so x8 runs alone here (suite_one.sh SUITE_TAG=u8, as suite_x4.sh runs it) and fof_judge.py
# assembles the shipped line by suite_x4.sh's rule from these and fofall_a1 / a2's per-form lines.
# Same body, checks and nextpnr as fofall_a1 (flow v32, npnr_a21 e5015ac1c00ecc25).
# mem=32G: x8 builds need it (an x8 sizer was OOM-killed at 16G, 12-20; u8_v30 / u8b_v30 ran at 32G). time=720 (the cap):
# the same kind of task (x8 alone, flow v30, 2 cores) took up to 415 min (u8b_v30: twoloops s2 24889 s, horner s4 14388 s,
# iterative_sqrt s4 10741 s; countloop 6575-7466 s in u8_v30; lfsrfind 2122-2912 s); 3x is over the cap. The compiled
# simulator does not shorten it much: corner_audit's rule took 71 % of an x8 task's wall (u8_v30/8 phases.txt).
# PREDICTION / decision rule: README "The A/B" and "Re-cut for flow v32" (kernel window at ship).
# START-TEST by heldab 2026-12-23 (this body, TASK=481 = fibcall s1 v fof u8, own sparse worktree at 7cdcb5acda + these files uncommitted, build/frontend = cloud/fixtures/frontend, FOF_LOCAL_JOBS=1, 1 CPU, node load ~75; started 02:35Z): v32_check ok, nextpnr e5015ac1c00ecc25, x8 fixture 0a94ce4c (= fingerprints.txt), route u8_fibcall_1_0 (SUITE_TAG=u8), lane at the local fofall commit, netlist 10/10 fork-output links RFAST(1) (census research/data/fofall/em8_v32.txt: 10). <NPNR>
# READ: python3 research/data/fofall/fof_judge.py
exec bash research/data/fofall/fofall_ab.sh
