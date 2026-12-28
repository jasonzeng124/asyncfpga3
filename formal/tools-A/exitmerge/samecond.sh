#!/usr/bin/env bash
# samecond.sh TREE MODE KERNEL -- formal A110: one kernel through TREE's bdc/frontend.sh (MODE base: no step 4h; em: with
# FE_EXITMERGE=1; extra env passes through), then a check of the cf MLIR after Dynamatic's --canonicalize
# (cf_transformed.mlir): a `cf.cond_br` whose two successors are the SAME block (with different block arguments).
# Dynamatic's lower-cf-to-handshake wires such a block's muxes from the TRUE outputs on both sides (gy7, A110).
# Prints: KERNEL MODE rc=RC samecond=N [the lines] :: step 4h's line
set -u
T=$1; M=$2; K=$3; cd "$T" || exit 2
if [ "$M" = em ]; then export FE_EXITMERGE=1; else unset FE_EXITMERGE; fi
bash bdc/frontend.sh "$K" > "build/sc_fe_${M}_$K.log" 2>&1; rc=$?
C=build/frontend/$K/comp
n=0; ls=""
if [ -s "$C/cf_transformed.mlir" ]; then
  ls=$(grep -nE 'cf\.cond_br %[^,]+, \^(bb[0-9]+)(\(| |,).*, \^\1(\(| |$)' "$C/cf_transformed.mlir" | sed -E 's/ \{handshake.*//' | cut -c1-160 | paste -sd'|')
  [ -n "$ls" ] && n=$(echo "$ls" | tr '|' '\n' | wc -l)
fi
l=$(tail -1 "$C/exitmerge.txt" 2>/dev/null | cut -c1-200)
echo "$K $M rc=$rc samecond=$n ${ls:+[$ls]} :: ${l:--}"
