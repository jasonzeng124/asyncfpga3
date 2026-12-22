#!/bin/bash
# queue.sh LIST OUTROOT TAG -- one worker: take the next unclaimed line "round band" of LIST (claim = mkdir), run
# cmpab.sh OLD=$WD/wto NEW=$WD/wt on /tmp/bot/speed/rule/rounds/<round> at <band> into OUTROOT/<round>_<band>.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_walk
L=$1; O=$2; TAG=$3; mkdir -p "$O/claim"
export TMPDIR=/tmp/bot/tmp/rule_walk
while read -r r b; do
  [ -n "$r" ] || continue
  n=${r/\//_}_$b
  mkdir "$O/claim/$n" 2>/dev/null || continue
  SBS=${SBS:-0} "$WD/tools/cmpab2.sh" "$WD/wto" "$WD/wt" "/tmp/bot/speed/rule/rounds/$r" "$b" "$O/$n" "$TAG" > "$O/claim/$n/log" 2>&1
done < "$L"
