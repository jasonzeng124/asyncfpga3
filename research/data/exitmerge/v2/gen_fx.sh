#!/bin/bash
# v2/gen_fx.sh K FORM [base] -- (exitwide helper 2026-12-22: research/data/exitmerge/gen_fx.sh with the patch and the fixture
# dir of v2; nothing else changed) one kernel's frontend output in one form, made in a scratch tree from HEAD's bdc + kernels
# with research/data/exitmerge/v2/fe_exitmerge_v2.patch applied (bdc/fe_exitmerge.py v2 = frontend.sh step 4h) and
# FE_EXITMERGE=1: the em2_ab arm's fixtures (research/data/exitmerge/v2/README.md), as research/data/ifconv/gen_fx.sh makes ifconv's.
# Needs Dynamatic's build (DYN, default /tmp/bot/repo/dynamatic). The farm has none (cloud/setup-toolchain.sh), so the
# arm's fixtures are made here, committed, and installed by em_ab.sh.
# FORM: x2 (nothing else set), u4 (FE_UNROLL_N=4), p8 (FE_PRED_K=8).
#   x2: compared with the committed research/data/exitmerge/v2/fixtures_x2/K/handshake_transformed.mlir (SAME / DIFFERS).
#   u4 / p8: kept in research/data/exitmerge/v2/fixtures_FORM/K/ only when its handshake differs from fixtures_x2/K's (as
#   cloud/fixtures/frontend_u4 / _p8 hold only the kernels a form changes); else "same-as-x2".
# A third argument "base": the same form WITHOUT the patch and the knob, compared with the control's fixture (validation:
#   research/data/validation/fixtures/frontend[_FORM]/K; else cloud/fixtures/frontend[_FORM]/K; absent = same-as-x2), so
#   the arm differs from the control by step 4h alone. Nothing is written. Prints one line.
# FE_EXITMERGE_NEG set in the environment: passed through (negative controls; then use a scratch FIXDIR, see below).
# FIXDIR (default research/data/exitmerge/v2): where fixtures_FORM/K live.
K=$1; F=$2; B=${3:-}
R=$(cd "$(dirname "$0")/../../../.." && pwd); X=$R/research/data/exitmerge/v2; FX=${FIXDIR:-$X}
DYN=$(readlink -f "${DYN:-/tmp/bot/repo/dynamatic}")
case $F in x2) E=;; u4) E=FE_UNROLL_N=4;; p8) E=FE_PRED_K=8;; *) echo "$K $F BAD-FORM"; exit 1;; esac
W=${TMPDIR:-/tmp}/em2ab_fx/${K}_$F$B${FE_EXITMERGE_NEG:+_neg$FE_EXITMERGE_NEG}
rm -rf "$W"; mkdir -p "$W"; git -C "$R" archive HEAD bdc kernels | tar -x -C "$W"; ln -s "$DYN" "$W/dynamatic"
cd "$W" || exit 1
if [ "$B" != base ]; then git apply -p1 "$X/fe_exitmerge_v2.patch" || { echo "$K $F PATCH-FAILED"; exit 1; }; E="$E FE_EXITMERGE=1"; fi
env $E bash bdc/frontend.sh "$K" > log.txt 2>&1; rc=$?
C=build/frontend/$K/comp; H=$C/handshake_transformed.mlir
[ $rc = 0 ] && [ -s $H ] || { echo "$K $F$B FRONTEND-FAILED rc=$rc :: $(tail -1 log.txt | cut -c1-150)"; exit 0; }
u="$(grep -h '^fe_exitmerge' log.txt | tail -1 | cut -c1-260) || $(grep -h '^fe_unroll:\|^fe_predicate' log.txt | tail -2 | tr '\n' ' ' | cut -c1-200)"
m="md5=$(md5sum < $H | cut -c1-8) cond_br=$(grep -c ' = cond_br ' $H) lsq=$(grep -c ' = lsq\[' $H)"
if [ "$B" = base ]; then
  V=$R/research/data/validation/fixtures; [ -d "$V/frontend/$K" ] || V=$R/cloud/fixtures
  CF=$V/frontend/$K/comp/handshake_transformed.mlir; [ $F = x2 ] || CF=$V/frontend_$F/$K/comp/handshake_transformed.mlir
  if [ -f "$CF" ]; then v=$(cmp -s $H "$CF" && echo SAME-as-control || echo DIFFERS-from-control)
  elif cmp -s $H "$V/frontend/$K/comp/handshake_transformed.mlir"; then v="same-as-x2 (control has no $F form: agrees)"
  else v="DIFFERS (control has no $F form, this one is not its x2)"; fi
  echo "$K $F base $m $v :: $u"; rm -rf "$W"; exit 0
fi
X2=$FX/fixtures_x2/$K/handshake_transformed.mlir
if [ $F = x2 ]; then
  if [ -n "${GEN_WRITE:-}" ]; then rm -rf "$FX/fixtures_x2/$K"; mkdir -p "$FX/fixtures_x2/$K"
    for f in handshake_transformed.mlir clang.opt.ll exitmerge.txt unroll.txt predicate.txt; do [ -f $C/$f ] && cp $C/$f "$FX/fixtures_x2/$K/"; done; fi
  echo "$K x2 $m $(cmp -s $H $X2 && echo SAME-as-fixtures_x2 || echo DIFFERS-from-fixtures_x2) :: $u"; rm -rf "$W"; exit 0; fi
D=$FX/fixtures_$F/$K; rm -rf "$D"
if cmp -s $H $X2; then echo "$K $F same-as-x2 $m :: $u"; rm -rf "$W"; exit 0; fi
mkdir -p "$D"; for f in handshake_transformed.mlir clang.opt.ll exitmerge.txt unroll.txt predicate.txt; do [ -f $C/$f ] && cp $C/$f "$D/"; done
echo "$K $F KEPT $m :: $u"
rm -rf "$W"
