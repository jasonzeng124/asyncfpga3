#!/bin/bash
# meas_chain.sh TREE KERNEL BAND R1 R2 ... -- meas_run.sh on /tmp/bot/speed/rule/rounds/KERNEL/rN in order, each with the
# previous round's measurement as CA_INC_PREV.  Outputs $WD/runs/KERNEL_rN/.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc
T=$1; K=$2; B=$3; shift 3; prev=
export TMPDIR=$WD/tmp
for r in "$@"; do
  "$WD/keep/meas_run.sh" "$T" /tmp/bot/speed/rule/rounds/$K/$r "$B" "$WD/runs/${K}_$r" ${prev:+"$WD/runs/${K}_$prev"}
  echo "$(date -u +%H:%M:%S) $K $r $B done: $(cat $WD/runs/${K}_$r/time_$B.txt)"
  prev=$r
done
