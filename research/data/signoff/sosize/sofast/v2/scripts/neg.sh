#!/usr/bin/env bash
# neg.sh NAME HWDIR K SPEC FACTOR "CORNERS" [GLS] -- the vertex NEG: the route's four-value xray.sdf with the port-A uco
# chains scaled by FACTOR (scale.py: every IOPATH of the chain cells and every INTERCONNECT into them, all four values),
# the sign-off re-run on it (so.sh, each corner in CORNERS), and with GLS=1 the vertex GLS (vtx.sh) at each corner on the
# same scaled SDF. Out: /tmp/bot/tmp/sof/neg/NAME_fFACTOR/
set -uo pipefail
T=/tmp/bot/tmp/sof/tools; n=$1 HW=$2 K=$3 SP=$4 F=$5 CS=$6 G=${7:-0}
O=/tmp/bot/tmp/sof/neg/${n}_f$F; mkdir -p $O
[ -s $O/xray.sdf ] || python3 $T/scale.py /tmp/bot/tmp/sof/res/$n/xray.sdf $O/xray.sdf $F > $O/scale.txt 2>&1 || { echo "scale FAILED"; cat $O/scale.txt; exit 1; }
for c in $CS; do
  [ -s $O/so/$c/$c.tsv ] || $T/so.sh $n $HW $K $SP $O/xray.sdf $O/so "$c"
  [ "$G" = 1 ] && $T/vtx.sh $n $HW $K $O/vtx $c $O/xray.sdf v1_$c
done
exit 0
