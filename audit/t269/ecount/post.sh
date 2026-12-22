#!/bin/bash
# T269 ecount: after a build: shipped sizes (own sizer's last round + spec trims, compared with the farm record) and
# corner_audit raw + 0.772/1.155 at the three corners.  usage: post.sh NAME SPEC FARM_AUTO_DIR IT
E=/tmp/bot/t269/ecount; N=$1; SP=$2; FA=$3; IT=$4
cd $E
until grep -q DONE logs/$N.log 2>/dev/null; do sleep 20; done
grep -q "MATCH$" logs/$N.log || { echo "$N: sdf MISMATCH, not measured" >> logs/post.txt; exit 0; }
python3 -I mk_sizes.py $N $SP $FA $IT out/$N/sizes_shipped.vh >> logs/post.txt 2>&1
CAP=2 ./ca_run.sh $N $E/out/$N/sizes_shipped.vh "fastmin meas slowmax" "1.0,1.0 0.772,1.155" > logs/ca_$N.nohup 2>&1
echo "$N: corner runs done $(date -u +%H:%M)" >> logs/post.txt
