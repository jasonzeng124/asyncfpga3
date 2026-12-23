#!/usr/bin/env bash
B=/tmp/bot/t273/b2; cd $B
for x in 'crash_base|{"crash_base": true}' 'gaps_none|{"gaps_none": true}' 'rc_tighten2|{"rc": {"tighten_rc": 2}}' 'nan_margin|{"cons": [{"key": "A bridge_i.udut.uplantNaN", "rule": "A", "margin": NaN}]}'; do
  t=${x%%|*}; export PLANT="${x#*|}"
  scripts/run_pair.sh lfsr_s1 $B/trees/plant plant_$t B > logs/plant_${t}_B.log 2>&1 &
  scripts/run_pair.sh lfsr_s1 $B/trees/plant plant_$t SZ > logs/plant_${t}_SZ.log 2>&1
  wait
done
echo done > logs/plant_fail.done
