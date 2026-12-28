#!/bin/bash
# samecond_all.sh -- (emland helper) HEAD's bdc/samecond_check.py (gate a) on every final cf_mem_interface_marked.mlir of
# the three lanes (tools/fe1.sh outputs, 125 kernels x x2 / u4 / p8 / u8), plus the step-4h fallback count per lane
# (exitmerge.txt "refused after lowering") and the first-pass hits in the logs (samecond: lines). One summary line per lane.
T=/tmp/bot/tmp/emland/fe; C=/tmp/bot/repo/bdc/samecond_check.py
for L in base v1 v2; do
  n=0; cb=0; hit=0; unr=0
  for f in $T/$L/*/comp/cf_mem_interface_marked.mlir; do
    n=$((n+1)); cb=$((cb + $(grep -c 'cf\.cond_br' $f))); python3 $C $f > /dev/null; r=$?
    [ $r = 1 ] && { hit=$((hit+1)); echo "  HIT $f"; }; [ $r = 2 ] && { unr=$((unr+1)); echo "  UNREADABLE $f"; }
  done
  fb=$(grep -l 'refused after lowering' $T/$L/*/comp/exitmerge.txt 2>/dev/null | wc -l)
  lg=$(grep -l '^samecond:' $T/$L/*/log.txt 2>/dev/null | wc -l)
  echo "$L: $n files, $cb cf.cond_br, samecond hits $hit, unreadable $unr; 4h fallbacks (exitmerge.txt) $fb; logs with a samecond line $lg"
done
