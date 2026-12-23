#!/bin/bash
S=/tmp/bot/tmp/genfast
$S/scripts/genpy_ab.sh $S/prof/ds_ship $S/routes/ds_ship digitsum_bench_gen draw:10101 $S/genpy/ds_ship_d10101
$S/scripts/genpy_ab.sh $S/prof/horner_s2_u8 $S/routes/horner_s2_u8 horner_bench_gen draw:10101 $S/genpy/horner_d10101
$S/scripts/genpy_ab.sh $S/prof/ds_ship $S/routes/ds_ship digitsum_bench_gen draw:10102 $S/genpy/ds_ship_d10102
$S/scripts/genpy_ab.sh $S/prof/ds_ship $S/routes/ds_ship digitsum_bench_gen meas $S/genpy/ds_ship_meas
$S/scripts/genpy_ab.sh $S/prof/horner_s2_u8 $S/routes/horner_s2_u8 horner_bench_gen max $S/genpy/horner_max
