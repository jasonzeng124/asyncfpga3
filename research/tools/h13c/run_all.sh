#!/bin/bash
# re-floor everything + negative controls + Dynamatic --amb-fwd sensitivity (helper h13c)
cd /tmp/bot/tmp/h13c
ALL=1 bin/refresh.sh > refresh_all.log 2>&1
FLOOR_OUT=neg FLOOR_TAG=_plant FLOOR_ARGS="--neg-plant-ps 1000" timeout 900 python3 bin/runfloors.py neg/list_v2.txt 2 | grep -v "^rc=0"
FLOOR_OUT=neg FLOOR_TAG=_drop FLOOR_ARGS="--neg-drop-group ulink_n57" timeout 900 python3 bin/runfloors.py neg/l_o.txt 1 | grep -v "^rc=0"
FLOOR_OUT=neg FLOOR_TAG=_drop FLOOR_ARGS="--neg-drop-group buffer2_outs" timeout 900 python3 bin/runfloors.py neg/l_d.txt 1 | grep -v "^rc=0"
for f in neg/*_plant.txt neg/*_drop.txt; do echo "== $f"; grep -A2 '^loop' $f | cut -c1-300; done > neg/summary.txt
grep '^dyn ' list_new.txt > list_ambfwd.txt
FLOOR_OUT=out_ambfwd FLOOR_ARGS="--amb-fwd" timeout 2400 python3 bin/runfloors.py list_ambfwd.txt 4 | grep -v "^rc=0"
echo RUN_ALL_DONE $(date -u +%FT%TZ)
