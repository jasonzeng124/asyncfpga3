#!/bin/bash
cd /tmp/bot/tmp/v341d
export TMPDIR=/tmp/bot/tmp/v341d/t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000
for c in slow fast; do
  taskset -c 30,31 python3 keep_tools/v341d_census.py /tmp/bot/tmp/wt_v341d neg_fr/xray.sdf neg_fr/routed.json $c /tmp/bot/tmp/v341d/neg_fr/w_$c > neg_fr/cz_$c.tsv 2> neg_fr/cz_$c.err
  echo "$c rc=$?"
  taskset -c 30,31 python3 keep_tools/v341d_census.py /tmp/bot/tmp/wt_v341d if3r1/xray.sdf if3r1/routed.json $c /tmp/bot/tmp/v341d/cz_test_$c > cz_test_$c.tsv 2> cz_test_$c.err
  echo "$c base rc=$?"
done
echo NEGFR_DONE
