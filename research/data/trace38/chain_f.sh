#!/bin/bash
# chain_f.sh -- (replaces chain38.sh's last part) trace fold64 when its rebuild lands with sdf MATCH; post38.sh analyses it.
WD=$SHARED/helpers/trace38; cd $WD/wt
until grep -q " fold64 s1 " $WD/rebuild.log 2>/dev/null; do sleep 60; done
if grep " fold64 s1 " $WD/rebuild.log | tail -1 | grep -q " MATCH "; then
  echo "$(date -u +%FT%TZ) trace fold64 start" >> $WD/chain.log
  $WD/keep/trace_one.sh research/data/tripfuse/board_comp/fold64_s1.spec fold64 1 $WD/farm/local/fold64_s1 $WD/wt/kernels/fold64/vec.hex > $WD/tmp/tr_fold64.out 2>&1
  echo "$(date -u +%FT%TZ) trace fold64 done: $(tail -1 $WD/trace.log)" >> $WD/chain.log
else echo "$(date -u +%FT%TZ) NOT tracing fold64: $(grep ' fold64 s1 ' $WD/rebuild.log | tail -1 | cut -c1-100)" >> $WD/chain.log; fi
