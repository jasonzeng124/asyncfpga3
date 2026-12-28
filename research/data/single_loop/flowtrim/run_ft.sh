#!/bin/bash
# two chains of (flow trim step, then the measured-band GLS of the trimmed route): s1 then s3, s2 then s4
F=/tmp/bot/wt_slc/research/tools/single_loop; cd /tmp/bot/runs/slc; mkdir -p ft
one() { local s=$1
  taskset -c 86-89,92-95 $F/flowtrim.sh $s > ft/flowtrim_s$s.out 2>&1
  rm -f hw/s${s}_trim; ln -s /tmp/bot/runs/slc/ft/hw/sl_collatz_${s}_0 hw/s${s}_trim
  [ -f ft/auto/sl_collatz_${s}/it_0.txt ] && taskset -c 86-89,92-95 $F/gls.sh s${s}_trim > gls_s${s}_trim.out 2>&1; }
( one 1; one 3 ) & sleep 30; ( one 2; one 4 ) & wait; date -u > ft.done
