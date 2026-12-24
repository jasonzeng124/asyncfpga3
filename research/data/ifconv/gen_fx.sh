#!/bin/bash
# gen_fx.sh K FORM [base] -- one kernel's frontend output in one form, made in a scratch tree from HEAD's bdc + kernels with
# research/data/ifconv/ifconv.patch applied (bdc/fe_ifconv.py = frontend.sh step 4f): the if_ab arm's fixtures
# (research/data/ifconv/README.md "The A/B"), as research/data/validation/genfx.sh makes the flow's fixtures.
# Needs Dynamatic's build (DYN, default /tmp/bot/repo/dynamatic). The farm has none (cloud/setup-toolchain.sh: "Dynamatic
# is not built here"), so the arm's fixtures are made here, committed, and installed by if_ab.sh.
# FORM: x2 (nothing set), u4 (FE_UNROLL_N=4), p8 (FE_PRED_K=8).
#   x2: compared with the committed research/data/ifconv/fixtures_x2/K/handshake_transformed.mlir (SAME / DIFFERS).
#   u4 / p8: kept in research/data/ifconv/fixtures_FORM/K/ only when its handshake differs from fixtures_x2/K's (as
#   cloud/fixtures/frontend_u4 / _p8 hold only the kernels a form changes); else "same-as-x2", and suite_x4.sh tries no
#   such form.
# A third argument "base": the same form WITHOUT the patch, compared with the control's fixture (validation:
#   research/data/validation/fixtures/frontend[_FORM]/K; else cloud/fixtures/frontend[_FORM]/K; absent = same-as-x2), so
#   the arm differs from the control by step 4f alone. Nothing is written. Prints one line.
K=$1; F=$2; B=${3:-}
R=$(cd "$(dirname "$0")/../../.." && pwd); X=$R/research/data/ifconv
DYN=$(readlink -f "${DYN:-/tmp/bot/repo/dynamatic}")
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; *) echo "$K $F BAD-FORM"; exit 1;; esac
W=${TMPDIR:-/tmp}/ifab_fx/${K}_$F$B
rm -rf "$W"; mkdir -p "$W"; git -C "$R" archive HEAD bdc kernels | tar -x -C "$W"; ln -s "$DYN" "$W/dynamatic"
cd "$W" || exit 1
if [ "$B" != base ]; then git apply -p1 "$X/ifconv.patch" || { echo "$K $F PATCH-FAILED"; exit 1; }; fi
env $E bash bdc/frontend.sh "$K" > log.txt 2>&1; rc=$?
C=build/frontend/$K/comp; H=$C/handshake_transformed.mlir
[ $rc = 0 ] && [ -s $H ] || { echo "$K $F$B FRONTEND-FAILED rc=$rc :: $(tail -1 log.txt | cut -c1-150)"; exit 0; }
u=$(grep -h 'fe_ifconv\|fe_unroll\|fe_predicate' log.txt | tr '\n' ' ' | cut -c1-240)
m="md5=$(md5sum < $H | cut -c1-8) selects=$(grep -c ' = select ' $H)"
if [ "$B" = base ]; then
  V=$R/research/data/validation/fixtures; [ -d "$V/frontend/$K" ] || V=$R/cloud/fixtures
  CF=$V/frontend/$K/comp/handshake_transformed.mlir; [ $F = x2 ] || CF=$V/frontend_$F/$K/comp/handshake_transformed.mlir
  if [ -f "$CF" ]; then v=$(cmp -s $H "$CF" && echo SAME-as-control || echo DIFFERS-from-control)
  elif cmp -s $H "$V/frontend/$K/comp/handshake_transformed.mlir"; then v="same-as-x2 (control has no $F form: agrees)"
  else v="DIFFERS (control has no $F form, this one is not its x2)"; fi
  echo "$K $F base $m $v :: $u"; rm -rf "$W"; exit 0
fi
X2=$X/fixtures_x2/$K/handshake_transformed.mlir
if [ $F = x2 ]; then echo "$K x2 $m $(cmp -s $H $X2 && echo SAME-as-fixtures_x2 || echo DIFFERS-from-fixtures_x2) :: $u"; rm -rf "$W"; exit 0; fi
D=$X/fixtures_$F/$K; rm -rf "$D"
if cmp -s $H $X2; then echo "$K $F same-as-x2 $m :: $u"; rm -rf "$W"; exit 0; fi
mkdir -p "$D"; for f in handshake_transformed.mlir clang.opt.ll ifconv.txt unroll.txt predicate.txt; do [ -f $C/$f ] && cp $C/$f "$D/"; done
echo "$K $F KEPT lsq=$(grep -c lsq $H) $m :: $u"
rm -rf "$W"
