#!/bin/bash
# start_test.sh NAME MODE TASK... -- local start test of ffm2_ab.sh (helper ffm2): a worktree at research HEAD + the v2
# files (research/data/ffmem/v2/) committed locally, as the farm would check it out; MODE = real (suite_x4.sh runs) or
# stub (research/data/pmarker/dryrun/stub_suite_x4.sh, committed in the worktree) or stubpm (stub + pmarker.patch
# committed too: the "pmarker landed" checkout). Each task: TASK / OUT / RUNS / SHARED as the farm sets them.
set -u; N=$1; MODE=$2; shift 2; R=/tmp/bot/repo; KEEP=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ffm2/keep
B=/tmp/bot/tmp/ffm2/st; W=$B/co_$N; export TMPDIR=/tmp/bot/tmp/ffm2/tmp; mkdir -p $TMPDIR
rm -rf $W; git -C $R worktree prune; git -C $R worktree add -q --detach $W HEAD || exit 1
mkdir -p $W/research/data/ffmem/v2; cp $KEEP/v2/ffm2.patch $KEEP/v2/ffm2_ab.sh $KEEP/v2/tasks.txt $W/research/data/ffmem/v2/
case $MODE in
  stub*) cp $R/research/data/pmarker/dryrun/stub_suite_x4.sh $W/research/tools/suite/suite_x4.sh
         [ $MODE = stubpm ] && { git -C $W apply $R/research/data/pmarker/pmarker.patch || exit 2; };;
esac
git -C $W add -A >/dev/null; git -C $W -c user.name=st -c user.email=st@localhost commit -q -m "start test $N" || exit 3
mkdir -p $W/build; cp -r $R/cloud/fixtures/frontend $W/build/frontend
for t in "$@"; do O=$B/out_$N/$t; RU=$B/runs_$N/$t; rm -rf $O $RU; git -C $R worktree prune; mkdir -p $O $RU
  echo "== $N task $t start $(date -u +%FT%TZ)"
  ( cd $W && TASK=$t OUT=$O RUNS=$RU SHARED=$SHARED bash research/data/ffmem/v2/ffm2_ab.sh ) > $O/stdout.txt 2>&1
  echo "== $N task $t end $(date -u +%FT%TZ): $(head -1 $O/result.txt 2>/dev/null)"; head -1 $O/task.txt 2>/dev/null; cat $O/built_from.txt 2>/dev/null | head -12
  [ $MODE = real ] || sed -n 1,9p $RU/suite/*/result.txt 2>/dev/null
  git -C $W checkout -q -- . 2>/dev/null; git -C $W clean -qfd -e build 2>/dev/null; done
