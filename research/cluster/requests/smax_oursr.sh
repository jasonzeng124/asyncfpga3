#!/bin/bash
#CLUSTER array=83,100 cores=7 mem=32G time=720
# smax_oursr (FILED 2026-12-10 by research): smax_ours tasks 83 (nested_loop s3) and 100 (varshift s4) again. The farm
# ended both in 2-5 s with an empty log (status.txt FAILED 00:00:05 / 00:00:02, no result), node failures, not verdicts.
# Each task runs smax_ours AS FILED: it checks out the commit smax_ours was submitted at (fa676894a3, 03:59:16 UTC) in its
# own checkout and runs that commit's smax_ours.sh with the same TASK (which rebuilds the route at its ouredge commit,
# column 6 of tasks_ours.txt, and finds our GLS edge at SLOW_MAX).
# PREDICTION: both EDGE; nested_loop s3 within its other seeds' 0.919-1.089 of Dynamatic, varshift s4 within 2.003-2.618
# (table_smax.txt at 146 / 149).
# assemble_smax.sh reads them with OURS_OUT pointing at a dir holding smax_ours's and these two (see the journal 12-10).
set -uo pipefail
C=fa676894a3
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (commit $C not in this checkout: a shallow clone?)" > "$OUT/result.txt"; exit 0; }
git checkout -q --detach "$C" || { echo "status=FLOW-FAILED (git checkout $C)" > "$OUT/result.txt"; exit 0; }
case "$TASK" in 83|100) ;; *) echo "status=FLOW-FAILED (this request is tasks 83 and 100 only)" > "$OUT/result.txt"; exit 0;; esac
exec bash research/cluster/requests/smax_ours.sh
