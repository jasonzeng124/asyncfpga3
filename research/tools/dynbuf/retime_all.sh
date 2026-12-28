#!/usr/bin/env bash
# retime_all.sh -- retime.sh over every finished route without gls/retime.tsv, until runs/STOP_RT (rescans every 60 s)
RU=/tmp/bot/tmp/dynbuf/runs
while [ ! -e $RU/STOP_RT ]; do
  n=0
  for r in $(ls $RU/*/*/route/s*/row.tsv 2>/dev/null); do
    d=$(dirname $r); [ -s $d/gls/retime.tsv ] && continue; [ -s $d/route/dynsil_top_routed.json.xz ] || continue
    echo "$(date -u +%T) $d $(bash $RU/retime.sh $d 2>&1 | tail -1)"; n=$((n+1))
  done
  [ $n = 0 ] && sleep 60
done
