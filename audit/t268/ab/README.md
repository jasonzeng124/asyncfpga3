# T268 audit: ffm_ab2 (memory fast fall) and if_ab (frontend if-conversion)

Status: IN PROGRESS (started 10:05 UTC). Verdicts are added below as they land.

## Plan

Treat every research claim as false until reproduced. For ffm_ab2 (Part A): read
research/data/ffmem (README, ab_judge.py, tasks.txt, ffm.patch) and the request
script, then use my own script (not ab_judge.py) on the raw per-task farm files in
results/ffm_ab2 and the v30 records named in each spec header. Checks: like-with-like
(kernel/seed/form/corner/bench, md5s, the latency figure), ctl byte-for-byte rebuild,
when the pinning was committed vs when results landed (git log -p and cluster-branch
landing times), what happens to kernels with no control, "nothing lost" (every task
PASS/EQUIV/rule-clean), ratios and per-kernel geomeans, and the decision rule applied as
written before results. For if_loop_3 I recount the critical-cycle elements myself from
cyc_0.txt and compare with the PREDICTION as committed. For if_ab (Part B): read the
request/task body to see how an arm picks its fixture and whether a wrong fixture fails
the task; check every landed record; regenerate the arm fixtures if the Dynamatic frontend
runs here (otherwise review the MLIR diffs by hand and mark byte equality UNVERIFIED);
reconstruct the commit timeline of the prediction vs pilot output and farm results;
recompute the landed if_ab results and list what is pending. Working log: NOTES.md;
scripts and small result files next to this README.

## Verdicts

(pending)
