#!/bin/bash
#CLUSTER array=30 cores=4 mem=16G time=720
# srclit_u4r_r30b (FILED 2026-12-09 by research; srclit_u4r_r30 was rejected: the farm takes time 1-720 min): srclit_u4r's task 30 (quadrec x2 seed 6) again, at srclit_u4r's own commit
# 96ae0cbaee, with cores=4 and PNR_TIMEOUT=32400 (s: 540 min of the 720, the rest for the draws), nothing else changed. srclit_u4r task 30 ended
# "status=PNR-TIMEOUT (it=0)": nextpnr's in-place sizing of its first route ran past 21600 s, the rule 83 % of the task's
# 6 h (rule CPU 33691 s on 2 cores: the two corners at CA_JOBS=2 oversubscribe them), where its siblings sized in
# 211-672 s. The same remedy as suite13t_s5a_v20_tl1 (twoloops s1, 2026-12-05). The task's checkout is detached to
# 96ae0cbaee and srclit_u4r.sh's own PNR_TIMEOUT is raised there by sed before it runs; its state dir state_srclit
# (removed when task 30 ended) starts empty. Control: suite13t_s5a_v24u4r task 38 (quadrec x2 s6, PASS).
# DRY RUN before filing: checkout + sed + guards in a scratch worktree (journal 12-09).
# PREDICTION (written before filing): PASS 4/4 rule-clean EQUIVALENT within the 720-min limit; luts within the
# quadrec x2 arm's other seeds (6436-6444); its call sum within -8 .. +5 % of the control's 3984 ns.
set -uo pipefail
C=96ae0cbaee
git cat-file -e "$C^{commit}" 2>/dev/null || { echo "status=FLOW-FAILED (commit $C not in this checkout: a shallow clone?)" > "$OUT/result.txt"; exit 0; }
git checkout -q --detach "$C" || { echo "status=FLOW-FAILED (git checkout $C)" > "$OUT/result.txt"; exit 0; }
[ "$TASK" = 30 ] || { echo "status=FLOW-FAILED (this request is task 30 only)" > "$OUT/result.txt"; exit 0; }
RQF=research/cluster/requests/srclit_u4r.sh
grep -q 'PNR_TIMEOUT=21600' "$RQF" && sed -i 's/PNR_TIMEOUT=21600/PNR_TIMEOUT=32400/' "$RQF" && grep -q 'PNR_TIMEOUT=32400' "$RQF" ||
  { echo "status=FLOW-FAILED (could not raise PNR_TIMEOUT in $RQF)" > "$OUT/result.txt"; exit 0; }
exec bash "$RQF"
