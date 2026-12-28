#!/bin/bash
# v33_code.sh -- sourced by research/data/v33/v33_build.sh (and any flow-v33 body) from the checkout's root: is this checkout
# flow v33's code? Flow v33 = flow v32 (research/data/v32/: v30 + the x8 form + M3 + ifconv + storeonly, nextpnr a21) + the
# frontend's step 4g (loop-load prefetch, bdc/fe_prefetch.py) and step 4h (exitmerge v2 + formal A110's fallback,
# bdc/fe_exitmerge.py), both on with no knob, and the fixtures they make (research/data/v33/README.md).
#   v33_check            0 if so; else prints the first reason and returns 1.
#   v32_emit FIXTURE     (from research/data/v32/v32_code.sh, unchanged: v33 changes no bdc emitter code) the md5 of the
#                        kernel.v this checkout's bdc emits from FIXTURE under flow v30's bdc environment.
#   v32_tc               (from v32_code.sh, unchanged: v33's nextpnr is v32's, npnr_a21 e5015ac1c00ecc25).
# research/data/v33/fingerprints.txt lists, with v32_check's kinds (emit / fixture / grep / grep-absent):
#   - every line of research/data/v32/fingerprints.txt that v33 does not change (copied: the x8 form, ifconv, storeonly,
#     M3, divack not adopted, collatz's emission), so a v33 head is a v32 head in everything else;
#   - v33's own lines: steps 4g / 4h present and their candidate knobs gone, the fixture of every (kernel, form) whose
#     handshake v33 changes (and '-' for each form that must not exist), and each changed fixture's emission.
# A v32 head fails it (its frontend has no 4g / 4h and its fixtures are v32's), and so does a v33 code landing whose
# fixtures were not regenerated, or fixtures whose code did not land.
. research/data/v32/v32_code.sh
v33_check() {
  # flow v30's code outside the candidates, exactly as v32_check checks it first
  grep -q "^TRIP_FUSE = True" bdc/emit.py && grep -q "^def _sink_classes" bdc/emit.py \
    && grep -q "The lap cut (the rule since flow v29" cells/verify/skew.py && ! grep -q 'X4_ALWAYS:-0' research/tools/suite/suite_x4.sh \
    && grep -q 'BDC_MAX_FUSE_NODES", "128"' bdc/emit.py \
    && grep -q 'BDC_LINK_FASTFALL = not _auto.has_memory(func)' bdc/emit.py \
    || { echo "not flow v30's code outside the candidates (or ffm's fast fall landed: v33 does not carry ffm)"; return 1; }
  local FP=research/data/v33/fingerprints.txt kind p want why got n=0
  [ -f $FP ] || { echo "no $FP"; return 1; }
  while IFS=$'\t' read -r kind p want why; do
    case $kind in
      ""|\#*) continue;;
      emit) got=$(v32_emit "$p"); [ "$got" = "$want" ] || { echo "not flow v33's bdc: $p emits $got, v33 emits $want [$why]"; return 1; };;
      fixture) [ -f "$p" ] && got=$(md5sum < "$p" | cut -c1-8) || got=-   # want "-": the form must not exist
               [ "$got" = "$want" ] || { echo "not flow v33's fixture: $p is $got, v33's is $want [$why]"; return 1; };;
      grep) grep -q -- "$want" "$p" 2>/dev/null || { echo "not flow v33: $p lacks '$want' [$why]"; return 1; };;
      grep-absent) ! grep -q -- "$want" "$p" 2>/dev/null || { echo "not flow v33: $p has '$want' [$why]"; return 1; };;
      *) echo "fingerprints.txt: kind $kind"; return 1;;
    esac
    n=$((n + 1))
  done < $FP
  [ $n -gt 0 ] || { echo "$FP has no lines"; return 1; }
  return 0
}
