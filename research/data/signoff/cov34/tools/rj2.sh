#!/usr/bin/env bash
# rj.sh NAME PART/TASK [TREE] [OUTTAG] -- the flow's rejudge (rejudge_rule.sh of TREE, default the head worktree) on the cov34
# rebuild of NAME (bq/hw/bq_K_SEED), with the farm task's own rj spec (its rj/sizes.vh, rj/trims.txt, ENV, SEED).
# Out: /tmp/bot/tmp/cov34/rj/NAME_OUTTAG/
set -uo pipefail
NM=$1; T=$2; TREE=${3:-/tmp/bot/tmp/wt_cov34}; TAG=${4:-head}
W=/tmp/bot/tmp/wt_cov34; G="git -C $W"; sh() { $G show "origin/claude/cluster:results/$T/$1"; }
SP=$W/research/data/cov34/specs/$NM.spec
K=$(sed -n 's/^K=//p' $SP); PS=$(sed -n 's/^SEED=//p' $SP)
D=/tmp/bot/tmp/cov34/rjspec/$NM; mkdir -p $D
sh rj/sizes.vh > $D/sizes.vh; TRF=-; if sh rj/trims.txt > $D/trims.txt 2>/dev/null && [ -s $D/trims.txt ]; then TRF=$D/trims.txt; fi
sh rj/spec.txt | sed "s|^SIZES=.*|SIZES=$D/sizes.vh|; s|^TRIMS=.*|TRIMS=$TRF|" > $D/spec.txt
O=/tmp/bot/tmp/cov34/rj/${NM}_$TAG; rm -rf $O; mkdir -p $O
RR=/tmp/bot/tmp/cov34/rjruns/${NM}_$TAG; rm -rf $RR; mkdir -p $RR
H=/tmp/bot/tmp/cov34/bq/hw/bq_${K}_$PS; RD=/tmp/bot/tmp/cov34/bq/r/bq_${K}_$PS
SDF=$(sed -n 's/^SDF=//p' $SP); FA=$(sed -n 's/^FASM=//p' $SP)
cd $TREE && env TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 RUNS=$RR TMPDIR=/tmp/bot/tmp/cov34_t COLUMNS=1000 \
  taskset -c ${RJ_CPU:-120} research/tools/static/rejudge_rule.sh $H $RD $D/spec.txt $O "sdf=$SDF fasm=$FA" > $O/rule.out 2>&1
echo "$(date -u +%FT%TZ) rj $NM $TAG: $(cut -c1-300 $O/result.txt)"
