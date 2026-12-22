#!/bin/bash
# dyn_two.sh -- xbingcd s1 x2 (wide host; farm val_dyn task 6 via dynrepin W: EDGE 8035 / FIRST_FAIL 8010, FAIL rows with a
# wrong result and every call run, 10-15 s each) and lfsrfind s3 x4 (dynrepin B: EDGE 6205 / FIRST_FAIL 6180, FAIL rows with
# wrong results / cycles): the build dir copied (without gls/), gls38.sh of the switched tree + earlystop patch, then
# dyn_edge.sh (edge38.sh J=4, DYN38_STOP=1 vs 0).
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop; X=/tmp/bot/tmp/earlystop/dyn
export TMPDIR=/tmp/bot/tmp/earlystop TC=$HOME/dev2/lib/fpgatoolchain
for p in "xbingcd_s1 $SHARED/helpers/gen_dyn/dyn/xbingcd_s1" "lfsrfind_s3 /tmp/bot/tmp/gen_annot/dyn/B_lfsrfind_s3_x4/dyn38/lfsrfind_s3"; do
  set -- $p; n=$1 S=$2; B=$X/$n
  rm -rf $B; mkdir -p $B; (cd $S && tar cf - --exclude=./gls .) | (cd $B && tar xf -)
  cd $WD/wt; /usr/bin/time -f "%e %U %S" -o $X/gls38_$n.time taskset -c 13 research/tools/dyn38/gls38.sh $B $B/gls > $B/gls.log 2>&1
  echo "$(date -u +%FT%TZ) $n gls38 rc=$? $(cat $X/gls38_$n.time): $(tail -1 $B/gls.log)"
  $WD/scripts/dyn_edge.sh $B $X/${n%_s*}
done
