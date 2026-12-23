#!/bin/bash
#CLUSTER array=497-512 cores=2 mem=48G time=720
# FILED by research 2026-12-23T02:47:45Z as fofall_a8l from claude/research 8c6f564d15 + fofall_v32.patch (heldab keep md5 d9878882, committed with this file; start-test lines: heldab's, results of 145 / 481 pending at filing)
# fofall_a8l (research; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda; NOT FILED): part "A8L: the x8
# form alone, the long ones (quadrec, varshift: 2 kernels x 4 seeds x 2 arms = 16 tasks)" of the fork-output fast-fall A/B
# (research/data/fofall/README.md "The A/B" and "Re-cut for flow v32"). Task N = line N of research/data/fofall/tasks.txt
# ("kernel seed set arm u8"); every fof task's CONTROL is the ctl task on the next line. Same body as fofall_a8 / a1.
# Both kernels ship x8 on all 4 seeds under flow v32 (headline38/u8m_rule.txt), and fofall changes both x8 netlists.
# mem=48G: u8_v30's quadrec s3 x8 task was OUT_OF_MEMORY at 32G (09:19:51). time=720 (the cap): the same kind of task
# took 20525-35776 s on varshift and 27083 s / TIMEOUT at 720 min (2 of 4) on quadrec (u8_v30). EXPECT TIMEOUTS on quadrec:
# fof_judge.py then leaves x8 out of BOTH arms of that (kernel, seed) (form-matched) and says so.
# PREDICTION / decision rule: README "The A/B" and "Re-cut for flow v32" (kernel window at ship).
# START-TEST by heldab: none of its own (the body and form u8 are start-tested in fofall_a8's header).
# READ: python3 research/data/fofall/fof_judge.py
exec bash research/data/fofall/fofall_ab.sh
