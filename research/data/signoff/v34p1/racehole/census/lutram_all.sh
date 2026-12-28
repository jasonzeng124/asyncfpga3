#!/bin/bash
OUT=$1; : > "$OUT"
for f in $SHARED/rcache/o_*.rc; do b=$(basename "$f" .rc)
  zstd -dc "$f" | tar -xO --wildcards 'hw/*_bench_gen.sdf' 2>/dev/null > /tmp/bot/tmp/rh_tmp/cur2.sdf
  python3 /tmp/bot/tmp/rh_tmp/tools/lutram_census.py /tmp/bot/tmp/rh_tmp/cur2.sdf "$b" >> "$OUT" 2>&1; done
rm -f /tmp/bot/tmp/rh_tmp/cur2.sdf; echo DONE >> "$OUT"
