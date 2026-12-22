#!/bin/bash
# emitdiff_b.sh OLD NEW -- the patched bdc's (worktree, B) emissions again into NEW, compared with HEAD's (A) kept in OLD by
# emitdiff.sh (HEAD's bdc has not changed since).  One core.  Flow outputs are compared from line 2 (line 1 names the
# input MLIR's path, which differs per side).  Prints: tag config SAME / DIFF / A-FAIL / B-FAIL / BOTH-FAIL.
OLD=$1; NEW=$2; mkdir -p $NEW; B=$SHARED/helpers/rommem/wt; export TMPDIR=/tmp/bot/tmp/rommem
FLOW="BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_AUTO=1"
for f in $B/cloud/fixtures/frontend*/*/comp/handshake_transformed.mlir $B/research/data/validation/fixtures/frontend*/*/comp/handshake_transformed.mlir; do
  tag=$(echo $f | sed 's#.*/\(frontend[^/]*\)/\([^/]*\)/comp/.*#\1__\2#'); case $f in *cloud/fixtures*) tag=cloud_$tag;; *validation*) tag=val_$tag;; esac
  d=$NEW/$tag; o=$OLD/$tag; mkdir -p $d
  (cd $B && python3 bdc/emit.py $f -o $d/B.plain.v > $d/B.plain.log 2>&1) || echo FAIL > $d/B.plain.fail
  (cd $B && env $FLOW python3 bdc/auto.py $f $d/B.auto.mlir > $d/B.flow.log 2>&1 && \
     env $FLOW python3 bdc/emit.py $d/B.auto.mlir --no-top --host-mem -o $d/B.flow.v >> $d/B.flow.log 2>&1) || echo FAIL > $d/B.flow.fail
  for c in plain flow; do
    if [ -e $o/A.$c.fail ] && [ -e $d/B.$c.fail ]; then r=BOTH-FAIL
    elif [ -e $o/A.$c.fail ]; then r=A-FAIL
    elif [ -e $d/B.$c.fail ]; then r=B-FAIL
    elif [ $c = plain ] && cmp -s $o/A.$c.v $d/B.$c.v; then r=SAME
    elif [ $c = flow ] && cmp -s <(tail -n +2 $o/A.$c.v) <(tail -n +2 $d/B.$c.v); then r=SAME
    else r=DIFF; fi
    echo "$tag $c $r"
  done
done
echo DONE
