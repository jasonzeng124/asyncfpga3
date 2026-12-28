#!/usr/bin/env bash
# analyze.sh GRAPHDIR K S -- s13d_storage.py on one graph, with the shipped iteration's sizes (sizes_<it>.vh from the farm
# row) and, for an it-0 route, the farm's own auto/search.txt as the reproduction check.  Output GRAPHDIR.s13d.{txt,json}
# A stride-S graph (eventgraph.py's auto stride: S iterations per period) is first folded to one iteration with
# research/tools/eventgraph/fold_stride.py into fold/NAME, exactly as auto_size.sh's search phase does before search.py
# (whatif.G.node_of wants one node per net edge); the fold's check.txt carries the per-iteration P and the stride-S
# graph's own check.txt (its CHECK line) below it.
D=$1; K=$2; S=$3; F=/tmp/bot/tmp/s13d/farm/${K}_s$S
it=$(grep '^CLEAN it=' $F/result.txt | tail -1 | sed -E 's/^CLEAN it=([0-9]+).*/\1/')
FS=""; [ "$it" = 0 ] && [ -f $F/search.txt ] && FS="--farm-search $F/search.txt"
GD=$D
if grep -q "stride [2-9]" $D/check.txt; then
  GD=/tmp/bot/tmp/s13d/fold/$(basename $D); rm -rf $GD; mkdir -p /tmp/bot/tmp/s13d/fold
  taskset -c 18-20 python3 /tmp/bot/tmp/wt_s13d/research/tools/eventgraph/fold_stride.py $D $GD > $D.fold.txt 2>&1 || GD=$D
fi
taskset -c 18-20 python3 /tmp/bot/tmp/s13d/scripts/s13d_storage.py $GD $F/sizes_$it.vh $FS --json $D.s13d.json > $D.s13d.txt 2>&1
rc=$?
echo "$(date -u +%FT%TZ) analyze $K s$S it=$it rc=$rc $([ $GD != $D ] && echo "FOLDED($(head -c 60 $D.fold.txt)) ")$(head -1 $D.s13d.txt | cut -c1-160)" >> /tmp/bot/tmp/s13d/analyze.log
