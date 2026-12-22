#!/bin/bash
# qr_matrix.sh: quadrec s4 x8 (local edge /tmp/bot/edge/quadrec_s4, npnr_a18) rungs d6 (PASS on vvp), d7, d8 (vvp: batches 1, 2
# HANG, killed at the task's 24 h limit), each judged twice as edge_task.sh judges (meas, GATE_TBATCH 36384 = the task's TB):
# STOP=1 (earlystop) and STOP=0 (the full run), META 0.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/earlystop; X=/tmp/bot/tmp/earlystop/qr
V=$WD/wt/kernels/quadrec/vec.hex
$WD/scripts/ours_run.sh $X/d7 quadrec $V $X/exp.txt $X/d7_full 0 36384
for r in d6 d8; do for s in 1 0; do n=stop; [ $s = 0 ] && n=full
  $WD/scripts/ours_run.sh $X/$r quadrec $V $X/exp.txt $X/${r}_$n $s 36384; done; done
