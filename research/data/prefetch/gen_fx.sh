#!/bin/bash
# gen_fx.sh K FORM [base] -- one kernel's frontend output in one form, made in a scratch tree from HEAD's bdc + kernels with
# research/data/prefetch/fe_prefetch.patch applied and FE_PREFETCH=1 (bdc/fe_prefetch.py = frontend.sh step 4g): the
# pf_ab arm's fixtures (research/data/prefetch/README.md), as research/data/ifconv/gen_fx.sh makes if_ab's.
# Needs Dynamatic's build (DYN, default /tmp/bot/repo/dynamatic). The farm has none, so the arm's fixtures are made here,
# committed, and installed by pf_ab.sh.
# FORM: x2 (nothing set), u4 (FE_UNROLL_N=4), p8 (FE_PRED_K=8).
#   x2: compared with the committed research/data/prefetch/fixtures_x2/K/handshake_transformed.mlir (SAME / DIFFERS);
#       when that file does not exist yet (first run), the output is written there (NEW).
#   u4 / p8: kept in research/data/prefetch/fixtures_FORM/K/ only when its handshake differs from fixtures_x2/K's; else
#       "same-as-x2", and suite_x4.sh tries no such form.
# A third argument "base": the same form with the patch applied but FE_PREFETCH unset (the knob off), compared with the
#   control's fixture (validation: research/data/validation/fixtures/frontend[_FORM]/K; else cloud/fixtures/frontend[_FORM]/K;
#   absent = same-as-x2), so the arm differs from the control by step 4g alone and the knob-off path is the control.
K=$1; F=$2; B=${3:-}
R=$(cd "$(dirname "$0")/../../.." && pwd); X=$R/research/data/prefetch
DYN=$(readlink -f "${DYN:-/tmp/bot/repo/dynamatic}")
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; *) echo "$K $F BAD-FORM"; exit 1;; esac
W=${TMPDIR:-/tmp}/pfab_fx/${K}_$F$B
rm -rf "$W"; mkdir -p "$W"; git -C "$R" archive HEAD bdc kernels | tar -x -C "$W"; ln -s "$DYN" "$W/dynamatic"
cd "$W" || exit 1
git apply -p1 "$X/fe_prefetch.patch" || { echo "$K $F PATCH-FAILED"; exit 1; }
if [ "$B" = base ]; then env $E bash bdc/frontend.sh "$K" > log.txt 2>&1; rc=$?
else env $E FE_PREFETCH=1 bash bdc/frontend.sh "$K" > log.txt 2>&1; rc=$?; fi
C=build/frontend/$K/comp; H=$C/handshake_transformed.mlir
[ $rc = 0 ] && [ -s $H ] || { echo "$K $F$B FRONTEND-FAILED rc=$rc :: $(tail -1 log.txt | cut -c1-150)"; exit 0; }
u=$(grep -h 'fe_prefetch\|fe_unroll\|fe_predicate' log.txt | tail -3 | tr '\n' ' ' | cut -c1-300)
m="md5=$(md5sum < $H | cut -c1-8) loads=$(grep -c ' = load\[' $H) lsq=$(grep -c ' = lsq\[' $H)"
if [ "$B" = base ]; then
  V=$R/research/data/validation/fixtures; [ -d "$V/frontend/$K" ] || V=$R/cloud/fixtures
  CF=$V/frontend/$K/comp/handshake_transformed.mlir; [ $F = x2 ] || CF=$V/frontend_$F/$K/comp/handshake_transformed.mlir
  if [ -f "$CF" ]; then v=$(cmp -s $H "$CF" && echo SAME-as-control || echo DIFFERS-from-control)
  elif cmp -s $H "$V/frontend/$K/comp/handshake_transformed.mlir"; then v="same-as-x2 (control has no $F form: agrees)"
  else v="DIFFERS (control has no $F form, this one is not its x2)"; fi
  echo "$K $F base $m $v :: $u"; rm -rf "$W"; exit 0
fi
X2=$X/fixtures_x2/$K/handshake_transformed.mlir
if [ $F = x2 ]; then
  if [ ! -f $X2 ]; then
    mkdir -p "$X/fixtures_x2/$K"; for f in handshake_transformed.mlir clang.opt.ll prefetch.txt unroll.txt predicate.txt; do [ -f $C/$f ] && cp $C/$f "$X/fixtures_x2/$K/"; done
    echo "$K x2 $m NEW (written to fixtures_x2/$K) :: $u"
  else echo "$K x2 $m $(cmp -s $H $X2 && echo SAME-as-fixtures_x2 || echo DIFFERS-from-fixtures_x2) :: $u"; fi
  rm -rf "$W"; exit 0
fi
D=$X/fixtures_$F/$K; rm -rf "$D"
if cmp -s $H $X2; then echo "$K $F same-as-x2 $m :: $u"; rm -rf "$W"; exit 0; fi
mkdir -p "$D"; for f in handshake_transformed.mlir clang.opt.ll prefetch.txt unroll.txt predicate.txt; do [ -f $C/$f ] && cp $C/$f "$D/"; done
echo "$K $F KEPT $m :: $u"
rm -rf "$W"
