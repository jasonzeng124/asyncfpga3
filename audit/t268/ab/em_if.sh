#!/bin/bash
# em_if.sh -- audit T268: bdc emission of the 13 fixtures if_ab builds (my regenerated ones, = the committed ones) by three
# bdc trees: v30 = 8b5a9d81c4's bdc (bdc/ identical to ba914fe9e3), head = 4205b40357's (M3 in), ffm = v30 + ffm.patch.
# md5 of kernel.v less line 1 (the source path), and RFAST/FASTFALL(1) count. Flow BDC_* env as suite_one.sh.
T=/tmp/bot/t268/ab
declare -A TREE=([v30]=$T/rs_8b5a/bdc [head]=$T/rs_4205/bdc [ffm]=$T/em_il3_ffm/bdc)
for fx in countnegative_x2_base xbingcd_x2_base brhash_x2_base brhash_u4_base cmpchain_x2_base test_loop_free_x2_base \
          countnegative_x2_arm xbingcd_x2_arm xbingcd_p8_arm brhash_x2_arm brhash_u4_arm cmpchain_x2_arm test_loop_free_x2_arm; do
  line="$fx"
  for t in v30 head ffm; do
    W=$T/em_if/${t}_$fx; rm -rf $W; mkdir -p $W; cp -r ${TREE[$t]} $W/bdc
    (cd $W && export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
       BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 && unset BDC_LINK_FASTFALL \
       && python3 bdc/auto.py $T/regen/$fx/out.mlir auto.mlir > log 2>&1 && BDC_AUTO=1 python3 bdc/emit.py auto.mlir --no-top -o kernel.v >> log 2>&1) \
      && line="$line $t=$(tail -n +2 $W/kernel.v | md5sum | cut -c1-8)/ff$(grep -c 'RFAST(1)\|FASTFALL(1)' $W/kernel.v || true)" || line="$line $t=EMIT-FAILED"
  done
  echo "$line"
done
