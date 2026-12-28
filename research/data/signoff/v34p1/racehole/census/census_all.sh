#!/bin/bash
# census_all.sh OUT -- disc_census.py on the nextpnr SDF of every rcache entry of kind ours (o_*.rc)
OUT=$1; : > "$OUT"
for f in $SHARED/rcache/o_*.rc; do
  b=$(basename "$f" .rc)
  zstd -dc "$f" | tar -xO --wildcards 'hw/*_bench_gen.sdf' 2>/dev/null > /tmp/bot/tmp/rh_tmp/cur.sdf
  python3 /tmp/bot/tmp/rh_tmp/tools/disc_census_v2.py /tmp/bot/tmp/rh_tmp/cur.sdf "$b" >> "$OUT" 2>&1
done
rm -f /tmp/bot/tmp/rh_tmp/cur.sdf
echo DONE >> "$OUT"
