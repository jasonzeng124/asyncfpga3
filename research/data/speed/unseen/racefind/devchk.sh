#!/bin/bash
# v4 race_find on the dev input (u8b_v30/18 round 3, 80 races, N 20000) vs HEAD's output file; args: CA_JOBS [python3 option, e.g. -I]
T=$SHARED/helpers/racefind/tmp; D=$T/dev/race_in; V=/tmp/bot/racefind/p3/c/research/tools; X=/tmp/bot/racefind/p3/dev4_j$1
rm -rf $X; mkdir -p $X; cd $X
/usr/bin/time -f "%e %U %S %M" -o time env CA_JOBS=$1 python3 $2 $V/race_find.py $D/routed.json $D/arcs.tsv specs 20000 > race.txt 2>&1; echo $? > rc
echo "v4 CA_JOBS=$1 python3 $2 wall/user/sys/maxrss_kb $(cat time) rc $(cat rc) $(cmp -s race.txt $T/dev/race_old.txt && diff -rq specs $T/dev/rf_old > /dev/null && echo SAME-as-old-file || echo DIFF)" >> /tmp/bot/racefind/p3/devchk.txt
