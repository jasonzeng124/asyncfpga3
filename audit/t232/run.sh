#!/usr/bin/env bash
# T232: formal A87 / A93's branchloop s2 (v14_2a): own rebuild from the farm save, own GLS at the measured band with the
# steer monitor, own C oracle -- ucond_br16's simulated margin against formal's screen (+246 / kappa_lo 0.120) and its
# unproved Lean bound (-41 ps at kappa 1/20), and B's adversary's failure at kappa 0.15.
set -u
A=/tmp/bot/repo/audit; C=a5eca2de85; NAME=v142a_branchloop_s2; K=branchloop
bash $A/t205/build.sh $NAME $C /tmp/bot/specs_v14_2a/branchloop_s2.spec > /dev/null 2>&1
grep -E '^sdf|^fasm|^ff' $A/t205/$NAME.log | sed 's/untrimmed fasm [0-9a-f]*//' > $A/t232/rebuild.txt
W=/tmp/bot/wt-t205-$C; V=$W/kernels/$K/vec.hex; [ -f $V ] || V=$W/research/data/suite/vec/$K.hex
VECO=$V bash $A/t205/one.sh $NAME $K meas band > /dev/null 2>&1
echo DONE > $A/t232/done
