#!/bin/bash
# wsband.sh OUTDIR K -- B's weaksweep (race-only adversary on the weakest steer) at the MEASURED band (shard A):
# w/m = the rebuild's decode with bs/band/m's band-pinned net.json; exp / pairs from the decode dir: rs/j for a plain
# route (board_rebuild), mt for a memory route (memtask; simx also gets its memory image, as v10screen.sh does)
O=$1; K=$2; W=$O/wsband; mkdir -p $W/w/m
if [ -d $O/rs/j/w/m ]; then J=$O/rs/j; X=""; else J=$O/mt; X="--mem $O/mt/v/mem.txt --tmax 1900000000"; fi
for f in $J/w/m/*; do b=$(basename $f); case $b in net.json|net.simx|simx) ;; *) ln -sf $f $W/w/m/$b;; esac; done
cp $O/bs/band/m/net.json $W/w/m/net.json; cp $J/exp.txt $J/pairs.txt $W/
SIMX_EXTRA="$X" bash /tmp/bot/repo/formal/tools-B/auto/weaksweep.sh $W $K > $W/ws.log 2>&1; tail -1 $W/ws.log
