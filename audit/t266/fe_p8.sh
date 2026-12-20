#!/usr/bin/env bash
# T266: the p8 fixtures remade with the audited commit's own frontend (bdc/frontend.sh, FE_PRED_K=8; and FE_PRED_K unset,
# the default form) in a clean worktree, each kernel in its own worktree copy of build/ (sequential per kernel), compared
# with cloud/fixtures/frontend_p8 and cloud/fixtures/frontend.  usage: fe_p8.sh -> /tmp/bot/t266/fe_p8.txt
WT=/tmp/bot/w_fe8; O=/tmp/bot/t266/fe_p8.txt; : > $O
git -C /tmp/bot/repo worktree add -f --detach $WT ca6b90703a -q 2>/dev/null; [ -e $WT/dynamatic ] || ln -s /home/afpga/dynamatic $WT/dynamatic
one() { K=$1; cd $WT
  for pk in 8 def; do
    if [ $pk = 8 ]; then FE_PRED_K=8 bash bdc/frontend.sh $K > /tmp/bot/t266/fe8_${K}_$pk.log 2>&1; ref=cloud/fixtures/frontend_p8/$K
    else env -u FE_PRED_K bash bdc/frontend.sh $K > /tmp/bot/t266/fe8_${K}_$pk.log 2>&1; ref=cloud/fixtures/frontend/$K; fi
    a=$(md5sum < build/frontend/$K/comp/handshake_transformed.mlir | cut -c1-8); b=$(md5sum < $ref/comp/handshake_transformed.mlir | cut -c1-8)
    echo "$K K=$pk made=$a fixture=$b $([ $a = $b ] && echo SAME || echo DIFF) $(grep -c predicated build/frontend/$K/comp/unroll.txt 2>/dev/null)" >> $O
  done; }
for k in $(ls $WT/cloud/fixtures/frontend_p8); do one $k; done
echo FEP8DONE >> $O
