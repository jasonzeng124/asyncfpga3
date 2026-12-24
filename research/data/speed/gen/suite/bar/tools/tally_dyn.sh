#!/bin/bash
# tally_dyn.sh REQ: per task status from origin/claude/cluster results/REQ/<t>/result.txt (dg_task.sh v2 fields)
R=$1
cd /tmp/bot/tmp/genbar/wt || exit 1
STS=$(git show origin/claude/cluster:results/$R/status.txt)
N=$(echo "$STS" | sed -n 's/^tasks *\([0-9]*\)-\([0-9]*\).*/\1 \2/p')
HAVE=$(git ls-tree --name-only origin/claude/cluster results/$R/ | sed 's#.*/##')
for t in $(seq $N); do
  st=$(echo "$STS" | awk -v t=$t '$1==t{print $2" "$4}')
  rl=""; echo "$HAVE" | grep -qx "$t" && rl=$(git show origin/claude/cluster:results/$R/$t/result.txt 2>/dev/null | grep -m1 '^status=')
  s=$(echo "$rl" | sed -n 's/^status=\([^ ]*\).*/\1/p')
  f() { echo "$rl" | tr ' ' '\n' | sed -n "s/^$1=//p" | head -1; }
  printf '%s\t%s\t%s\t%s s%s %s\tlevel=%s\trows=%s\trowset=%s\tedge=%s\tflip=%s\tvvp=%s\ttrace=%s\troute=%s\tgen=%s/%s\t%s\n' "$t" "$st" "${s:--}" "$(f kernel)" "$(f seed)" "$(f form)" "$(f level)" "$(f rows)" "$(f rowset)" "$(f edge)" "$(f flip)" "$(f vvp)" "$(f trace)" "$(f route)" "$(f gen)" "$(f gen_md5)" "$(f reason | cut -c1-200)"
done
