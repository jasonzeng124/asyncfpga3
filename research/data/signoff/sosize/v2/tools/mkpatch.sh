#!/bin/bash
# build sosize_v2.patch (base: f3a4c34af4 + sosize.patch) and the combined patch (base f3a4c34af4) from the worktree
set -e
W=/tmp/bot/tmp/wt_sosize; P=/tmp/bot/tmp/ss/pk; cd $W
export GIT_INDEX_FILE=$P/idx
rm -f $P/idx
git read-tree f3a4c34af4
git apply --cached research/data/signoff/sosize/sosize.patch
B=$(git write-tree)
git update-index --add research/tools/auto/auto_size.sh research/tools/inplace/size_step.sh research/tools/signoff_audit.py \
  research/tools/signoff_size.py research/data/signoff/sosize/tests/test_pairmin.py research/data/signoff/sosize/tests/test_dipgate.py
N=$(git write-tree)
echo "base tree $B new tree $N"
git diff --full-index --binary $B $N > $P/sosize_v2.patch
git diff --full-index --binary f3a4c34af4 $N > $P/sosize_combined.patch
git diff --stat $B $N
rm -f $P/idx
