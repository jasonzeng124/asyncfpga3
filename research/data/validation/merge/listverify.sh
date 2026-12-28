#!/bin/bash
# listverify.sh LISTCHECK_OUT WT -- asserts on listcheck.sh's output (WT = the patched worktree, for its lists):
# run_suite.sh's default list is 83 with all 21 and all 59 of suite_full.txt; local_part finds 59 of 59 (a parse check: it
# cannot fail on a tree that has suite_full.txt); for each of the 21, suite_x4.sh sees exactly x2 + the forms
# research/data/validation/fixtures/genfx_forms.txt marks KEPT (u4 -> x4, p8 -> p8), and cloud/fixtures has its x2 fixture
# iff the validation has one (or HEAD's cloud/fixtures already had it). PASS / FAIL lines; exit 1 on any FAIL.
O=$1; WT=$2; bad=0
chk() { if [ "$2" = "$3" ]; then echo "PASS $1 ($2)"; else echo "FAIL $1: got '$2', want '$3'"; bad=1; fi; }
chk "run_suite default list" "$(grep -m1 '^kernels:' $O)" "kernels: 83; of the 21: 21; of suite_full.txt's 59: 59"
chk "local_part" "$(grep -m1 '^local_part finds' $O | cut -d' ' -f1-5)" "local_part finds 59 of 59"
n=0
for K in $(awk -F'\t' '$2 == "val" {print $1}' $WT/research/tools/headline38/suite_full.txt); do
  want="x2"; for f in u4:x4 p8:p8; do grep -q "^$K ${f%%:*} KEPT" $WT/research/data/validation/fixtures/genfx_forms.txt && want="$want ${f#*:}"; done
  fx=yes; [ -d $WT/research/data/validation/fixtures/frontend/$K ] || fx=$(git -C $WT cat-file -e HEAD:cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir 2>/dev/null && echo yes || echo no)
  got=$(grep -P "^$K\tval\t" $O | sed 's/.*forms=//'); gfx=$(grep -P "^$K\tval\t" $O | grep -o 'x2-fixture=[a-z]*' | cut -d= -f2)
  [ "$got" = "$want" ] && [ "$gfx" = "$fx" ] && n=$((n+1)) || { echo "FAIL $K: forms '$got' fixture $gfx, want '$want' fixture $fx"; bad=1; }
done
chk "the 21: forms = x2 + genfx_forms KEPT, x2 fixture where the validation has one" "$n" 21
exit $bad
