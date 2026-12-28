#!/bin/bash
#CLUSTER array=124 cores=2 mem=16G time=720
# suite_v26br (FILED 2026-12-10 by research): suite_v26b task 124 (sqrtsub s4) again. The farm ended it in 2 s with an
# empty log and no out dir (status.txt: FAILED 00:00:02), a node failure, not a verdict (as smax_dyn task 18
# on 12-10). This task runs suite_v26b AS FILED: it checks out the commit suite_v26b was submitted at (31d01e3672,
# 16:10:51 UTC) in its own checkout and runs that commit's suite_v26b.sh with TASK=124, so the whole flow is v26's.
# PREDICTION: sqrtsub s4 PASS 4/4 rule-clean EQUIVALENT, form x2 (s1-s3 in suite_v26b took 23-46 min and passed).
# v26_cmp.py reads it with the extra OUT_DIR $SHARED/../req/suite_v26br/out (task 124 is in no other).
set -uo pipefail
C=31d01e3672
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (commit $C not in this checkout: a shallow clone?)" > "$OUT/result.txt"; exit 0; }
git checkout -q --detach "$C" || { echo "status=FLOW-FAILED (git checkout $C)" > "$OUT/result.txt"; exit 0; }
[ "$TASK" = 124 ] || { echo "status=FLOW-FAILED (this request is task 124 only)" > "$OUT/result.txt"; exit 0; }
exec bash research/cluster/requests/suite_v26b.sh
