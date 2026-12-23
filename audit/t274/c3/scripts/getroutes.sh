#!/usr/bin/env bash
# getroutes.sh -- read-only rcache.py get (md5-checked against the entry manifest) of one entry per kernel into
# work/routes/<entry>/{hw,r}. Auditor helper c3 (T274).
set -uo pipefail
B=/tmp/bot/t274/c3; RS=$B/rs; W=$B/work/routes; mkdir -p $W
for e in "$@"; do
  n=${e%.rc}; [ -d $W/$n/hw ] && continue
  mkdir -p $W/$n
  python3 -I $RS/research/tools/rcache/rcache.py get "$n" "hw/=$W/$n/hw/" "r/=$W/$n/r/" > $W/$n/get.txt 2>&1 || echo "$n GET-FAIL $(head -1 $W/$n/get.txt)"
  echo "$n $(head -1 $W/$n/get.txt | cut -c1-100)"
done
