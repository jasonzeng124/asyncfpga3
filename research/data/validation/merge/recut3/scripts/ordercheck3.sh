#!/bin/bash
# ordercheck3.sh REPO BASE KEEP -- suitejoin3.patch (KEEP) at BASE on scratch indexes (no checkout touched; REPO = any
# checkout of the repo, e.g. a helper worktree): (1) the kit's suitejoin2_after_x8.patch as is; (2) suitejoin3 applies;
# (3) on BASE + suitejoin3: the memo invariants (cache_v11 == cache_val == cache_if; cache_em, exitmerge/v2/cache_em and
# cache_pf start with cache_val, so no cache_pf re-make), every validation fixture (x2: the 6 MLIR files; u4 / p8: the
# handshake) has a byte-identical copy under cloud/fixtures, and so does each x8 form whose genfx_forms md5 differs from
# its x4's, while the others have none; v33's fingerprint 'fixture' lines all hold (emission lines: v33_check, run apart);
# (4) the files suitejoin3 changes against the kit patch (BASE + suitejoin2_after_x8 less its two failing files).
set -uo pipefail
R=$1; BASE=$2; K=$3; cd "$R" || exit 1
T=${TMPDIR:-/tmp}/ordercheck3.$$; mkdir -p $T; trap 'rm -rf $T' EXIT
M=research/data/validation/merge; V=research/data/validation; VAL=$V/autorw/cache_val.tsv
ap() { local I=$1; shift; GIT_INDEX_FILE=$I git apply --cached "$@" 2> $T/err; local rc=$?; grep -v 'whitespace\|^+$\|new blank\|squelched\|add whitespace' $T/err; return $rc; }
new() { rm -f $T/$1; GIT_INDEX_FILE=$T/$1 git read-tree $2; echo $T/$1; }
echo "== BASE $(git log -1 --format='%h %s' $BASE | cut -c1-70)"
echo "== (1) the kit's suitejoin2_after_x8.patch as is"
git show $BASE:$M/suitejoin2_after_x8.patch > $T/sj2x8.patch
I=$(new k $BASE); ap $I $T/sj2x8.patch && echo "applies" || echo "FAILS (as is)"
echo "== (2) suitejoin3.patch ($(md5sum < $K/suitejoin3.patch | cut -c1-8))"
I=$(new j $BASE); ap $I $K/suitejoin3.patch && echo "applies" || { echo "FAILS"; exit 1; }; TJ=$(GIT_INDEX_FILE=$I git write-tree)
s() { git show $TJ:$1 2>/dev/null; }
echo "== (3) invariants on BASE + suitejoin3 (tree $TJ)"
bad=0; chk() { if [ "$2" = ok ]; then echo "PASS $1"; else echo "FAIL $1: $2"; bad=1; fi; }
chk "cache_v11 == cache_val ($(s $VAL | wc -l) rows)" "$(cmp -s <(s research/data/autorw/cache_v11.tsv) <(s $VAL) && echo ok || echo differ)"
chk "cache_if == cache_val" "$(cmp -s <(s research/data/ifconv/cache_if.tsv) <(s $VAL) && echo ok || echo differ)"
for f in research/data/exitmerge/cache_em.tsv research/data/exitmerge/v2/cache_em.tsv research/data/prefetch/cache_pf.tsv; do
  chk "$f starts with cache_val" "$(cmp -s <(s $f | head -n $(s $VAL | wc -l)) <(s $VAL) && echo ok || echo no)"; done
n=0; miss=""
for p in $(git ls-tree -r --name-only $TJ $V/fixtures | grep -E '/frontend/[^/]+/comp/(cf|cf_consumed_pragmarkers|cf_mem_interface_marked|cf_transformed|handshake|handshake_transformed)\.mlir$|/frontend_(u4|p8)/[^/]+/comp/handshake_transformed\.mlir$'); do
  c=cloud/fixtures/${p#$V/fixtures/}; cmp -s <(s $p) <(s $c) && git cat-file -e $TJ:$c 2>/dev/null && n=$((n + 1)) || miss="$miss $c"; done
chk "x2 / u4 / p8 validation fixtures with a byte-identical cloud copy: $n" "$([ -z "$miss" ] && echo ok || echo "missing or differing:$miss")"
G=$(s $V/fixtures/genfx_forms.txt); x8=""; bad8=""
for k in $(git ls-tree --name-only $TJ $V/fixtures/frontend_u8/ | xargs -n1 basename); do
  m8=$(echo "$G" | grep "^$k u8 KEPT" | grep -o 'md5=[0-9a-f]*'); m4=$(echo "$G" | grep "^$k u4 KEPT" | grep -o 'md5=[0-9a-f]*')
  p=$V/fixtures/frontend_u8/$k/comp/handshake_transformed.mlir; c=cloud/fixtures/frontend_u8/$k/comp/handshake_transformed.mlir
  if [ -n "$m8" ] && [ "$m8" != "$m4" ]; then cmp -s <(s $p) <(s $c) && x8="$x8 $k" || bad8="$bad8 $k(missing)"
  else git cat-file -e $TJ:$c 2>/dev/null && bad8="$bad8 $k(x8=x4,copied)"; fi; done
chk "x8 copies exactly where x8 != x4:$x8" "$([ -z "$bad8" ] && echo ok || echo "$bad8")"
nf=0; badf=""
while IFS=$'\t' read -r kind p want why; do [ "$kind" = fixture ] || continue
  got=$(s $p | md5sum | cut -c1-8); git cat-file -e $TJ:$p 2>/dev/null || got=-
  [ "$got" = "$want" ] && nf=$((nf + 1)) || badf="$badf $p=$got(want $want)"; done < <(s research/data/v33/fingerprints.txt)
chk "v33 fingerprint fixture lines: $nf hold" "$([ -z "$badf" ] && echo ok || echo "$badf")"
echo "== (4) suitejoin3 against the kit patch (BASE + suitejoin2_after_x8 less cache_v11.tsv and headline38/README.md)"
I=$(new kx $BASE); ap $I --exclude=research/data/autorw/cache_v11.tsv --exclude=research/data/headline38/README.md $T/sj2x8.patch; TK=$(GIT_INDEX_FILE=$I git write-tree)
git diff --stat=160 $TK $TJ | sed 's/^/  /'
exit $bad
