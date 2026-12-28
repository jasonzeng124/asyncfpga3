#!/bin/bash
# chain.sh -- (emland helper) after phase A: simcheck of formal's kernels, then (once the fixtures are placed:
# placed.flag) bdc pytest in both worktrees, then the RTL queue. At most 2 processes at a time.
T=/tmp/bot/tmp/emland; WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/emland
while [ ! -f $T/A.done ]; do sleep 10; done
xargs -P 2 -I CMD sh -c CMD < $T/jobs_sc.txt > $T/lines_sc.txt 2>&1; date -u +%T > $T/sc.done
while [ ! -f $T/placed.flag ]; do sleep 10; done
for w in wt wt1; do (cd $WD/$w && ln -sfn /tmp/bot/repo/dynamatic dynamatic && TMPDIR=$T timeout 3000 python3 -m pytest -q -p no:cacheprovider bdc/ > $T/pytest_$w.txt 2>&1; echo "rc=$?" >> $T/pytest_$w.txt) & done; wait
date -u +%T > $T/pytest.done
TMPDIR=$T bash $WD/wt/research/data/exitmerge/v2/rtl/rtl_queue.sh $T/jobs_rtl.txt $T/rtl_out.txt 2; date -u +%T > $T/rtl.done
