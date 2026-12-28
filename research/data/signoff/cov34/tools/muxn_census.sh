#!/bin/bash
# for every v34c task with an rj/report_slow.txt.gz: kernel/seed/form, # bdc_muxn decode sites rule E read (rows "bdc_muxn"), # unread notes
cd /tmp/bot/repo
git ls-tree -r --name-only origin/claude/cluster -- results/ | grep -E '^results/v34c[^/]*/[0-9]+/rj/report_slow.txt.gz$' | while read f; do
  t=${f#results/}; t=${t%/rj/report_slow.txt.gz}
  id=$(git show origin/claude/cluster:results/$t/result.txt 2>/dev/null | grep -o -m1 'kernel=\S* seed=\S* form=\S*')
  st=$(git show origin/claude/cluster:results/$t/result.txt 2>/dev/null | grep -o -m1 '^status=\S*')
  r=$(git show origin/claude/cluster:$f | zcat 2>/dev/null)
  nm=$(echo "$r" | grep -c 'bdc_muxn')
  ns=$(echo "$r" | grep -o 'umux[0-9]*\.\$abc[^ /]*' | sort -u | wc -l)
  nu=$(echo "$r" | grep -c 'select decode is not')
  echo "$t $id $st muxn_lines=$nm decode_cells=$ns unread=$nu"
done
