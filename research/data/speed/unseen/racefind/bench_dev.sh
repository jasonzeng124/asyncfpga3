#!/bin/bash
# old vs v1 vs v2 race_find on the dev input (u8b_v30/18 round 3, 80 races, N 20000), sequential, same work dir
cd $SHARED/helpers/racefind/tmp; D=dev/race_in; OLD=/tmp/bot/repo/research/tools
run() { rm -rf bw; mkdir bw; /usr/bin/time -f "%e %U %S %M" -o bw/time env CA_JOBS=$3 python3 $2/race_find.py $D/routed.json $D/arcs.tsv bw/specs 20000 > bw/race.txt 2>&1; echo $? > bw/rc; rm -rf b_$1; mv bw b_$1; echo "$1 CA_JOBS=$3 wall/user/sys/maxrss_kb $(cat b_$1/time) rc $(cat b_$1/rc) $(cmp -s b_$1/race.txt dev/race_old.txt && diff -rq b_$1/specs dev/rf_old > /dev/null && echo SAME-as-old-file || echo DIFF)"; }
run old $OLD 2; run v2 v2tools 2; run v2s v2tools 1; run v1 v1tools 2
