#!/bin/bash
# route_sta.sh NAME -- auditor: own STA + research bench_sta.py on both corners of a built route, and the comparison
N=$1; D=/tmp/bot/t273/b3/sta/$N; T=/tmp/bot/t273/b3/tools; R=/tmp/bot/t273/b3/rs
K=$(grep -o '^OK [a-z0-9_]* s[0-9]*' $D/status.txt | awk '{print $2}'); S=$(grep -o '^OK [a-z0-9_]* s[0-9]*' $D/status.txt | awk '{print substr($3,2)}')
RJ=/tmp/bot/t273/b3/bq/hw/bq_${K}_$S/${K}_bench_gen_routed.json
for C in smax min; do
  $T/rdata2.sh $D $C $RJ
  python3 $R/cells/gls/ps/bench_sta.py $D/$C $RJ --period 12000 --top 100000 > $D/bs_${C}_all.txt 2>&1
  python3 -I $T/cmp_bs.py $D/aud_${C}.endpoints.tsv $D/bs_${C}_all.txt 12000 > $D/cmp_${C}.txt 2>&1
done
