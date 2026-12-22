#!/bin/bash
# fx_run.sh: fold64 s1 x4 d5 (gen_x7's rung; vvp and the generator: FAIL 6/10 | MISMATCH in batch(es) 5,7,8), META 0,
# GATE_TBATCH 62784 (gs_task's, from ship): stop (patched tree), full (patched tree), today (held chain only, base export).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/earlystop; X=/tmp/bot/tmp/earlystop/fx
V=$WD/wt/kernels/fold64/vec.hex
echo "$(date -u +%FT%TZ) start"
$WD/scripts/ours_run.sh $X/d5 fold64 $V $X/exp.txt $X/d5_stop 1 62784
$WD/scripts/ours_run.sh $X/d5 fold64 $V $X/exp.txt $X/d5_full 0 62784
TREE=/tmp/bot/tmp/earlystop/base $WD/scripts/ours_run2.sh $X/d5 fold64 /tmp/bot/tmp/earlystop/base/kernels/fold64/vec.hex $X/exp.txt $X/d5_today 0 62784
echo "$(date -u +%FT%TZ) end"
