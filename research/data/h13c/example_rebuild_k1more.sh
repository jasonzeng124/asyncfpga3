#!/bin/bash
# 1k (i): seeds 3-5 of fir / edn_fir / sumi3_mem (dynbuf_pickb rows 62-64, 54-56, 162-164), KEEP_BUILD=1, in k1fir's worktree
while pgrep -f "k1keep.sh" > /dev/null; do sleep 15; done
WT=/tmp/bot/tmp/de/st/k1fir/wt; K=/tmp/bot/tmp/de/st/k1more; mkdir -p $K /tmp/bot/tmp/de/t_k1m
for row in 62 63 64 54 55 56 162 163 164; do
  O=$K/r$row; rm -rf $O $K/runs$row; mkdir -p $O $K/runs$row
  ( cd $WT && KEEP_BUILD=1 TASK=$row OUT=$O RUNS=$K/runs$row JOBS=2 TMPDIR=/tmp/bot/tmp/de/t_k1m LC_ALL=C taskset -c 30,31 \
      bash research/cluster/requests/dynbuf_pickb.sh > $O.stdout 2>&1 )
  echo "r$row rc=$? $(date -u +%T) $(grep -o 'kernel=[^ ]* seed=[^ ]*\|fasm_md5=[^ ]*' $O/result.txt | tr '\n' ' ')"
  rm -rf $K/runs$row
done
