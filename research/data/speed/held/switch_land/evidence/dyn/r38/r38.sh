#!/bin/bash
# r38.sh -- Dynamatic end to end with the switch_land tree: run38.sh lfsrfind s1 from $SHARED/dyn38/front_v20 (build38, gls38,
# edge38 -> sweep38 with the 1-in-20 shadow), Dynamatic image nextpnr; edge row against dynedge38_v20s_c/5 (all columns but
# 16 = sim wall) and the result line's sim=/shadow= fields.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; R=/tmp/bot/tmp/genbar/wts; X=/tmp/bot/tmp/genbar/sw/dyn/r38
export SHARED TMPDIR=/tmp/bot/tmp/genbar TC=$HOME/dev2/lib/fpgatoolchain DYN38_J=1
rm -rf $X; mkdir -p $X; cd $R || exit 1
echo "start $(date -u +%FT%TZ) tree $(git write-tree) (index of wts)" > $X/log.txt
cells/verify/toolchain.sh > $X/toolchain.out 2>&1; echo "toolchain.sh rc $? $(grep -m1 -i 'sha256\|nextpnr' $X/toolchain.out | cut -c1-150)" >> $X/log.txt
/usr/bin/time -f "%e %U %M" -o $X/run38.time research/tools/dyn38/run38.sh lfsrfind 1 $SHARED/dyn38/front_v20 $X/root > $X/run38.out 2>&1
echo "run38 rc $? ($(cat $X/run38.time))" >> $X/log.txt
cat $X/root/lfsrfind_s1/result.txt >> $X/log.txt
cd /tmp/bot/tmp/genbar/wt && git show origin/claude/cluster:results/dynedge38_v20s_c/5/edge.txt | tail -1 > $X/ref_edge.txt
tail -1 $X/root/lfsrfind_s1/edge/edge.txt > $X/new_edge.txt
echo "ref: $(cat $X/ref_edge.txt)" >> $X/log.txt; echo "new: $(cat $X/new_edge.txt)" >> $X/log.txt
[ "$(cut -f1-15,17- $X/ref_edge.txt)" = "$(cut -f1-15,17- $X/new_edge.txt)" ] && echo "edge row (all but col 16): SAME" >> $X/log.txt || echo "edge row: DIFFERS" >> $X/log.txt
awk -F'\t' '{print $1, $2, $3, $13, $14, $15}' $X/root/lfsrfind_s1/edge/sweep/sweep.tsv > $X/rows.txt
ls -d $X/root/lfsrfind_s1/edge/sweep/shadow_* >> $X/log.txt 2>&1
for s in $X/root/lfsrfind_s1/edge/sweep/shadow_*/; do [ -d "$s" ] && echo "  $(basename $s): $(cat $s/chosen.txt) -> $(cat $s/result.txt) [$(cat $s/vvp.wall 2>/dev/null)]" >> $X/log.txt; done
grep '^sim:' $X/root/lfsrfind_s1/gls/provenance.txt >> $X/log.txt
echo "end $(date -u +%FT%TZ)" >> $X/log.txt
