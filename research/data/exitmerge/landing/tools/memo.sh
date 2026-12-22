#!/bin/bash
# memo.sh WT "VALROWS" -- (emland helper) the landing's memo rows "none - - exitmerge" (no proved rewrite: the fixture as it
# is, as ifconv's landing did) and the re-based caches, in worktree WT:
#  cache_v11.tsv: + binary_search's new handshake (a suite kernel);
#  cache_val.tsv: the same row right after cache_v11's rows (cache_val starts with cache_v11), + VALROWS appended
#    ("K:md5 ..." for the validation kernels the variant changes);
#  cache_if.tsv := cache_val.tsv (ordercheck.sh: cache_if == cache_val);
#  exitmerge/cache_em.tsv, exitmerge/v2/cache_em.tsv, prefetch/cache_pf.tsv := the new cache_val.tsv + each file's own
#    rows past the old cache_val whose md5 the new one does not hold (em_ab.sh / em2_ab.sh / pf_ab.sh: "starts with").
set -eu
R=$1; VALROWS=$2; cd $R
V11=research/data/autorw/cache_v11.tsv; VAL=research/data/validation/autorw/cache_val.tsv
row() { printf '%s\t%s\tnone\t-\t-\texitmerge\n' "$2" "$1"; }
n11=$(wc -l < $V11); nval=$(wc -l < $VAL); head -n $n11 $VAL | cmp -s - $V11 || { echo "cache_val does not start with cache_v11"; exit 1; }
cp $VAL /tmp/bot/tmp/emland/val_old.tsv
BS=$(row binary_search 8bd857b7467762729ae80001e21bfb48)
echo "$BS" >> $V11
{ cat $V11; tail -n +$((n11 + 1)) /tmp/bot/tmp/emland/val_old.tsv; for kv in $VALROWS; do row ${kv%%:*} ${kv#*:}; done; } > $VAL.new; mv $VAL.new $VAL
cp $VAL research/data/ifconv/cache_if.tsv
for f in research/data/exitmerge/cache_em.tsv research/data/exitmerge/v2/cache_em.tsv research/data/prefetch/cache_pf.tsv; do
  head -n $nval $f | cmp -s - /tmp/bot/tmp/emland/val_old.tsv || { echo "$f did not start with cache_val"; exit 1; }
  { cat $VAL; tail -n +$((nval + 1)) $f | while IFS= read -r l; do grep -q "^${l%%	*}	" $VAL || echo "$l"; done; } > $f.new; mv $f.new $f
  echo "$f: $(wc -l < $f) lines"
done
echo "cache_v11 $(wc -l < $V11), cache_val $(wc -l < $VAL), cache_if $(wc -l < research/data/ifconv/cache_if.tsv)"
