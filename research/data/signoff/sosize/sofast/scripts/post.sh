#!/usr/bin/env bash
# post.sh NAME K START_VH [COLS] -- after a build: md5s (sdf fasm bit routed), the routed sizes (size_io.py cur, as
# sosize's mk_route.sh), the RAM lines, the sizer's rounds; then gls.sh at COLS (default min worst max)
set -uo pipefail
n=$1 K=$2 ST=$3 COLS=${4:-min worst max}
RU=/tmp/bot/tmp/sof/runs; H=$RU/hw/$n; O=/tmp/bot/tmp/sof/res/$n; R=/tmp/bot/tmp/wt_sofast_h; mkdir -p $O
grep -q "rc 0" $RU/$n.time || { echo "$n BUILD rc != 0: $(cat $RU/$n.time | tr '\n' ' ')"; exit 1; }
echo "$n md5 sdf $(md5sum < $H/${K}_bench_gen.sdf | cut -c1-8) fasm $(md5sum < $H/${K}_bench_gen.fasm | cut -c1-8) bit $(md5sum < $H/${K}_bench_gen.bit | cut -c1-8) routed $(md5sum < $H/${K}_bench_gen_routed.json | cut -c1-8) npnr 8eb763d9512916cd" > $O/md5.txt
python3 $R/research/tools/inplace/size_io.py cur $R $H/${K}_bench_gen_routed.json $ST $O/sizes.vh > $O/size_io.log 2>&1 || echo "$n size_io FAILED" >> $O/md5.txt
grep -E "_UMEM[0-9]+_(UCO|UCO_B|USETUP|USETUP_B) " $O/sizes.vh | awk '{print $2, $3}' | sed 's/BD_SZ_BRIDGE_I_UDUT_//' > $O/ram_lines.txt
awk '/^`define BD_SZ_BRIDGE_I_UDUT_/ {s += $3} END {print "kernel elements", s}' $O/sizes.vh >> $O/md5.txt
cp $RU/sizer/$n/summary.txt $O/sizer_summary.txt 2>/dev/null
cp $RU/$n.time $O/build_time.txt; grep -ci "oom\|killed" $RU/$n.build.txt $H/build.log 2>/dev/null | sed 's/^/oom-grep /' >> $O/md5.txt
cat $O/md5.txt
taskset -c 47,52,53 /tmp/bot/tmp/sof/tools/gls.sh $n $H $K $O "$COLS"
