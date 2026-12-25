#!/bin/bash
# muxn_scan.sh CPU OUT: muxn_scan.py (head and cov34 trees) on every rcache entry's routed json (trimmed one)
S=/orcd/scratch/orcd/012/zjason/afpga/shared; X=/tmp/bot/tmp/cov34/mxs_$1; OUT=$2
export TMPDIR=/tmp/bot/tmp/cov34_t PYTHONDONTWRITEBYTECODE=1
for rc in $S/rcache/*.rc; do
  key=$(basename $rc .rc); grep -q "^$key " $OUT 2>/dev/null && continue
  rm -rf $X; mkdir -p $X
  ( cd $X && zstd -dc $rc | tar xf - --wildcards 'hw/*_routed.json' ) 2>/dev/null
  j=$(ls $X/hw/*_routed.json 2>/dev/null | grep -v untrimmed | head -1)
  if [ -z "$j" ]; then echo "$key NOJSON" >> $OUT; continue; fi
  h=$(timeout 900 nice -n 5 taskset -c $1 python3 /tmp/bot/tmp/cov34/scripts/muxn_scan.py /tmp/bot/tmp/wt_cov34h $j 2>&1 | tail -1)
  p=$(timeout 900 nice -n 5 taskset -c $1 python3 /tmp/bot/tmp/cov34/scripts/muxn_scan.py /tmp/bot/tmp/wt_cov34p $j 2>&1 | tail -1)
  echo "$key HEAD: $h || COV34: $p" >> $OUT
done
rm -rf $X; echo "ALLDONE $(date -u +%T)" >> $OUT
