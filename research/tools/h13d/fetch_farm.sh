#!/usr/bin/env bash
# fetch_farm.sh -- per route of mine.txt (K FORM sS TASK): the farm's auto/search.txt, sizes_0.vh / sizes_1.vh and
# auto/result.txt, read with git show from origin/claude/cluster (never checked out), into /tmp/bot/tmp/s13d/farm/K_sS/
cd /tmp/bot/tmp/s13d
while read -r k f s t; do
  d=farm/${k}_$s; mkdir -p "$d"
  for x in search.txt sizes_0.vh sizes_1.vh result.txt; do
    git -C /tmp/bot/tmp/wt_s13d show "origin/claude/cluster:results/$t/auto/$x" > "$d/$x.tmp" 2>/dev/null && mv "$d/$x.tmp" "$d/$x"
  done
done < mine.txt
find farm -name '*.tmp' -delete
ls farm | wc -l
