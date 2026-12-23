#!/bin/bash
# wait for e2e.sh to finish, then profile one draw on digitsum s4 (ship) and horner s2 u8 (old tree: the generator's
# python is the same in both trees except gen_sim.py's extra files)
while pgrep -u $(id -u) -f 'scripts/e2e[.]sh' > /dev/null; do sleep 10; done
S=/tmp/bot/tmp/genfast
$S/scripts/prof_draw.sh $S/wt $S/routes/ds_ship digitsum_bench_gen $S/prof/ds_ship $S/profd/ds_ship_10101 10101
$S/scripts/prof_draw.sh $S/wt $S/routes/horner_s2_u8 horner_bench_gen $S/prof/horner_s2_u8 $S/profd/horner_10101 10101
