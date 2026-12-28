#!/usr/bin/env bash
# mkspec.sh K FORM SEED PART/TASK -- board_rebuild.sh spec for one v34c farm route (helper cov34; after h13d's mkspec.sh):
# iteration I from auto/result.txt's "(NOT )CLEAN it=I", seed_I.txt, start_I.vh (INPLACE=1), trim_I.txt when non-empty,
# the v34 XENV (the task's rj/spec.txt ENV line), SDF / FASM from result.txt, BUILD from task.txt ("flow v34 refresh at"),
# MLIR = - for x2, cloud/fixtures/frontend_<F>/K/comp/handshake_transformed.mlir (at BUILD) for u4 / u8 / p8.
set -euo pipefail
K=$1; F=$2; S=$3; T=$4
W=/tmp/bot/tmp/wt_cov34; D=$W/research/data/cov34/specs; G="git -C $W"
sh() { $G show "origin/claude/cluster:results/$T/$1"; }
res=$(sh result.txt | head -1)
echo "$res" | grep -q "kernel=$K seed=$S form=$F " || { echo "mkspec: $T is not $K $F s$S"; exit 1; }
lastl=$(sh auto/result.txt | grep -E '^(NOT )?CLEAN it=' | tail -1)
it=$(echo "$lastl" | sed -E 's/^(NOT )?CLEAN it=([0-9]+).*/\2/')
seed=$(sh auto/seed_$it.txt | awk '{print $1}')
sh auto/start_$it.vh > $D/${K}_${F}_s${S}_start.vh
tr=-; if sh auto/trim_$it.txt > $D/${K}_${F}_s${S}_trims.txt 2>/dev/null && grep -q . $D/${K}_${F}_s${S}_trims.txt; then tr=research/data/cov34/specs/${K}_${F}_s${S}_trims.txt; else rm -f $D/${K}_${F}_s${S}_trims.txt; fi
senv=$(echo "$lastl" | sed -n 's/.*; search \([^)]*\)).*/\1/p')
sdf=$(echo "$res" | grep -o ' sdf=[0-9a-f]*' | head -1 | cut -d= -f2)
fasm=$(echo "$res" | grep -o ' fasm=[0-9a-f]*' | head -1 | cut -d= -f2)
bsh=$(sh task.txt | head -1 | sed -n 's/.*flow v34 refresh at \([0-9a-f]*\);.*/\1/p')
B=$($G rev-parse "$bsh^{commit}")
XE=$(sh rj/spec.txt | sed -n 's/^ENV=//p')
M=-; [ "$F" = x2 ] || M=cloud/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir
cat > $D/${K}_${F}_s${S}.spec <<EOS
# $K s$S $F: v34c route $T it $it (helper cov34 rebuild)
K=$K
SEED=$seed
SIZES=research/data/cov34/specs/${K}_${F}_s${S}_start.vh
TRIMS=$tr
MLIR=$M
ENV=$XE${senv:+ $senv}
INPLACE=1
SDF=$sdf
FASM=$fasm
BUILD=$B
EOS
echo "$K $F s$S: it $it seed $seed trims $tr search '${senv}' sdf $sdf fasm $fasm build ${B:0:12} mlir $M"
