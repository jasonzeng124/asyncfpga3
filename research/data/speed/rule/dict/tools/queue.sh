#!/bin/bash
# queue.sh LIST OUTROOT TAG -- one worker: take the next unclaimed line "round band" of LIST (claim = mkdir), run
# cmpab2.sh OLD=$WD/wt NEW=$WD/wtn on /tmp/bot/speed/rule/rounds/<round> at <band> into OUTROOT/<round>_<band>.
# SBS=1: OLD and NEW side by side (2 cores a worker).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_dict
L=$1; O=$2; TAG=$3; mkdir -p "$O/claim"
export TMPDIR=/tmp/bot/tmp/rule_dict
OLD=${OLD:-$WD/wt}; NEW=${NEW:-$WD/wtn}
while read -r r b; do
  [ -n "$r" ] || continue
  n=${r/\//_}_$b
  mkdir "$O/claim/$n" 2>/dev/null || continue
  SBS=${SBS:-0} "$WD/tools/cmpab2.sh" "$OLD" "$NEW" "/tmp/bot/speed/rule/rounds/$r" "$b" "$O/$n" "$TAG" > "$O/claim/$n/log" 2>&1
done < "$L"
