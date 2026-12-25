#!/usr/bin/env bash
# mkspec.sh K FORM SEED TASK -- board_rebuild.sh spec for one v34c farm route (helper h13d), as mk_board_specs.py --all
# --inplace builds it, read from origin/claude/cluster with git show (never checked out): the iteration I of the last
# "CLEAN it=I" line, seed_I.txt, start_I.vh (INPLACE=1), trim_I.txt when non-empty, the search phase's ENV, the v34
# flow's ENV (research/data/v34/v34_build.sh XENV, as helper h13b's specs), SDF / FASM from the result line, BUILD from
# task.txt's "flow v34 refresh at <sha>" (full sha resolved).  Writes research/data/s13d/K_sS.spec in the worktree.
set -euo pipefail
K=$1; F=$2; S=$3; T=$4
W=/tmp/bot/tmp/wt_s13d; D=$W/research/data/s13d; G="git -C $W"
sh() { $G show "origin/claude/cluster:results/$T/$1"; }
res=$(sh result.txt | head -1)
echo "$res" | grep -q "kernel=$K seed=$S form=$F " || { echo "mkspec: $T is not $K $F s$S"; exit 1; }
lastl=$(sh auto/result.txt | grep '^CLEAN it=' | tail -1)
it=$(echo "$lastl" | sed -E 's/^CLEAN it=([0-9]+).*/\1/')
seed=$(sh auto/seed_$it.txt | awk '{print $1}')
sh auto/start_$it.vh > $D/${K}_s${S}_start.vh
tr=-; if sh auto/trim_$it.txt > $D/${K}_s${S}_trims.txt 2>/dev/null && [ -s $D/${K}_s${S}_trims.txt ] && grep -q . $D/${K}_s${S}_trims.txt; then tr=research/data/s13d/${K}_s${S}_trims.txt; else rm -f $D/${K}_s${S}_trims.txt; fi
senv=$(echo "$lastl" | sed -n 's/.*; search \([^)]*\)).*/\1/p')
sdf=$(echo "$res" | grep -o ' sdf=[0-9a-f]*' | head -1 | cut -d= -f2)
fasm=$(echo "$res" | grep -o ' fasm=[0-9a-f]*' | head -1 | cut -d= -f2)
bsh=$(sh task.txt | head -1 | sed -n 's/.*flow v34 refresh at \([0-9a-f]*\);.*/\1/p')
B=$($G rev-parse "$bsh^{commit}")
XE="CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1 BDC_STORE_LOOPTOKEN_MC=1"
[ "$F" = x2 ] || { echo "mkspec: form $F needs an MLIR line (not done here)"; exit 1; }
cat > $D/${K}_s${S}.spec <<EOS
# $K s$S $F: v34c route $T it $it (helper h13d rebuild)
K=$K
SEED=$seed
SIZES=research/data/s13d/${K}_s${S}_start.vh
TRIMS=$tr
MLIR=-
ENV=$XE${senv:+ $senv}
INPLACE=1
SDF=$sdf
FASM=$fasm
BUILD=$B
EOS
echo "$K s$S: it $it seed $seed trims $tr search '${senv}' sdf $sdf fasm $fasm build ${B:0:12}"
