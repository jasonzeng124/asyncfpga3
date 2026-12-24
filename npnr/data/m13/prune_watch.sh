#!/usr/bin/env bash
# prune_watch.sh -- runs/ is at its cap: prune each m13 lane (repo/npnr/tools/prune_lane.sh) as soon as lanes_m13.sh has
# written its rows ("#### STEP done" in runs/m13/lanes.log), instead of at lanes_m13.sh's final prune step; after
# runs/m13/lanes.done, the duplicate lines that step's second prune_lane.sh appends to outputs.md5 are removed.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m13; L=$O/lanes.log
for s in "e:tm_m13c tm_m13t_e4" "c2:du_m13_c2d4" "du:du_m13 du_m12"; do
  step=${s%%:*}; while ! grep -q "#### $step done" $L 2>/dev/null; do sleep 20; done
  for n in ${s#*:}; do [ -d $O/$n ] && bash $D/repo/npnr/tools/prune_lane.sh $O/$n | sed "s|$D/||" >> $O/prune_watch.log; done
done
while [ ! -e $O/lanes.done ]; do sleep 20; done
for f in $O/*/outputs.md5; do awk '!seen[$0]++' $f > $f.tmp && mv $f.tmp $f; done
echo "dedup done $(date -u +%T)" >> $O/prune_watch.log
