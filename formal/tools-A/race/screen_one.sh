#!/bin/bash
# $1 = spec; $2 = output root
SPEC=$1; R=$2; NM=$(basename $SPEC .spec); O=$R/$NM; mkdir -p $O
[ -f $O/row.txt ] && exit 0   # (formal/tools-A/race/screen_one.sh: was /tmp/a-work/nb3/one.sh)
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain} RS=${RS:-/tmp/a-work/rs} DRAW_DOUT=23000 BQ_LANE=nb_$NM

nice -n 5 bash /tmp/bot/repo/formal/tools-B/auto/suite/v10screen.sh $SPEC $O > $O/screen.log 2>&1
M=$O/rs/j/w/m; [ -f $M/net.json ] || M=$O/mt/w/m
if [ -f $M/net.json ]; then b=$(unset XRAY_DB; NAME=$NM bash /tmp/bot/repo/formal/tools-A/race/bandscreen.sh $M $O/bs 2>&1 | tail -1); else b="$NM | no decode"; fi
echo "$(cat $O/screen.txt 2>/dev/null) || $b" > $O/row.txt
