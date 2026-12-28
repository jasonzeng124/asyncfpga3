#!/bin/bash
# snap.sh: fetch origin/claude/cluster, re-tally the bar parts into keep/tally/ (a part whose status.txt says done and whose
# tally exists with a done-stamp is skipped), print counts and the cluster head
W=$SHARED/helpers/genbar; T=$W/tools; K=$W/keep/tally
cd /tmp/bot/tmp/genbar/wt || exit 1
git fetch -q origin claude/cluster 2>/dev/null
echo "cluster head $(git log -1 --format='%h %cI' origin/claude/cluster)  at $(date -u +%FT%TZ)"
for r in gensuite_a:89 gensuite_b:10 gensuite_c:38 gensuite_v:60 gensuite_x2a: gensuite_x2c: gensuite_x2r: gendyn_a1:d gendyn_a2:d gendyn_v:d; do
  n=${r%%:*}; c=${r#*:}; st=$(git show origin/claude/cluster:results/$n/status.txt 2>/dev/null | sed -n 's/^state *//p' | head -1)
  [ -s $K/$n.tsv ] && [ -f $K/.$n.done ] && continue
  if [ "$c" = d ]; then
    if git show origin/claude/cluster:results/$n/status.txt 2>/dev/null | grep -q '^tasks'; then $T/tally_dyn.sh $n > $K/$n.tsv.tmp 2>/dev/null && mv $K/$n.tsv.tmp $K/$n.tsv; else : > $K/$n.tsv; fi
  else $T/tally.sh $n $c > $K/$n.tsv.tmp 2>/dev/null && mv $K/$n.tsv.tmp $K/$n.tsv; fi
  case "$st" in done*) touch $K/.$n.done;; esac
done
for f in $K/*.tsv; do
  n=$(basename $f .tsv); st=$(git show origin/claude/cluster:results/$n/status.txt 2>/dev/null | sed -n 's/^state *//p' | head -1 | cut -c1-60)
  printf '%-13s %-45s %s\n' "$n" "${st:-?}" "$(awk -F'\t' '{print $3}' $f | sort | uniq -c | tr '\n' ' ' | tr -s ' ')"
done
