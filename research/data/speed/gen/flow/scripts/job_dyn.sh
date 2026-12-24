#!/bin/bash
# job_dyn.sh -- Dynamatic check: gen_cover's build38 routes (binary_search_s1, fill_s1; nextpnr 6e5d224472232d5d),
# copied without gls/ rtl/ v/, then gls38 + sweep38 per arm: vvp = HEAD's copies (gls38_vvp.sh, sweep38_vvp.sh),
# gen = the patched ones. Each period its own sweep38 call (DYN38_J=1) under /usr/bin/time.
WD=$SHARED/helpers/gen_flow; WT=$WD/wt; SRC=$SHARED/helpers/gen_cover/dyn; export TMPDIR=/tmp/bot/tmp/gen_flow
declare -A PER=([binary_search_s1]="6375:0 6350:0" [fill_s1]="9605:0 9580:0 9580:2")
for k in ${KS:-binary_search_s1}; do
  for arm in gen vvp; do
    B=$WD/dyn/$k/$arm; rm -rf $B; mkdir -p $B
    ( cd $SRC/$k && for f in *; do case $f in gls|rtl|v) ;; *) cp -r $f $B/;; esac; done )
    s=""; [ $arm = vvp ] && s=_vvp
    /usr/bin/time -f "%e %U %S %M" -o $B/gls.time $WT/research/tools/dyn38/gls38$s.sh $B $B/gls > $B/gls.log 2>&1; echo "rc $?" >> $B/gls.time
    for pm in ${PER[$k]}; do p=${pm%:*}; m=${pm#*:}
      /usr/bin/time -f "%e %U %S %M" -o $B/sw_p${p}_m$m.time env DYN38_J=1 DYN38_META_SEED=$m $WT/research/tools/dyn38/sweep38$s.sh $B $B/sweep $p > $B/sw_p${p}_m$m.out 2>&1
    done
  done
done
echo DONE > $WD/dyn/job_${KS:-binary_search_s1}.done
# (job_opt.sh launched separately)
