#!/bin/bash
# survey.sh TAG SRCTREE OUT [KLIST] -- run bdc/frontend.sh of SRCTREE (a tree with bdc/ and kernels/; dynamatic is
# linked in) on every kernel of KLIST (default: every <k>/<k>.c under kernels/ and dynamatic/integration-test/, one
# level of grouping) in the four forms the flow builds (x2; u4 = FE_UNROLL_N=4; p8 = FE_PRED_K=8; u8 = FE_UNROLL_N=8),
# one kernel at a time.  Each run's comp/ folder goes to OUT/F/K/comp, its log to OUT/F/K/log.txt, one result line to
# OUT/results.tsv: form kernel rc last-line.  The frontend copy used here also saves step 4's output as comp/step4.ll
# (one cp; nothing else differs from SRCTREE's frontend.sh).
TAG=$1; SRC=$2; OUT=$3; KL=${4:-}
R=/tmp/bot/repo; T=/tmp/bot/tmp/intrin/sv_$TAG
rm -rf $T; mkdir -p $T $OUT; cp -r $SRC/bdc $SRC/kernels $T/; ln -s $R/dynamatic $T/dynamatic
sed -i 's|^require_nonempty "$COMP/clang.opt.ll" "opt canonicalization passes"$|&\ncp "$COMP/clang.opt.ll" "$COMP/step4.ll"|' $T/bdc/frontend.sh
grep -q 'step4.ll' $T/bdc/frontend.sh || { echo "survey: could not instrument frontend.sh"; exit 2; }
if [ -z "$KL" ]; then
  KL=$OUT/kernels.txt
  { for d in $R/kernels/*/ $R/dynamatic/integration-test/*/ $R/dynamatic/integration-test/*/*/; do
      k=$(basename $d); [ -f $d/$k.c ] && echo $k; done; } | sort -u > $KL
fi
cd $T
for F in x2 u4 p8 u8; do
  case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; u8) E=FE_UNROLL_N=8;; esac
  for K in $(grep -v '^#' $KL); do
    env $E TMPDIR=/tmp/bot/tmp/intrin timeout 900 bash bdc/frontend.sh $K > log.txt 2>&1; rc=$?
    mkdir -p $OUT/$F/$K; rm -rf $OUT/$F/$K/comp
    [ -d build/frontend/$K/comp ] && mv build/frontend/$K/comp $OUT/$F/$K/comp
    rm -rf build/frontend/$K; mv log.txt $OUT/$F/$K/log.txt
    printf '%s\t%s\t%s\t%s\n' $F $K $rc "$(grep -v '^ *[0-9]* *0x\|^Stack\|^PLEASE\|^[0-9]\+\.\s' $OUT/$F/$K/log.txt | tail -1 | cut -c1-160)" >> $OUT/results.tsv
  done
done
echo "survey $TAG done $(date -u +%FT%TZ)" >> $OUT/results.tsv
