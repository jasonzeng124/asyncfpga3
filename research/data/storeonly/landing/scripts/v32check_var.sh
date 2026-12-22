#!/bin/bash
# v32check_var.sh TREE FP_FILE [nox8] -- research/data/v32/v32_code.sh's v32_check run in TREE (its bdc, fixtures, suite_x4.sh)
# against the fingerprints FP_FILE (copied in place of TREE's research/data/v32/fingerprints.txt for the run, then restored);
# nox8: FP less its x8 lines (the x8 form is adopted but not landed: grep 'u8:x8', frontend_u8 fixtures / emission).
TREE=$1; FP=$2; MODE=${3:-}
cd "$TREE" || exit 2
F=research/data/v32/fingerprints.txt; cp $F /tmp/bot/tmp/solanding/fp_saved.$$
if [ "$MODE" = nox8 ]; then grep -v -e 'frontend_u8' -e 'u8:x8' "$FP" > $F; else cp "$FP" $F; fi
source research/data/v32/v32_code.sh
out=$(v32_check 2>&1); rc=$?
cp /tmp/bot/tmp/solanding/fp_saved.$$ $F; rm -f /tmp/bot/tmp/solanding/fp_saved.$$
echo "tree $(git -C "$TREE" rev-parse --short HEAD)$(git -C "$TREE" diff --quiet HEAD -- bdc || echo '+bdc-changes') fp=$(basename $(dirname $FP))/$(basename $FP) ($(head -1 $FP | sed 's/.*ADOPTED = \([^ ]*\).*/ADOPTED=\1/'))${MODE:+ $MODE}: rc=$rc ${out:-OK}"
