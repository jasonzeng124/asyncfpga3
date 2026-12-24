#!/bin/bash
# tally.sh REQ [N]: per task status line summary from origin/claude/cluster results/REQ/<t>/result.txt
R=$1; N=${2:-}
cd /tmp/bot/tmp/genbar/wt || exit 1
STS=$(git show origin/claude/cluster:results/$R/status.txt 2>/dev/null)
[ -n "$N" ] || N=$(echo "$STS" | sed -n 's/^tasks *1-\([0-9]*\).*/\1/p')
for t in $(seq 1 $N); do
  st=$(echo "$STS" | awk -v t=$t '$1==t{print $2" "$4}')
  rl=$(git show origin/claude/cluster:results/$R/$t/result.txt 2>/dev/null | grep -m1 '^status=')
  tk=$(git show origin/claude/cluster:results/$R/$t/task.txt 2>/dev/null | head -1 | sed 's/^[^:]*: //' | awk '{print $1,$2,$3,$4,$5}')
  s=$(echo "$rl" | sed -n 's/^status=\([^ ]*\).*/\1/p')
  f() { echo "$rl" | tr ' ' '\n' | sed -n "s/^$1=//p" | head -1; }
  printf '%s\t%s\t%s\t%s\truns=%s\tskip=%s\trnc=%s\tedge=%s\ttr=%s\tgen=%s/%s\t%s\n' "$t" "$st" "${s:--}" "$tk" "$(f runs)" "$(f skipped)" "$(f rungs_nocheck)" "$(f edge_same)" "$(f traces)" "$(f gen)" "$(f gen_md5)" "$(f reason | cut -c1-160)"
done
