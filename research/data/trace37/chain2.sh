#!/bin/bash
# chain2.sh -- replaces chain.sh (stopped 10:04 after fill's rebuild landed: chain.sh traced fill only after twoloops'
# rebuild). Traces fill now; traces twoloops when its rebuild (still running, started by chain.sh) lands with sdf MATCH.
# Launched under taskset -c 12-14.
WD=$SHARED/helpers/trace37; FR=$WD/farm/results; KS=$WD/wt/kernels; SP=research/data/tripfuse
lg() { echo "$(date -u +%FT%TZ) $*" >> $WD/chain.log; }
landed() { grep -q " $1 s1 " $WD/rebuild.log 2>/dev/null; }
ok() { grep " $1 s1 " $WD/rebuild.log | tail -1 | grep -q " MATCH "; }
tr1() {  # tr1 K SPEC TASK VEC
  if ok $1; then lg "trace $1 start"; $WD/keep/trace_one.sh $2 $1 1 $FR/$3 $4 > $WD/tmp/tr_$1.out 2>&1; lg "trace $1 done: $(tail -1 $WD/trace.log)"
  else lg "NOT tracing $1: rebuild $(grep " $1 s1 " $WD/rebuild.log | tail -1 | cut -c1-100)"; fi; }
lg "chain2 start"
tr1 fill $SP/board_cutall/fill_s1.spec tfedge_cut1/16 $KS/fill/vec.hex &
until landed twoloops; do sleep 20; done; lg "rebuilt twoloops"
tr1 twoloops $SP/board_comp/twoloops_s1.spec tfedge_comp3/10 $KS/twoloops/vec.hex &
wait; lg "chain2 done"
