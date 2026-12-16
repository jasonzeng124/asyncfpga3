#!/bin/bash
#CLUSTER array=4 cores=4 mem=32G time=720
# xblock_cov5b (FILED 2026-12-09 by research): xblock_cov5 for cnn seed 4, whose xblock_cov4r run (xblock_cov4 task 4 again)
# ALSO hit the 12 h limit in its draws (collected 2026-12-09 10:28: route 33e03c8e rebuilt trim-only, full stack EQUIVALENT,
# gls-sim 8.5 h, no draw judged). Body and reasoning as xblock_cov5 (below), task 4 only. xblock_cov4
# tasks 1 / 2 hit the farm's 12 h limit inside their draws (collected 2026-12-09 08:20): each had rebuilt its loop's route
# (914bab1e / 5e32b836) trim-only and its full stack said EQUIVALENT, then 4 parallel draws of 2 runs of a ~9.5 ms call
# each (gls-sim 9.1 h of task 1) did not finish; no draw was judged (research/data/memorder/xblock/README.md). cnn s3 fit
# (10.1 h). One run per batch halves each draw; every array is still read back after the call and compared with the C's
# (oracle_mem.sh at 1 run; SUITE_NRUNS_NONDEGEN=1 keeps 1, as only a count > 1 can return a call's fill), as memorder_cov
# judged bicg. What it gives up: the bench's run-to-run repeatability check within a batch.
# Mechanics: the task's checkout is detached to 375acd2ba5 (xblock_cov4's head: HEAD's literal links change cnn's netlist,
# and a trim-only resume refuses any route but the loop's) and xblock_cov4.sh runs there for the same task number, with
# GATE_NRUNS=1 exported (xblock_cov4.sh's export line does not set it). It resumes from SHARED/state_xbcov4/cnn_S, which
# xblock_cov4's timed-out tasks left in place (their CLEAN loop state, so AUTO_TRIM_ONLY). (xblock_cov5 has cnn s1 / s2.)
# DRY RUN before filing: checkout + env pass-through in a scratch worktree (journal 12-09).
# PREDICTION (written before filing): PASS 4/4 rule-clean EQUIVALENT, every array right after the call, on its
# loop's route (sdf 33e03c8e), inside 720 min (draws about half of xblock_cov4's). A wrong array is a finding
# against the token: stop and look.
set -uo pipefail
C=375acd2ba5
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (commit $C not in this checkout: a shallow clone?)" > "$OUT/result.txt"; exit 0; }
git checkout -q --detach "$C" || { echo "status=FLOW-FAILED (git checkout $C)" > "$OUT/result.txt"; exit 0; }
case $TASK in 4) ;; *) echo "status=FLOW-FAILED (this request is cnn s4: task 4 only)" > "$OUT/result.txt"; exit 0;; esac
grep -qE '^[^#]*GATE_NRUNS=' research/cluster/requests/xblock_cov4.sh && { echo "status=FLOW-FAILED (xblock_cov4.sh sets GATE_NRUNS itself)" > "$OUT/result.txt"; exit 0; }
export GATE_NRUNS=1
exec bash research/cluster/requests/xblock_cov4.sh
