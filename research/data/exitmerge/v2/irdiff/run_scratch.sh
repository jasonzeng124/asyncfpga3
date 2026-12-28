#!/bin/bash
# IR differential of the scratch widened-latch kernels (exitwide helper 2026-12-22): as research/data/exitmerge/irdiff/run.sh
# (its mkdrv.py driver: random arrays with planted matches first / last / next-to-last / second / none; expected values from
# the C compiled with -O1 -fwrapv), per variant arm / base / negexit / negnexti / negpol, the IR compiled at -O1 (arm also -O0, -O2).
cd /tmp/bot/tmp/exitwide/ird; CL=/tmp/bot/repo/dynamatic/build/llvm-project/bin/clang; KD=/tmp/bot/tmp/exitwide/v2n/kernels
for spec in "t_wmul xa 64" "t_wlcg xa 64" "t_wshx xa 64" "t_wsel xa 64" "t_wovf xna 64"; do set -- $spec; K=$1
  $CL -O1 -fwrapv -w -I stub -I $KD/$K -D$K=${K}_ref -Dmain=ref_main_unused -c $KD/$K/$K.c -o bin/${K}_ref.o
  python3 mkdrv.py $K $2 $3 200000 > bin/drv_$K.c
  [ $K = t_wovf ] && sed -i 's|int r = t_wovf(x, n, a), e = t_wovf_ref(x, n, a);|int r = t_wovf(x, n, a), e = t_wovf_ref(x, n, a); if (e == 46340) guard++;|; s|long bad = 0;|long bad = 0, guard = 0;|; s|printf("t_wovf differential: %ld mismatches over %d calls\\n", bad, 200000)|printf("t_wovf differential: %ld mismatches over %d calls (%ld left on the trip i = 46340, where the moved mul nsw (i+1)*(i+1) overflows)\\n", bad, 200000, guard)|' bin/drv_$K.c
  for t in arm base negexit negnexti negpol; do
    sed 's/@main(/@ir_main_unused(/' ir/${K}_$t.ll > bin/${K}_$t.x.ll
    for O in O1 $([ $t = arm ] && echo O0 O2); do
      $CL -$O -w -c bin/${K}_$t.x.ll -o bin/${K}_${t}_$O.o && $CL -O1 -w bin/drv_$K.c bin/${K}_ref.o bin/${K}_${t}_$O.o -o bin/drvs_${K}_${t}_$O \
        && echo "[$t $O] $(./bin/drvs_${K}_${t}_$O | tail -1)"
    done
    [ $t = negnexti ] && { diff -q <(tail -n +2 ir/${K}_arm.ll) <(tail -n +2 ir/${K}_negnexti.ll) > /dev/null && echo "   ($K: NEG=nexti IR == arm IR less line 1: the mutant cannot fail here)"; }
  done
done
