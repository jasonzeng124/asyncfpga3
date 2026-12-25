#!/usr/bin/env bash
# farm_search_ab.sh -- the flow's own prediction-vs-build pairs on the loop kernels' farm rows (v34c, x2 form), from
# each row's auto/log.txt: the search's base and predicted period ("search on ...: base B ... -> X ps"), the built search
# route's measured untrimmed P ("final it 1 untrimmed ... P=Y"), the shipped P (auto/result.txt, fetched by fetch_farm.sh), and the search verdict.
# Columns: kernel seed base predicted measured_untrimmed shipped_it shipped_P verdict
cd /tmp/bot/tmp/wt_s13d
echo -e "kernel\tseed\tbase_it0\tpredicted\tmeasured_it1_untrimmed\tshipped_it\tshipped_P\tverdict"
while read k form s t; do
  [ "$form" = x2 ] || continue
  L=$(git show origin/claude/cluster:results/$t/auto/log.txt 2>/dev/null)
  R=$(grep -m1 "^CLEAN it=" /tmp/bot/tmp/s13d/farm/${k}_$s/result.txt 2>/dev/null)
  so=$(echo "$L" | grep -m1 "^search on ")
  b=$(echo "$so" | sed -nE 's/.*: base ([0-9]+) ps.*/\1/p'); pr=$(echo "$so" | sed -nE 's/.*-> ([0-9]+) ps.*/\1/p')
  m=$(echo "$L" | grep -m1 "^final it 1 untrimmed" | sed -nE 's/.* P=([A-Z0-9]+).*/\1/p')
  si=$(echo "$R" | sed -nE 's/^CLEAN it=([0-9]+).*/\1/p'); sp=$(echo "$R" | sed -nE 's/.* P=([0-9]+).*/\1/p')
  v=$(echo "$L" | grep -E "^search: (.*ships|no clean|.*lower)" | tail -1 | cut -c1-110)
  echo -e "$k\t$s\t${b:-NA}\t${pr:-NA}\t${m:-NA}\t${si:-NA}\t${sp:-NA}\t${v:--}"
done < /tmp/bot/tmp/s13d/mine.txt
