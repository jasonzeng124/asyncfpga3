#!/bin/bash
# mkedge.sh FORM K S FARMTASKDIR [RUNG] -- the farm edge task's rung (default: its EDGE rung, result.txt) rebuilt from
# the rebuilt route (keep/rebuild.sh's $WD/bq/K_sS) with the farm's own rung trims (FARMTASKDIR/rungs/RUNG.txt), by
# research/tools/ouredge/mkrung.sh; the trimmed fasm md5 must equal the farm's rows.tsv entry for that rung.
set -uo pipefail
WD=$SHARED/helpers/valslow2; F=$1; K=$2; S=$3; T=$4
R=${5:-$(sed -n 's/.* edge=\([^ ]*\) .*/\1/p' $T/result.txt)}
cd $WD/wt
SPEC=research/data/validation/specs/$F/${K}_s$S.spec
export TMPDIR=/tmp/bot/tmp/valslow2 KE_D=${K}_bench_gen OE_TC=$SHARED/research_tc/npnr_a18
H=$WD/rung/${K}_s$S/$R; rm -rf $H; mkdir -p $H
research/tools/ouredge/mkrung.sh $SPEC $WD/bq/${K}_s$S/hw/bq_${K}_$S $T/rungs/$R.txt $H > $H.log 2>&1
want=$(awk -F'\t' -v r=$R '$1==r {print $5; exit}' $T/rows.tsv)
got=$(sed -n 's/.*fasm \([0-9a-f]*\).*/\1/p' $H/md5.txt)
echo "$(date -u +%FT%TZ) $K s$S rung $R fasm got=$got farm=$want $( [ -n "$got" ] && [ "$got" = "$want" ] && echo MATCH || echo MISMATCH)" | tee -a $WD/rung.log
