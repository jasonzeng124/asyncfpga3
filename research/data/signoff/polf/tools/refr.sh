#!/bin/bash
export TMPDIR=/tmp/bot/tmp/pf PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000
cd /tmp/bot/tmp/pf/refr
for lab in "$@"; do
  for c in slow fast; do
    taskset -c 20 python3 /tmp/bot/tmp/pf/bin/fdiag.py /tmp/bot/tmp/wt_pf $lab/xray.sdf $lab/routed.json $c $lab/w_$c --paths > $lab/f_$c.tsv 2> $lab/f_$c.err; echo "rc=$?" >> $lab/f_$c.err
    taskset -c 21 python3 /tmp/bot/tmp/pf/bin/frdiag.py /tmp/bot/tmp/wt_pf $lab/xray.sdf $lab/routed.json $c $lab/w_$c > $lab/r_$c.tsv 2> $lab/r_$c.err; echo "rc=$?" >> $lab/r_$c.err
  done
  echo "$(date -u +%T) $lab done"
done
