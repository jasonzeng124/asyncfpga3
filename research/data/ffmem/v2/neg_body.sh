#!/bin/bash
# neg_body.sh -- negative controls of ffm2_ab.sh's checkout checks (helper ffm2): each must FLOW-FAIL with its reason.
#  n1: the checkout's bdc already has ffm2 (its ctl would not be the control)
#  n2: pmark.py present but auto_size.sh without pm_lower (pmarker half-landed)
#  n3: a task line that does not exist
set -u; R=/tmp/bot/repo; KEEP=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ffm2/keep; B=/tmp/bot/tmp/ffm2/st
export TMPDIR=/tmp/bot/tmp/ffm2/tmp; mkdir -p $TMPDIR
for n in n1 n2 n3; do W=$B/co_$n; rm -rf $W; git -C $R worktree prune; git -C $R worktree add -q --detach $W HEAD || exit 1
  mkdir -p $W/research/data/ffmem/v2; cp $KEEP/v2/ffm2.patch $KEEP/v2/ffm2_ab.sh $KEEP/v2/tasks.txt $W/research/data/ffmem/v2/
  cp $R/research/data/pmarker/dryrun/stub_suite_x4.sh $W/research/tools/suite/suite_x4.sh
  case $n in
    n1) git -C $W apply $KEEP/v2/ffm2.patch;;
    n2) git -C $W apply --include='research/tools/auto/pmark.py' $R/research/data/pmarker/pmarker.patch;;
  esac
  git -C $W add -A >/dev/null; git -C $W -c user.name=st -c user.email=st@localhost commit -q -m "neg $n"
  t=1; [ $n = n3 ] && t=999
  O=$B/out_$n; RU=$B/runs_$n; rm -rf $O $RU; mkdir -p $O $RU
  ( cd $W && TASK=$t OUT=$O RUNS=$RU SHARED=$SHARED bash research/data/ffmem/v2/ffm2_ab.sh ) > $O/stdout.txt 2>&1
  echo "$n: $(cat $O/result.txt)"
  rm -rf $W $RU; git -C $R worktree prune; done
