#!/bin/bash
# chain2.sh -- after the fibcall rebuild lands: start the countnegative rebuild (one nextpnr lane) and trace fibcall;
# after countnegative's rebuild lands: trace its call 1 alone (vec/countnegative_c1.hex).
WD=$SHARED/helpers/valslow
until grep -q " fibcall s1 " $WD/rebuild.log; do sleep 15; done
nohup $WD/keep/rebuild.sh x2 countnegative 1 > $WD/tmp/rb_x2_countnegative_1.out 2>&1 &
$WD/keep/trace_one.sh u4 fibcall 1 $WD/farm/results/val_edge_b1/30 $WD/wt/kernels/fibcall/vec.hex
until grep -q " countnegative s1 " $WD/rebuild.log; do sleep 15; done
$WD/keep/trace_one.sh x2 countnegative 1 $WD/farm/results/val_edge_a1/11 $WD/vec/countnegative_c1.hex
