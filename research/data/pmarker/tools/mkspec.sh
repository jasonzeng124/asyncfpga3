#!/bin/bash
# mkspec.sh FARMDIR IT NAME K ENV... -- a board_rebuild.sh spec (INPLACE) for route IT of a farm task's auto dir
# (FARMDIR = path under origin/claude/cluster, e.g. results/ffm_ab2/61/auto/u4): SIZES = its start_IT.vh, TRIMS = its
# trim_IT.txt (- if none), SEED = seed_IT.txt, SDF = the sdf md5 of it_IT.txt; ENV = the rest of the arguments (the
# part's export line + the search's structure for a search route). Writes $WD/keep/specs/NAME.spec (+ _start.vh,
# _trims.txt); repo paths research/data/pmarker/specs/. Read-only on the repo.
set -uo pipefail
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/pmarker; R=/tmp/bot/repo
F=$1; I=$2; N=$3; K=$4; shift 4; O=$WD/keep/specs; B=origin/claude/cluster:$F
git -C $R show $B/start_$I.vh > $O/${N}_start.vh || exit 1
TR=-; if git -C $R show $B/trim_$I.txt > $O/${N}_trims.txt 2>/dev/null; then TR=research/data/pmarker/specs/${N}_trims.txt; else rm -f $O/${N}_trims.txt; fi
S=$(git -C $R show $B/seed_$I.txt); SDF=$(git -C $R show $B/it_$I.txt | awk '{print $2}')
{ echo "# pmarker: $N (route $I of $F; sdf $SDF)"; echo "K=$K"; echo "SEED=$S"
  echo "SIZES=research/data/pmarker/specs/${N}_start.vh"; echo "TRIMS=$TR"; echo "MLIR=-"; echo "ENV=$*"
  echo "INPLACE=1"; echo "SDF=$SDF"; echo "FASM=00000000"; } > $O/$N.spec
cat $O/$N.spec
