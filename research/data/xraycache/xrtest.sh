#!/bin/bash
# old vs new xray_delay.py (node-model cache) on routes given as HW:D pairs; byte compare + wall
export XRAY_DB=$SHARED/research_tc/npnr_a18/openxc7/share/nextpnr/prjxray-db/zynq7 XRAY_PART=xc7z010clg400-1
export XRAY_NODE_CACHE=/tmp/bot/scratch/nmc/cache; rm -rf $XRAY_NODE_CACHE
PX=/home/afpga/dev2/lib/fpgatoolchain/openxc7-src/prjxray; O=/tmp/bot/scratch/nmc/out; rm -rf $O; mkdir -p $O
first=1
for hd in "$@"; do hw=${hd%%:*}; d=${hd##*:}; n=$(basename $hw)
  run() { local t0=$(date +%s.%N); PYTHONPATH=$PX /usr/bin/time -f '%M' -o $O/$n.$2.rss python3 $1 --routed $hw/${d}_routed.json --sdf $hw/$d.sdf --out $O/$n.$2.sdf > $O/$n.$2.log 2>&1; echo "$2 $(echo "$(date +%s.%N) - $t0" | bc | cut -c1-5)s rss $(( $(cat $O/$n.$2.rss) / 1024 ))MB"; }
  r_old=$(run /tmp/bot/scratch/nmc/old/xray_delay.py old)
  if [ $first = 1 ]; then r_miss=$(run /tmp/bot/repo/cells/gls/fid/xray_delay.py miss); first=0; cmp -s $O/$n.old.sdf $O/$n.miss.sdf && r_miss="$r_miss SAME" || r_miss="$r_miss DIFF"; else r_miss=""; fi
  r_hit=$(run /tmp/bot/repo/cells/gls/fid/xray_delay.py hit)
  cmp -s $O/$n.old.sdf $O/$n.hit.sdf && s=SAME || s=DIFF
  echo "$n: $r_old | $r_miss | $r_hit $s | $(grep -c . $O/$n.old.sdf) lines"
done
ls -la $XRAY_NODE_CACHE
