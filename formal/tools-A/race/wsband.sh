#!/bin/bash
# wsband.sh OUTDIR K -- B's weaksweep (race-only adversary on the weakest steer) at the MEASURED band:
# w/m = the rebuild's decode with bs/band/m's band-pinned net.json; exp / pairs from rs/j (as A87's brhash_s1 etc.)
O=$1; K=$2; W=$O/wsband; mkdir -p $W/w/m
for f in $O/rs/j/w/m/*; do b=$(basename $f); case $b in net.json|net.simx|simx) ;; *) ln -sf $f $W/w/m/$b;; esac; done
cp $O/bs/band/m/net.json $W/w/m/net.json; cp $O/rs/j/exp.txt $O/rs/j/pairs.txt $W/
bash /tmp/bot/repo/formal/tools-B/auto/weaksweep.sh $W $K > $W/ws.log 2>&1; tail -1 $W/ws.log
