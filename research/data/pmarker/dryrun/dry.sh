#!/bin/bash
# dry.sh NAME [JOIN] -- worktree at research HEAD + research/data/pmarker (+ suitejoin2.patch) + stub, committed locally; run tasks 1 25 5 29
set -u; N=$1; J=${2:-}; R=/tmp/bot/repo; W=/tmp/bot/tmp/pmdry/$N; export TMPDIR=/tmp/bot/tmp
rm -rf $W; git -C $R worktree prune; git -C $R worktree add -q --detach $W HEAD || exit 1
cp -r $R/research/data/pmarker $W/research/data/; cp /tmp/bot/tmp/pmdry/stub_suite_x4.sh $W/research/tools/suite/suite_x4.sh
[ -n "$J" ] && { git -C $W apply $R/research/data/validation/merge/suitejoin2.patch || exit 2; }
git -C $W add -A >/dev/null; git -C $W -c user.name=dry -c user.email=dry@localhost commit -q -m "dry $N" || exit 3
mkdir -p $W/build; cp -r $R/cloud/fixtures/frontend $W/build/frontend
for t in 1 25 5 29; do O=/tmp/bot/tmp/pmdry/out_$N/$t; RU=/tmp/bot/tmp/pmdry/runs_$N/$t; rm -rf $O $RU; mkdir -p $O $RU
  ( cd $W && TASK=$t OUT=$O RUNS=$RU SHARED=$SHARED bash research/data/pmarker/pm_ab.sh ) > $O/stdout.txt 2>&1
  echo "== $N task $t: $(head -1 $O/result.txt)"; sed -n 2,9p $O/result.txt; git -C $W checkout -q -- . 2>/dev/null; git -C $W clean -qfd -e build 2>/dev/null; done
