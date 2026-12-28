#!/bin/bash
#CLUSTER array=4 cores=4 mem=32G time=720
# xblock_cov4r (FILED 2026-12-08 by research): xblock_cov4 task 4 (cnn s4, trim-only from xblock_cov3's finished loop,
# GATE_TBATCH 24 ms) again: the farm ended it in 11 s at 20:31 UTC with an empty log (no result; its state
# SHARED/state_xbcov4/cnn_4 is intact). Since then bdc's literal links (96ae0cbaee) change cnn's netlist, and a trim-only
# resume refuses a route that is not the loop's, so this task runs xblock_cov4 AS FILED: it checks out the commit
# xblock_cov4 was submitted at (375acd2ba5, 20:11:12 UTC) in its own checkout (README: every task has a checkout of its own)
# and runs that commit's xblock_cov4.sh with TASK=4. lane2.sh builds from the checkout's HEAD, so the whole flow is that
# commit's.
# PREDICTION (xblock_cov4's): rebuilds xblock_cov3's cnn s4 route, sdf 33e03c8e; PASS 4/4 with every array right after
# every call; it may hit the 720-min limit (a cnn draw is ~1000 s of vvp per simulated ms).
set -uo pipefail
C=375acd2ba5
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (commit $C not in this checkout: a shallow clone?)" > "$OUT/result.txt"; exit 0; }
git checkout -q --detach "$C" || { echo "status=FLOW-FAILED (git checkout $C)" > "$OUT/result.txt"; exit 0; }
[ "$TASK" = 4 ] || { echo "status=FLOW-FAILED (this request is task 4 only)" > "$OUT/result.txt"; exit 0; }
exec bash research/cluster/requests/xblock_cov4.sh
