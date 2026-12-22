#!/bin/bash
# dyn_base.sh -- "today's" runs for the byte compare: xbingcd s1's build dir copied again, gls38.sh of the UNPATCHED switched
# tree (the held chain only: /tmp/bot/tmp/earlystop/base, git checkout-index of the worktree's index), then that tree's
# sweep38.sh at the periods / META seeds given (PASS 8035 m0, FAIL 7910 m0, 7935 m0, 8010 m1), DYN38_J=4.
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop; X=/tmp/bot/tmp/earlystop/dyn; BT=/tmp/bot/tmp/earlystop/base
export TMPDIR=/tmp/bot/tmp/earlystop TC=$HOME/dev2/lib/fpgatoolchain
B=$X/xbingcd_base; rm -rf $B; mkdir -p $B; (cd $SHARED/helpers/gen_dyn/dyn/xbingcd_s1 && tar cf - --exclude=./gls .) | (cd $B && tar xf -)
cd $BT; taskset -c 13 research/tools/dyn38/gls38.sh $B $B/gls > $B/gls.log 2>&1; echo "$(date -u +%FT%TZ) base gls38 rc=$?: $(tail -1 $B/gls.log)"
for pm in "8035 0" "7910 0" "7935 0" "8010 1"; do set -- $pm
  DYN38_META_SEED=$2 DYN38_J=4 taskset -c 13-14 research/tools/dyn38/sweep38.sh $B $X/xbingcd_base_sweep $1; done
echo "$(date -u +%FT%TZ) base sweeps done"
