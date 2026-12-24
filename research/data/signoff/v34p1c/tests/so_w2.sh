#!/bin/bash
# so_w2.sh TREE NAME HWDIR DESIGN XRAY_SDF -- TREE's signoff_verdict.sh on a shipped route with v34_build.sh's exports
# (line 59, as suite_one.sh runs under the refresh); prints the verdict line
TREE=$1; NAME=$2; HW=$(readlink -f $3); D=$4; XS=$(readlink -f $5); O=/tmp/bot/tmp/c/sow2/$NAME
cd $TREE; CACHE=; eval "$(sed -n '59p' research/data/v34/v34_build.sh)"; export BDC_STORE_LOOPTOKEN_MC=1; unset AUTO_GUARD_E SUITE_CORNERS
export TC=$SHARED/research_tc/npnr_a21 TMPDIR=/tmp/bot/tmp/c2 COLUMNS=1000 PYTHONDONTWRITEBYTECODE=1
rm -rf $O; mkdir -p $O
echo "so_w2 $(date -u +%FT%TZ) $NAME tree=$TREE fasm $(md5sum < $HW/$D.fasm | cut -c1-8) sdf $(md5sum < $HW/$D.sdf | cut -c1-8)"
$TREE/research/tools/verdict/signoff_verdict.sh $HW/${D}_routed.json $XS $O > $O.txt 2> $O.err < /dev/null
echo "verdict: $(tail -1 $O.txt)"
