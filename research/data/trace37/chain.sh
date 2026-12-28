#!/bin/bash
# chain.sh -- run order (launched under taskset -c 12-14, so every child stays on the 3-core cap): when the loop_path
# rebuild lands, start twoloops' and trace loop_path; when binary_search's lands, start fill's and trace binary_search;
# then trace twoloops and fill as theirs land. A kernel is traced only when its rebuild's sdf MATCHes the spec's.
WD=$SHARED/helpers/trace37; FR=$WD/farm/results; KS=$WD/wt/kernels; SV=$WD/wt/research/data/suite/vec
SP=research/data/tripfuse
lg() { echo "$(date -u +%FT%TZ) $*" >> $WD/chain.log; }
landed() { grep -q " $1 s1 " $WD/rebuild.log 2>/dev/null; }
ok() { grep " $1 s1 " $WD/rebuild.log | tail -1 | grep -q " MATCH "; }
tr1() {  # tr1 K SPEC TASK VEC
  if ok $1; then lg "trace $1 start"; $WD/keep/trace_one.sh $2 $1 1 $FR/$3 $4 > $WD/tmp/tr_$1.out 2>&1; lg "trace $1 done: $(tail -1 $WD/trace.log)"
  else lg "NOT tracing $1: rebuild $(grep " $1 s1 " $WD/rebuild.log | tail -1 | cut -c1-100)"; fi; }
lg "chain start"
until landed loop_path; do sleep 20; done; lg "rebuilt loop_path"
$WD/keep/rebuild.sh $SP/board_comp/twoloops_s1.spec twoloops 1 & TW=$!
tr1 loop_path $SP/board_cutall/loop_path_s1.spec tfedge_cut1/51 $SV/loop_path.hex &
until landed binary_search; do sleep 20; done; lg "rebuilt binary_search"
$WD/keep/rebuild.sh $SP/board_cutall/fill_s1.spec fill 1 & FI=$!
tr1 binary_search $SP/board_cutall/binary_search_s1.spec tfedge_cut1/1 $SV/binary_search.hex &
wait $TW; lg "rebuilt twoloops"
tr1 twoloops $SP/board_comp/twoloops_s1.spec tfedge_comp3/10 $KS/twoloops/vec.hex &
wait $FI; lg "rebuilt fill"
tr1 fill $SP/board_cutall/fill_s1.spec tfedge_cut1/16 $KS/fill/vec.hex &
wait; lg "chain done"
