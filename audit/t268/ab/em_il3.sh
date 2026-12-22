#!/bin/bash
# em_il3.sh -- audit T268: bdc emission of if_loop_3's validation fixture by the ffm_ab2 farm commit's bdc (8b5a9d81c4,
# worktree /tmp/bot/t268/ab/rs_8b5a), with and without research/data/ffmem/ffm.patch (patch -p1), under the flow's BDC_*
# environment (suite_one.sh's two commands; the export line of ffm_ab.sh). Prints the fast-fall count and umux3's instance.
R=/tmp/bot/t268/ab/rs_8b5a; FX=$R/research/data/validation/fixtures/frontend/if_loop_3/comp/handshake_transformed.mlir
for v in base ffm; do
  W=/tmp/bot/t268/ab/em_il3_$v; rm -rf $W; mkdir -p $W; cp -r $R/bdc $W/
  [ $v = ffm ] && (cd $W && patch -p1 -s < $R/research/data/ffmem/ffm.patch)
  (cd $W && export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 \
     BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 && unset BDC_LINK_FASTFALL \
     && python3 bdc/auto.py $FX auto.mlir > log 2>&1 && BDC_AUTO=1 python3 bdc/emit.py auto.mlir --no-top -o kernel.v >> log 2>&1
   echo "$v: fixture $(md5sum < $FX | cut -c1-8); RFAST(1)|FASTFALL(1) lines $(grep -c 'RFAST(1)\|FASTFALL(1)' kernel.v); $(grep -o 'link fast fall [01]' log | tail -1); $(grep ' umux3 (' kernel.v | sed 's/^ *//')")
done
