#!/bin/bash
# edn.sh -- (a) on the Dynamatic side: edn_fir s1 x2 (gendyn_v task 3: GENSIM-REFUSED generate, DSP48E1 MREG=1) built with
# the switch_land tree (build38.sh from $SHARED/dyn38/front_val/edn_fir, gls38.sh), then sweep38.sh at the reference's EDGE
# 4795 ps META 0 (val_dyn_s1m/10: PASS); the row's columns 3-12 against the reference's sweep_sorted.tsv row.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; R=/tmp/bot/tmp/genbar/wts; X=/tmp/bot/tmp/genbar/sw/dyn/edn
export SHARED TMPDIR=/tmp/bot/tmp/genbar TC=$HOME/dev2/lib/fpgatoolchain
rm -rf $X; mkdir -p $X; cd $R || exit 1
echo "start $(date -u +%FT%TZ)" > $X/log.txt
cells/verify/toolchain.sh > $X/toolchain.out 2>&1; echo "toolchain.sh rc $? $(grep -m1 sha256 $X/toolchain.out)" >> $X/log.txt
B=$X/dyn38/edn_fir_s1; mkdir -p $X/dyn38
/usr/bin/time -f "%e %U %M" -o $X/build.time research/tools/dyn38/build38.sh $SHARED/dyn38/front_val/edn_fir edn_fir $B 1 > $X/build.log 2>&1; echo "build38 rc $? $(tail -1 $X/build.log | cut -c1-150)" >> $X/log.txt
/usr/bin/time -f "%e %U %M" -o $X/gls.time research/tools/dyn38/gls38.sh $B $B/gls > $X/gls.log 2>&1; echo "gls38 rc $? $(tail -1 $X/gls.log | cut -c1-200)" >> $X/log.txt
grep '^sim:' $B/gls/provenance.txt >> $X/log.txt; ls $B/gls/gensim.bin $B/gls/run_baked.vvp $B/gls/vvp_fallback.txt >> $X/log.txt 2>&1
/usr/bin/time -f "%e %U %M" -o $X/sweep.time env DYN38_J=1 research/tools/dyn38/sweep38.sh $B $X/sweep 4795 > $X/sweep.out 2>&1; echo "sweep38 rc $?" >> $X/log.txt
cat $X/sweep/sweep.tsv >> $X/log.txt
cd /tmp/bot/tmp/genbar/wt && git show origin/claude/cluster:results/val_dyn_s1m/10/sweep_sorted.tsv | awk -F'\t' '$1 == 4795 && $2 == 0' > $X/ref_row.tsv
echo "ref row: $(cat $X/ref_row.tsv)" >> $X/log.txt
[ "$(cut -f3-12 $X/ref_row.tsv)" = "$(cut -f3-12 $X/sweep/sweep.tsv)" ] && echo "columns 3-12: SAME as the reference" >> $X/log.txt || echo "columns 3-12: DIFFER from the reference" >> $X/log.txt
printf 'p4795_m0\tsim=%s shadow=%s\n' "$(cut -f14 $X/sweep/sweep.tsv)" "$(cut -f15 $X/sweep/sweep.tsv)" | $R/research/tools/eventgraph/simagg.sh >> $X/log.txt
echo "end $(date -u +%FT%TZ)" >> $X/log.txt
