#!/bin/bash
# ds_run.sh TB: digitsum s4 x2 rungs made by gs_task.sh (ds/gs/h/RUNG): d3 (the reference's FIRST_FAIL, vvp "FAIL 6/18 |
# MISMATCH in batch(es) 2,3,7,..." = every failing batch has runs that disagree) and d2 (EDGE side, PASS), META 0, GATE_TBATCH
# = gs_task's (edge_task.sh's formula from ship); arms stop / full (patched tree) / today (held chain only, base export).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/earlystop; X=/tmp/bot/tmp/earlystop/ds; TB=$1
V=$WD/wt/kernels/digitsum/vec.hex; VB=/tmp/bot/tmp/earlystop/base/kernels/digitsum/vec.hex
echo "$(date -u +%FT%TZ) start TB=$TB"
for r in d3 d2; do
  $WD/scripts/ours_run.sh $X/gs/h/$r digitsum $V $X/gs/exp.txt $X/${r}_stop 1 $TB
  $WD/scripts/ours_run.sh $X/gs/h/$r digitsum $V $X/gs/exp.txt $X/${r}_full 0 $TB
  TREE=/tmp/bot/tmp/earlystop/base $WD/scripts/ours_run2.sh $X/gs/h/$r digitsum $VB $X/gs/exp.txt $X/${r}_today 0 $TB
done
$WD/scripts/ours_run.sh $X/gs/h/d3 digitsum $V $X/gs/exp.txt $X/d3_stop2 1 $TB   # the stopped run again: reproducible?
echo "$(date -u +%FT%TZ) end"
