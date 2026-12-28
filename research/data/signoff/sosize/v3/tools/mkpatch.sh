#!/bin/bash
# B_v34.patch (base: b959b62212 + research/data/signoff/sosize/v2/sosize_combined.patch) and the combined patch
# (sosize_combined + B_v34, base b959b62212) from the worktree wt_sov3, via a scratch index (no commit)
set -e
W=/tmp/bot/tmp/wt_sov3; P=/tmp/bot/tmp/s3/pk; cd $W
export GIT_INDEX_FILE=$P/idx
rm -f $P/idx
git read-tree b959b62212
git apply --cached research/data/signoff/sosize/v2/sosize_combined.patch
B=$(git write-tree)
git update-index --add research/tools/signoff_audit.py research/tools/suite/suite_one.sh research/tools/suite/test_suite_ctl.sh \
  research/tools/verdict/corner_tri.py research/tools/verdict/signoff_verdict.sh research/tools/verdict/test_corner_tri.py \
  research/tools/verdict/test_signoff_verdict.sh research/tools/verdict/test_b_env.py research/tools/verdict/test_b_gate.py \
  research/tools/verdict/test_b_equal.py
N=$(git write-tree)
echo "base tree (b959 + sosize_combined) $B; new tree $N"
git diff --full-index --binary $B $N > $P/B_v34.patch
git diff --full-index --binary b959b62212 $N > $P/sosize_B_v34_combined.patch
git diff --stat $B $N
rm -f $P/idx
