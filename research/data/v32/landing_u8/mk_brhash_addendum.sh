#!/bin/bash
# mk_brhash_addendum.sh TREE FIXTURE OUT.patch -- the ifconv x u8m addendum (research/data/v32/README.md section 0): in TREE (a
# checkout with BOTH ifconv's landing and u8_landing.patch applied, staged), add brhash's x8 form (FIXTURE = the x8 output of
# ifconv's frontend, FE_UNROLL_N=8; 834c28a5) as cloud/fixtures/frontend_u8/brhash, and its memo row "none ... ifconv+unroll8"
# with the memo invariants the A/B bodies check kept: cache_val.tsv = cache_v11.tsv + the validation rows (the row inserted
# after cache_v11's part), cache_em.tsv / cache_pf.tsv start with cache_val.tsv, cache_if.tsv = cache_val.tsv. cache_pf.tsv
# is re-based from HEAD's (ifconv's landing, cut before prefetch was committed, leaves it behind). Writes the staged diff
# against TREE's index before the call to OUT.patch.
set -eu
T=$1 FX=$2 OUT=$3
cd "$T"
BASE=$(git write-tree)
m=$(md5sum < "$FX" | cut -d' ' -f1)
[ "${m:0:8}" = 834c28a5 ] || { echo "fixture $m is not ifconv's brhash x8 (834c28a5)"; exit 1; }
mkdir -p cloud/fixtures/frontend_u8/brhash/comp && cp "$FX" cloud/fixtures/frontend_u8/brhash/comp/handshake_transformed.mlir
ROW=$(printf '%s\tbrhash\tnone\t-\t-\tifconv+unroll8' "$m")
V11=research/data/autorw/cache_v11.tsv VAL=research/data/validation/autorw/cache_val.tsv
grep -q "^$m" $V11 && { echo "row already in $V11"; exit 1; }
n=$(wc -l < $V11)
head -n $n $VAL | cmp -s - $V11 || { echo "cache_val.tsv does not start with cache_v11.tsv before the edit"; exit 1; }
echo "$ROW" >> $V11
for c in $VAL research/data/exitmerge/cache_em.tsv; do
  { head -n $n $c; echo "$ROW"; tail -n +$((n + 1)) $c; } > $c.new && mv $c.new $c
done
cp $VAL research/data/ifconv/cache_if.tsv
# cache_pf.tsv (prefetch, committed at c19292fa1c, after ifconv's landing was cut at ac009be209; the landing, 72f125bf83, left
# it behind): re-based here as the ifconv landing re-based cache_em.tsv: the new cache_val.tsv + cache_pf's own rows
# (its own rows = its lines that are not in the new cache_val.tsv, in order; each must be a "prefetch" row, and every other
# line of it must be in the new cache_val.tsv)
PF=research/data/prefetch/cache_pf.tsv
if [ -f $PF ]; then
  python3 - $VAL $PF <<'PY2' || exit 1
import sys
val, pf = sys.argv[1:3]
V = open(val).read().splitlines(); P = open(pf).read().splitlines(); vs = set(V)
own = [l for l in P if l not in vs]
bad = [l for l in own if not l.rstrip().endswith("prefetch")]
if bad:
    sys.exit("cache_pf.tsv: %d line(s) neither in cache_val.tsv nor prefetch rows: %s" % (len(bad), bad[0][:80]))
open(pf, "w").write("\n".join(V + own) + "\n")
print("cache_pf.tsv re-based: cache_val.tsv (%d lines) + its %d own prefetch row(s)" % (len(V), len(own)))
PY2
fi
# the invariants after
head -n $(wc -l < $V11) $VAL | cmp -s - $V11 || { echo "INVARIANT: cache_val does not start with cache_v11"; exit 1; }
for c in research/data/exitmerge/cache_em.tsv research/data/prefetch/cache_pf.tsv research/data/ifconv/cache_if.tsv; do
  [ -f $c ] || continue
  head -n $(wc -l < $VAL) $c | cmp -s - $VAL && echo "$c starts with cache_val.tsv" || echo "WARNING: $c does not start with cache_val.tsv (it did not before this edit either: see the README)"
done
git add -A cloud/fixtures/frontend_u8/brhash $V11 $VAL research/data/exitmerge/cache_em.tsv research/data/prefetch/cache_pf.tsv research/data/ifconv/cache_if.tsv
git diff --cached $BASE > "$OUT"
echo "wrote $OUT ($(grep -c '^diff' "$OUT") files, md5 $(md5sum < "$OUT" | cut -c1-8))"
