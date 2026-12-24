#!/bin/bash
# land_x8.sh [join] -- apply the x8 landing to the checkout in the CURRENT DIRECTORY (its root), as
# research/data/v32/README.md (research note 16:2x; section 7 item 7) and research/data/validation/merge/README.md "RE-CUT" say:
#   (no arg)  x8 alone:        u8_landing.patch; u8_brhash_ifconv.patch less cache_pf.tsv
#   join      after the join:  u8_landing.patch; u8_brhash_ifconv_after_join.patch (it has no cache_pf hunk)
# then re-base every memo that started with cache_val.tsv before the landing and that the patch does not rewrite, as
# the new cache_val.tsv + its own rows (the lines it had past the old cache_val.tsv, kept in order):
#   - research/data/prefetch/cache_pf.tsv (the research note: "re-make cache_pf.tsv the same way: the new cache_val.tsv plus
#     the prefetch row"),
#   - research/data/exitmerge/v2/cache_em.tsv (helper x8land, 2026-12-22: committed at 40346816c5, after the brhash addendum
#     was cut; em2_ab.sh checks that it starts with cache_val.tsv, as em_ab.sh / if_ab.sh / pf_ab.sh check theirs),
# and check that those the patch rewrites (exitmerge/cache_em.tsv, ifconv/cache_if.tsv) equal the same re-base. Then move
# research/data/v32/held_tools/assemble_full_v32.sh to research/tools/headline38/ (it resolves the repo root from its own
# path). Changes the working tree and the index; commits nothing. Stops at the first failure.
set -euo pipefail
L=research/data/v32/landing_u8
V=research/data/validation/autorw/cache_val.tsv; V11=research/data/autorw/cache_v11.tsv
[ -f $L/u8_landing.patch ] || { echo "run from the repo root"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "STOP: the checkout has uncommitted changes"; exit 1; }
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
# before: every memo (cache*.tsv) that starts with cache_val.tsv, and its own rows
n=$(wc -l < $V); : > $W/list
for f in $(git ls-files | grep -E '/cache[^/]*\.tsv$'); do
  [ $f = $V ] && continue
  head -n $n $f | cmp -s - $V || continue
  k=$(echo $f | tr / _); tail -n +$((n + 1)) $f > $W/$k; echo "$f $k" >> $W/list
  echo "before: $f starts with cache_val.tsv; own rows $(wc -l < $W/$k): $(cut -f2,6 $W/$k | tr '\t\n' ': ' )"
done
git apply --index $L/u8_landing.patch && echo "u8_landing.patch: applied"
if [ "${1:-}" = join ]; then
  git apply --index $L/u8_brhash_ifconv_after_join.patch && echo "u8_brhash_ifconv_after_join.patch: applied"
else
  git apply --index --exclude=research/data/prefetch/cache_pf.tsv $L/u8_brhash_ifconv.patch && echo "u8_brhash_ifconv.patch (less cache_pf.tsv): applied"
fi
touched=$(git diff --cached --name-only)
while read -r f k; do
  cat $V $W/$k > $W/new
  if echo "$touched" | grep -qx "$f"; then
    cmp -s $f $W/new && echo "after: $f (rewritten by the patch) = new cache_val.tsv + its own rows" \
      || { echo "STOP: $f as the patch leaves it is not the new cache_val.tsv + its own rows"; exit 1; }
  else
    cp $W/new $f && git add $f && echo "after: $f re-based: new cache_val.tsv ($(wc -l < $V) lines) + its $(wc -l < $W/$k) own row(s) = $(wc -l < $f) lines"
  fi
done < $W/list
git mv research/data/v32/held_tools/assemble_full_v32.sh research/tools/headline38/assemble_full_v32.sh
echo "moved: research/data/v32/held_tools/assemble_full_v32.sh -> research/tools/headline38/assemble_full_v32.sh"
head -n $(wc -l < $V11) $V | cmp -s - $V11 || { echo "INVARIANT BROKEN: cache_val.tsv does not start with cache_v11.tsv"; exit 1; }
cmp -s research/data/ifconv/cache_if.tsv $V || { echo "INVARIANT BROKEN: cache_if.tsv != cache_val.tsv"; exit 1; }
echo "memo invariants hold: cache_val starts with cache_v11; cache_if == cache_val; $(cut -d' ' -f1 $W/list | grep -v cache_if | xargs -n1 basename | tr '\n' ' ')start with cache_val"
echo "staged: $(git diff --cached --name-only | wc -l) files; tree $(git write-tree)"
