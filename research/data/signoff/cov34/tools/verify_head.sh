#!/usr/bin/env bash
# verify_head.sh NAME:PART/TASK ... -- cov34's head rejudge (rj/NAME_head) against the farm task's rj/ files, byte for byte
# (result.txt: every field but code_head / wall_s).  One line per route.
W=/tmp/bot/tmp/wt_cov34
for a in "$@"; do n=${a%%:*}; t=${a#*:}; O=/tmp/bot/tmp/cov34/rj/${n}_head; s=""
  [ -f $O/result.txt ] || { echo "$n $t: no head result"; continue; }
  for f in gating.tsv verdict_slow.tsv verdict_fast.tsv negative_slow.tsv negative_fast.tsv race.txt racek.txt; do
    if git -C $W show origin/claude/cluster:results/$t/rj/$f > /tmp/bot/tmp/cov34_t/vh.$$ 2>/dev/null; then
      cmp -s /tmp/bot/tmp/cov34_t/vh.$$ $O/$f && s="$s $f=" || s="$s $f:DIFF"; else s="$s $f:nofarm"; fi; done
  d=$(diff <(git -C $W show origin/claude/cluster:results/$t/rj/result.txt | tr ' ' '\n' | grep -vE '^(code_head|wall_s)=') \
           <(tr ' ' '\n' < $O/result.txt | grep -vE '^(code_head|wall_s)=') > /dev/null && echo "result=" || echo "result:DIFF")
  echo "$n $t:$s $d"
done; rm -f /tmp/bot/tmp/cov34_t/vh.$$
