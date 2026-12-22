#!/bin/bash
# emitdiff.sh OUT -- every fixture's emission with HEAD's bdc (A) and the patched bdc (B), in two configurations:
#   plain: emit.py MLIR (default knobs);  flow: flow v30's BDC_* knobs, auto.py then emit.py --no-top --host-mem (as
#   rtl_bench.sh / build_bench.sh run it).  Prints one line per (fixture, config): SAME / DIFF / A-FAIL / B-FAIL / BOTH-FAIL.
OUT=$1; mkdir -p $OUT; A=/tmp/bot/tmp/rommem/head_fe; B=$SHARED/helpers/rommem/wt
export TMPDIR=/tmp/bot/tmp/rommem
FLOW="BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_AUTO=1"
one() {
  f=$1; tag=$(echo $f | sed 's#.*/\(frontend[^/]*\)/\([^/]*\)/comp/.*#\1__\2#; s#^.*/cloud/fixtures/#cloud_#; s#^.*/validation/fixtures/#val_#')
  case $f in *cloud/fixtures*) tag=cloud_$tag;; *validation*) tag=val_$tag;; esac
  for side in A B; do
    T=${!side}; d=$OUT/$tag; mkdir -p $d
    (cd $T && python3 bdc/emit.py $f -o $d/$side.plain.v > $d/$side.plain.log 2>&1) || echo FAIL > $d/$side.plain.fail
    (cd $T && env $FLOW python3 bdc/auto.py $f $d/$side.auto.mlir > $d/$side.flow.log 2>&1 && \
       env $FLOW python3 bdc/emit.py $d/$side.auto.mlir --no-top --host-mem -o $d/$side.flow.v >> $d/$side.flow.log 2>&1) \
       || echo FAIL > $d/$side.flow.fail
  done
  for c in plain flow; do
    d=$OUT/$tag
    if [ -e $d/A.$c.fail ] && [ -e $d/B.$c.fail ]; then r=BOTH-FAIL
    elif [ -e $d/A.$c.fail ]; then r=A-FAIL
    elif [ -e $d/B.$c.fail ]; then r=B-FAIL
    elif cmp -s $d/A.$c.v $d/B.$c.v; then r=SAME
    else r=DIFF; fi
    echo "$tag $c $r"
  done
}
export -f one; export OUT A B FLOW
ls $B/cloud/fixtures/frontend*/*/comp/handshake_transformed.mlir $B/research/data/validation/fixtures/frontend*/*/comp/handshake_transformed.mlir \
  | xargs -P 2 -I{} bash -c 'one {}' > $OUT/summary.txt
echo DONE >> $OUT/summary.txt
