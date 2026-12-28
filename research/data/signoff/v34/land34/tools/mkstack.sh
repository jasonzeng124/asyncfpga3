#!/usr/bin/env bash
# mkstack.sh [PARTS_FILE] [TREE] -- reset TREE (default wt_l34f) to the base (wt_l34h's HEAD) and apply every part of
# PARTS_FILE in order; writes out/stack_parts.txt (name, md5, path, files) and out/landing.patch (git diff of the stack at the
# base, restricted to the files the parts touch, so stray run outputs never enter it). A part given as an absolute path is
# read from there (parts not yet committed); a relative path is read from the base tree (its committed md5).
set -euo pipefail
L=/tmp/bot/tmp/l34; H=/tmp/bot/tmp/wt_l34h; P=${1:-$L/tools/parts.txt}; S=${2:-/tmp/bot/tmp/wt_l34f}
BASE=$(git -C $H rev-parse HEAD); echo $BASE > $L/out/BASE.txt
cd $S; git checkout -q --detach $BASE; git reset -q --hard $BASE
# new files of the previous stack are untracked after the reset: remove them (only those paths)
ALLF=$(grep -v '^#' $P | while read -r n p; do [ -n "$n" ] || continue; case $p in /*) f=$p;; *) f=$H/$p;; esac; grep -E '^\+\+\+ b/' "$f" | sed 's#^+++ b/##; s#\t.*##'; done | sort -u)
git clean -qf -- $ALLF
[ -z "$(git status --short --untracked-files=all -- $ALLF)" ] || { echo "TREE NOT CLEAN"; exit 4; }
: > $L/out/stack_parts.txt; : > $L/out/stack_files.txt
grep -v '^#' $P | while read -r n p; do
  [ -n "$n" ] || continue
  case $p in /*) f=$p;; *) f=$H/$p;; esac
  git apply --check "$f" || { echo "PART $n DOES NOT APPLY ($f)"; exit 3; }
  git apply "$f"
  fl=$(grep -E '^\+\+\+ b/' "$f" | sed 's#^+++ b/##; s#\t.*##' | tr '\n' ' ')
  echo "$n $(md5sum < "$f" | cut -c1-32) $p :: $fl" >> $L/out/stack_parts.txt; for x in $fl; do echo $x >> $L/out/stack_files.txt; done
done
F=$(sort -u $L/out/stack_files.txt)
git add -N -- $F; git diff $BASE -- $F > $L/out/landing.patch; git reset -q -- $F
# the landing patch must apply at the base and give exactly the stacked files
T=$(mktemp -d /tmp/bot/tmp/l34t/chk.XXXX); FO=$(for x in $F; do git -C $H cat-file -e $BASE:$x 2>/dev/null && echo $x; done; true); git -C $H archive $BASE -- $FO | tar -x -C $T
( cd $T && git init -q && git apply --check $L/out/landing.patch && git apply $L/out/landing.patch ) && for x in $F; do cmp -s $T/$x $S/$x || echo "LANDING PATCH MISMATCH $x"; done; rm -rf $T
echo "stack at $BASE in $S: $(wc -l < $L/out/stack_parts.txt) parts, $(echo $F | wc -w) files; landing.patch md5 $(md5sum < $L/out/landing.patch | cut -c1-32)"
for x in $F; do case $x in *.py) python3 -c "import sys; compile(open(sys.argv[1]).read(), sys.argv[1], 'exec')" "$x" || echo "COMPILE FAIL $x";; *.sh) bash -n "$x" || echo "BASH -n FAIL $x";; esac; done
echo "compile / bash -n done"; bash research/tools/static/rule_code.sh --detail $L/out/rule_code_stack_detail.txt $S | tee $L/out/rule_code_stack.txt
