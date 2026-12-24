#!/usr/bin/env bash
# cmp_route.sh NAME HWDIR DESIGN KV -- vvp arm vs gen arm of NAME: run.log, dump.vcd (vcd_cmp.py), every reader's output
set -uo pipefail
n=$1; HW=$2; D=$3; KV=$4
WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt; R=/tmp/bot/runs/gen_vcd; O=$R/$n/cmp.txt
{
echo "route $n  HW $HW  sdf $(md5sum < $HW/$D.sdf | cut -c1-8) fasm $(md5sum < $HW/$D.fasm | cut -c1-8)"
cmp -s $R/$n/vvp/run.log $R/$n/gen/run.log && echo "run.log IDENTICAL ($(wc -l < $R/$n/vvp/run.log) lines, $(grep -c BENCHRES $R/$n/vvp/run.log) BENCHRES)" || { echo "run.log DIFFERENT"; diff $R/$n/vvp/run.log $R/$n/gen/run.log | head -5; }
echo "gensim.err: $(wc -c < $R/$n/gen/gensim.err) bytes"
echo "dump.vcd sizes: vvp $(stat -c %s $R/$n/vvp/dump.vcd) gen $(stat -c %s $R/$n/gen/dump.vcd)"
python3 $WT/research/data/speed/gen/vcd/vcd_cmp.py $R/$n/vvp/dump.vcd $R/$n/gen/dump.vcd
} > $O 2>&1
for a in vvp gen; do $R/cons.sh $n $HW $D $KV $a; done
{
echo "readers (cons_vvp vs cons_gen, work-dir paths -> WORK):"
for f in $(cd $R/$n/cons_vvp && find . -type f ! -name ran.tsv | sort); do
  if cmp -s $R/$n/cons_vvp/$f $R/$n/cons_gen/$f; then r=IDENTICAL; else r=DIFFERENT; fi
  printf '  %-28s %-9s %8s bytes  %s\n' "$f" $r "$(stat -c %s $R/$n/cons_vvp/$f)" "$(grep -m1 -E 'rc=' <(grep -P "^$(basename $f .out)\t" $R/$n/cons_vvp/ran.tsv) | cut -f2)"
done
for f in $(cd $R/$n/cons_gen && find . -type f ! -name ran.tsv | sort); do [ -f $R/$n/cons_vvp/$f ] || echo "  only gen: $f"; done
paste $R/$n/cons_vvp/ran.tsv $R/$n/cons_gen/ran.tsv | awk -F'\t' '{printf "  ran %s vvp %s %ss | gen %s %ss\n", $1, $2, $3, $5, $6}'
} >> $O
cat $O
