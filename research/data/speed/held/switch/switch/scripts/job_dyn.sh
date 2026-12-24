#!/bin/bash
# job_dyn.sh -- Dynamatic check: gen_cover's build38 routes (binary_search_s1, fill_s1; nextpnr 6e5d224472232d5d), copied
# without gls/ rtl/ v/, then gls38 + sweep38 per arm in THIS worktree: vvp = the base's copies (gls38_vvp.sh,
# sweep38_vvp.sh), gen = the switched ones. Each period its own sweep38 call (DYN38_J=1) under /usr/bin/time. vvp /
# iverilog calls logged by the shims (shim/dyn_ARM.log). The periods are gen_flow's: 3 PASS + 2 FAIL (META 0 / 2).
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gen_switch; WT=$WD/wt; SRC=$SHARED/helpers/gen_cover/dyn
export TMPDIR=/tmp/bot/tmp/gen_switch PATH=$WD/shim:$PATH
declare -A PER=([binary_search_s1]="6375:0 6350:0" [fill_s1]="9605:0 9580:0 9580:2")
for k in binary_search_s1 fill_s1; do
  for arm in gen vvp; do
    export SHIM_LOG=$WD/shim/dyn_$arm.log
    B=$WD/dyn/$k/$arm; rm -rf $B; mkdir -p $B
    ( cd $SRC/$k && for f in *; do case $f in gls|rtl|v) ;; *) cp -r $f $B/;; esac; done )
    s=""; [ $arm = vvp ] && s=_vvp
    /usr/bin/time -f "%e %U %S %M" -o $B/gls.time $WT/research/tools/dyn38/gls38$s.sh $B $B/gls > $B/gls.log 2>&1; echo "rc $?" >> $B/gls.time
    for pm in ${PER[$k]}; do p=${pm%:*}; m=${pm#*:}
      /usr/bin/time -f "%e %U %S %M" -o $B/sw_p${p}_m$m.time env DYN38_J=1 DYN38_META_SEED=$m $WT/research/tools/dyn38/sweep38$s.sh $B $B/sweep $p > $B/sw_p${p}_m$m.out 2>&1
    done
  done
done
echo DONE > $WD/tmp/dyn.done
