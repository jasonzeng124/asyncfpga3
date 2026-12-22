#!/bin/bash
# listverify2.sh LISTCHECK_OUT WT -- listverify.sh for listcheck2.sh's output, with the x8 form: WANT_U8=1 expects x8
# for each of the 21 whose genfx_forms.txt 'u8 KEPT' md5 differs from its 'u4 KEPT' md5 (fibcall, usqrt, crcu8), WANT_U8=0
# (default) expects none. Otherwise as listverify.sh, which asserts on listcheck.sh's output (WT = the patched worktree, for its lists):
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
  G=$WT/research/data/validation/fixtures/genfx_forms.txt; want="x2"
  grep -q "^$K u4 KEPT" $G && want="$want x4"
  m8=$(grep "^$K u8 KEPT" $G | grep -o 'md5=[0-9a-f]*'); m4=$(grep "^$K u4 KEPT" $G | grep -o 'md5=[0-9a-f]*')
  [ "${WANT_U8:-0}" = 1 ] && [ -n "$m8" ] && [ "$m8" != "$m4" ] && want="$want x8"
  grep -q "^$K p8 KEPT" $G && want="$want p8"
  fx=yes; [ -d $WT/research/data/validation/fixtures/frontend/$K ] || fx=$(git -C $WT cat-file -e HEAD:cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir 2>/dev/null && echo yes || echo no)
  got=$(grep -P "^$K\tval\t" $O | sed 's/.*forms=//'); gfx=$(grep -P "^$K\tval\t" $O | grep -o 'x2-fixture=[a-z]*' | cut -d= -f2)
  [ "$got" = "$want" ] && [ "$gfx" = "$fx" ] && n=$((n+1)) || { echo "FAIL $K: forms '$got' fixture $gfx, want '$want' fixture $fx"; bad=1; }
done
chk "the 21: forms = x2 + genfx_forms KEPT, x2 fixture where the validation has one" "$n" 21
exit $bad
