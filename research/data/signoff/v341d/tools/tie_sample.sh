#!/bin/bash
# tie_sample.sh -- the tie sample (tie_sample.txt): tie_run.py at SLOW with HEAD and HEAD + part1 on each route; resumable.
cd /tmp/bot/tmp/v341d
export TMPDIR=/tmp/bot/tmp/v341d/t PYTHONDONTWRITEBYTECODE=1 COLUMNS=1000 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1
O=/tmp/bot/tmp/v341d/tie; mkdir -p $O
while read -r key; do
  d=$O/$key; [ -f $d/done ] && continue; mkdir -p $d
  rc=$SHARED/rcache/$key.rc; x=/tmp/bot/tmp/v341d/tz/$key; rm -rf /tmp/bot/tmp/v341d/tz; mkdir -p $x
  ( cd $x && zstd -dc $rc | tar xf - --wildcards 'hw/*_routed.json' r/xray.sdf ) 2> $d/extract.err
  j=$(ls $x/hw/*_routed.json 2>/dev/null | grep -v untrimmed | head -1)
  for t in head tie; do
    /usr/bin/time -f "%e s %M KB" timeout 3600 nice -n 2 taskset -c 30,31 python3 keep_tools/tie_run.py /tmp/bot/tmp/v341d/tree_$t $x/r/xray.sdf $j slow $d/$t > $d/$t.out 2> $d/$t.err
    echo "rc=$?" >> $d/$t.err
  done
  python3 keep_tools/tie_cmp.py $d/head/result.json $d/tie/result.json > $d/cmp.txt 2>&1
  rm -rf $x; touch $d/done; echo "$(date -u +%T) $key $(head -1 $d/cmp.txt)"
done < tie_sample.txt
echo ALLDONE $(date -u +%T)
