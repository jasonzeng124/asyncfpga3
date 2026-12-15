#!/usr/bin/env bash
# T265: one mutant of the knob-free code: own worktree of c42537904d + mutants.py NAME, build/frontend = cloud/fixtures/
# frontend; research's bdc tests (all) [+ cells/verify tests for the skew.py mutant]; emission (emit1.sh, flow env, no knob)
# of the 47 suite forms (item 75's 35 kernels x2 + the 12 frontend_u4) to compare with the unmutated code's.
# usage: mut_run.sh NAME -> /tmp/bot/t265/mut/NAME/{tests.txt,verify.txt,emit.txt}
M=$1; WT=/tmp/bot/wm_$M; O=/tmp/bot/t265/mut/$M; rm -rf $O; mkdir -p $O
git -C /tmp/bot/repo worktree add -f --detach $WT c42537904d -q 2>/dev/null || git -C $WT checkout -q -- .
python3 /tmp/bot/repo/audit/t265/mutants.py $WT $M > $O/applied.txt 2>&1 || { echo "MUTFAIL $M" >> /tmp/bot/t265/mut/done.txt; exit 1; }
mkdir -p $WT/build && rm -rf $WT/build/frontend && cp -r $WT/cloud/fixtures/frontend $WT/build/frontend
bash /tmp/bot/repo/audit/t265/tests_bdc.sh $WT $O/tests.txt
case $M in m15*) (cd $WT/cells/verify && env -i PATH=$PATH HOME=$HOME python3 -m pytest -q -rA -p no:cacheprovider . > $O/verify.txt 2>&1; echo "exit $?" >> $O/verify.txt);; esac
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
case $M in m15*|m16*|m17*) ;; *)
  for k in $(ls $WT/research/data/suite/board/v29/*.spec | xargs -n1 basename | sed 's/_s1.spec//'); do echo frontend/$k; done > $O/forms.txt
  ls $WT/cloud/fixtures/frontend_u4 | sed 's#^#frontend_u4/#' >> $O/forms.txt
  while read f; do bash /tmp/bot/repo/audit/t265/emit1.sh $WT $WT/cloud/fixtures/$f/comp/handshake_transformed.mlir $O/em/${f/\//_} "$f|flow|mut" $FLOW; done < $O/forms.txt > $O/emit.txt;;
esac
echo "MUTDONE $M" >> /tmp/bot/t265/mut/done.txt
