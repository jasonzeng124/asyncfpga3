#!/bin/bash
# so_w.sh TREE NAME HWDIR DESIGN XRAY_SDF -- TREE's signoff_verdict.sh on a shipped route; prints its verdict line and W rows
TREE=$1; NAME=$2; HW=$3; D=$4; XS=$5; O=/tmp/bot/tmp/c/sow/$NAME
export TC=$SHARED/research_tc/npnr_a21 TMPDIR=/tmp/bot/tmp/c2 COLUMNS=1000 PYTHONDONTWRITEBYTECODE=1
rm -rf $O; mkdir -p $O
echo "so_w $(date -u +%FT%TZ) $NAME tree=$TREE fasm $(md5sum < $HW/$D.fasm | cut -c1-8) sdf $(md5sum < $HW/$D.sdf | cut -c1-8)"
$TREE/research/tools/verdict/signoff_verdict.sh $HW/${D}_routed.json $XS $O > $O.txt 2> $O.err < /dev/null
echo "verdict: $(tail -1 $O.txt)"
