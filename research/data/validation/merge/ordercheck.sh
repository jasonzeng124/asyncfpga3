#!/bin/bash
# ordercheck.sh REPO BASE KEEP -- the validation join (KEEP/suitejoin2.patch) and the x8 landing (research/data/v32/landing_u8:
# u8_landing.patch, then u8_brhash_ifconv.patch with --exclude=research/data/prefetch/cache_pf.tsv, then cache_pf.tsv re-made
# as the research note in research/data/v32/README.md says: the new cache_val.tsv plus its one "prefetch" row), in both
# orders, on scratch indexes (no checkout touched). Writes the two variant patches when MAKE=1, then checks:
#   A  = BASE + join + x8 (u8_brhash_ifconv_after_join.patch in place of u8_brhash_ifconv.patch)
#   B  = BASE + x8 + suitejoin2_after_x8.patch
#   A == B (tree id), and on it: cache_v11 == cache_val, cache_if == cache_val, cache_em / cache_pf start with cache_val.
set -uo pipefail
R=$1; BASE=$2; K=$3; cd "$R" || exit 1
T=${TMPDIR:-/tmp}/ordercheck.$$; mkdir -p $T; trap 'rm -rf $T' EXIT
U1=research/data/v32/landing_u8/u8_landing.patch; U2=research/data/v32/landing_u8/u8_brhash_ifconv.patch
V11=research/data/autorw/cache_v11.tsv; VAL=research/data/validation/autorw/cache_val.tsv; PF=research/data/prefetch/cache_pf.tsv
ap() { local I=$1; shift; GIT_INDEX_FILE=$I git apply --cached "$@" 2> $T/err; local rc=$?; grep -v 'whitespace\|^+$\|new blank\|squelched\|add whitespace' $T/err; return $rc; }
blob() { GIT_INDEX_FILE=$1 git show ":$2"; }
setf() { local I=$1 p=$2 f=$3 h; h=$(git hash-object -w "$f"); GIT_INDEX_FILE=$I git update-index --cacheinfo 100644,$h,$p; }
remake_pf() {   # cache_pf.tsv := cache_val.tsv + the prefetch row(s) of BASE's cache_pf.tsv (those past BASE's cache_val)
  local I=$1; blob $I $VAL > $T/pf; git show $BASE:$PF | tail -n +$(( $(git show $BASE:$VAL | wc -l) + 1 )) >> $T/pf; setf $I $PF $T/pf; }
new() { rm -f $T/$1; GIT_INDEX_FILE=$T/$1 git read-tree $2; echo $T/$1; }
echo "== as-is patches"
I=$(new a0 $BASE); ap $I $K/suitejoin2.patch && echo "join: ok" ; ap $I $U1 && echo "then u8_landing: ok"; ap $I --exclude=$PF $U2 && echo "then u8_brhash_ifconv: ok" || echo "then u8_brhash_ifconv: FAILS (as is)"
I=$(new b0 $BASE); ap $I $U1 && echo "u8_landing: ok"; ap $I --exclude=$PF $U2 && echo "then u8_brhash_ifconv: ok"; ap $I $K/suitejoin2.patch && echo "then join: ok" || echo "then join: FAILS (as is)"
if [ "${MAKE:-0}" = 1 ]; then
  # suitejoin2_after_x8.patch: from BASE + x8 to BASE + x8 + join (join less its cache_v11 hunk; cache_v11 := cache_val)
  I=$(new x8 $BASE); ap $I $U1; ap $I --exclude=$PF $U2; remake_pf $I; X8=$(GIT_INDEX_FILE=$I git write-tree)
  ap $I --exclude=$V11 $K/suitejoin2.patch || exit 1; blob $I $VAL > $T/v; setf $I $V11 $T/v; J=$(GIT_INDEX_FILE=$I git write-tree)
  git diff $X8 $J > $K/suitejoin2_after_x8.patch
  # u8_brhash_ifconv_after_join.patch: from BASE + join + u8_landing to + u8_brhash_ifconv (less cache_pf: still re-made by
  # hand, as the research note says; cache_v11 := the new cache_val)
  I=$(new j8 $BASE); ap $I $K/suitejoin2.patch; ap $I $U1; J1=$(GIT_INDEX_FILE=$I git write-tree)
  ap $I --exclude=$PF --exclude=$V11 $U2 || exit 1; blob $I $VAL > $T/v; setf $I $V11 $T/v; J2=$(GIT_INDEX_FILE=$I git write-tree)
  git diff $J1 $J2 > $K/u8_brhash_ifconv_after_join.patch
fi
echo "== variants"
I=$(new A $BASE); ap $I $K/suitejoin2.patch && ap $I $U1 && ap $I --exclude=$PF $K/u8_brhash_ifconv_after_join.patch && echo "A: join, u8_landing, u8_brhash_ifconv_after_join: ok" || echo "A: FAILS"
remake_pf $I; TA=$(GIT_INDEX_FILE=$I git write-tree)
I=$(new B $BASE); ap $I $U1 && ap $I --exclude=$PF $U2 && echo "B: u8_landing, u8_brhash_ifconv (less cache_pf): ok" || echo "B: x8 FAILS"
remake_pf $I; ap $I $K/suitejoin2_after_x8.patch && echo "B: then suitejoin2_after_x8: ok" || echo "B: join FAILS"; TB=$(GIT_INDEX_FILE=$I git write-tree)
echo "tree A $TA"; echo "tree B $TB"; [ "$TA" = "$TB" ] && echo "A == B: SAME final tree" || { echo "A != B:"; git diff --stat $TA $TB | tail -5; }
for t in A:$TA B:$TB; do
  tr=${t#*:}; s() { git show $tr:$1; }
  ok=1
  cmp -s <(s $V11) <(s $VAL) || { echo "${t%%:*}: cache_v11 != cache_val"; ok=0; }
  cmp -s <(s research/data/ifconv/cache_if.tsv) <(s $VAL) || { echo "${t%%:*}: cache_if != cache_val"; ok=0; }
  for f in research/data/exitmerge/cache_em.tsv $PF; do cmp -s <(s $f | head -n $(s $VAL | wc -l)) <(s $VAL) || { echo "${t%%:*}: $f does not start with cache_val"; ok=0; }; done
  echo "${t%%:*}: memo invariants $([ $ok = 1 ] && echo hold || echo BROKEN); cache_v11 $(s $V11 | wc -l) rows, brhash x8 row: $(s $V11 | grep -c '^834c28a5')," \
       "u8 loop: $(s research/tools/suite/suite_x4.sh | grep -c 'for f in u4:x4 u8:x8 p8:p8'), frontend_p8/xbingcd: $(s cloud/fixtures/frontend_p8/xbingcd/comp/handshake_transformed.mlir | md5sum | cut -c1-8)," \
       "frontend_u8/brhash: $(s cloud/fixtures/frontend_u8/brhash/comp/handshake_transformed.mlir | md5sum | cut -c1-8)"
done
echo "A_TREE=$TA"
