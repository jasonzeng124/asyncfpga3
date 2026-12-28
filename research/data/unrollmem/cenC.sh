#!/bin/bash
# cenC.sh K -- the frontend at this working tree in /tmp/bot/sp/cenC/K; compare with cloud/fixtures and the um A/B fixture
K=$1; R=/tmp/bot/repo
bash $R/research/data/storegen/fesp.sh $K cenC > /dev/null 2>&1
F=/tmp/bot/sp/cenC/$K/build/frontend/$K/comp/handshake_transformed.mlir; C=$R/cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir; U=$R/research/data/unrollmem/fixtures/$K.mlir
[ -f $F ] || { echo "$K FAIL $(tail -1 /tmp/bot/sp/cenC/$K/log.txt | cut -c1-120)"; exit; }
a=$(cmp -s $F $C && echo same-as-flow || echo DIFF); b=-; [ -f $U ] && { cmp -s $F $U && b=same-as-um || b=not-um; }
echo "$K $a $b :: $(grep -h 'memory accesses added\|fe_unroll_check\|made again rolled' /tmp/bot/sp/cenC/$K/log.txt | tr '\n' '|' | cut -c1-200)"
