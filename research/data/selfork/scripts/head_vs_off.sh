#!/bin/bash
# head_vs_off.sh: every fixture diff_all.sh compiled, emitted by HEAD's bdc (headbdc = git archive of 50388a0c84) with the
# same knobs, compared with the patched bdc's BDC_SEL_INIT-unset emission (diffall/<t>/off.v): the knob unset must change
# nothing anywhere. One line per fixture in diffall/head_vs_off.tsv. Runs with the RTL sample's vvp paused (PID $1).
B=/tmp/bot/tmp/selfork; H=$B/headbdc; W=$B/wt; OUT=$B/diffall; export TMPDIR=$B/tmp
export BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
  BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_TRIP_FUSE=1
[ -n "$1" ] && kill -STOP $1 && echo "$(date -u +%FT%TZ) paused $1 for head_vs_off" >> $B/rtl/pauses.txt
: > $OUT/head_vs_off.tsv
for f in $W/cloud/fixtures/frontend*/*/comp/handshake_transformed.mlir; do
  t=$(echo ${f#$W/cloud/fixtures/} | cut -d/ -f1,2 | tr / _); O=$OUT/$t
  [ -f $O/off.v ] || continue
  T=$(mktemp -d)
  python3 $H/bdc/auto.py $f $T/auto.mlir > /dev/null 2>&1 && (cd $H/bdc && python3 emit.py $T/auto.mlir --no-top -o $T/head.v > /dev/null 2>&1)
  eq=no; cmp -s <(tail -n +2 $T/head.v) <(tail -n +2 $O/off.v) && eq=yes
  echo -e "$t\t$eq" >> $OUT/head_vs_off.tsv; rm -rf $T
done
echo DONE >> $OUT/head_vs_off.tsv
[ -n "$1" ] && kill -CONT $1 && echo "$(date -u +%FT%TZ) resumed $1" >> $B/rtl/pauses.txt
