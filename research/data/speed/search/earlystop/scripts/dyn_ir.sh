#!/bin/bash
# dyn_ir.sh -- the ARRAY path of the Dynamatic stop: image_resize s2 x2 (RAMB18 port B; gen_dyn's dynportb checks: p6355 m0
# PASS, p6330 m0 FAIL with wrong_array=2, both calls DONE), build dir copied without gls/, gls38.sh of the patched tree, then
# sweep38.sh at 6355 6330 6305 (META 0) with DYN38_STOP=1 (default) and DYN38_STOP=0.
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop; X=/tmp/bot/tmp/earlystop/dyn
export TMPDIR=/tmp/bot/tmp/earlystop TC=$HOME/dev2/lib/fpgatoolchain
B=$X/image_resize_s2; rm -rf $B; mkdir -p $B; (cd $SHARED/helpers/gen_dyn/dyn/image_resize_s2 && tar cf - --exclude=./gls .) | (cd $B && tar xf -)
cd $WD/wt; taskset -c 13 research/tools/dyn38/gls38.sh $B $B/gls > $B/gls.log 2>&1; echo "$(date -u +%FT%TZ) gls38 rc=$?: $(tail -1 $B/gls.log)"
for st in 1 0; do n=stop; [ $st = 0 ] && n=full
  /usr/bin/time -f "%e %U %S" -o $X/ir_$n.time env DYN38_STOP=$st DYN38_J=3 taskset -c 13-14 research/tools/dyn38/sweep38.sh $B $X/ir_$n 6355 6330 6305; done
echo "$(date -u +%FT%TZ) done"
