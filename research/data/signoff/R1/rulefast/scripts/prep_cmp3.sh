#!/bin/bash
# prep_cmp3.sh SPEC BQ K SEED NAME [MODES] (R1 pass: cmp_rule3.sh)
# prep_cmp.sh SPEC BQ K SEED NAME -- cmp_rule.sh on a rebuilt route; when the rebuild was not the spec's (no untrimmed copy:
# board_rebuild stopped at its sdf check), the route as built is used untrimmed: routed.untrimmed.json = routed.json and a
# spec copy with TRIMS=- (recorded in cmp/NAME/route.txt)
RF=/tmp/bot/tmp/rf; SPEC=$1; BQ=$RF/$2; K=$3; S=$4; N=$5; H=$BQ/hw/bq_${K}_$S; RD=$BQ/r/bq_${K}_$S; D=${K}_bench_gen
mkdir -p $RF/cmp/$N
if [ -s "$H/${D}_routed.untrimmed.json" ]; then
  echo "route as spec: $(tail -n 2 $BQ/rebuild.txt | tr '\n' ' ')" > $RF/cmp/$N/route.txt; SP=$SPEC
else
  [ -s "$H/${D}_routed.json" ] && [ -s "$RD/xray.sdf" ] || { echo "NO ROUTE: $(tail -n 2 $BQ/rebuild.txt | tr '\n' ' ')" > $RF/cmp/$N/route.txt; exit 0; }
  cp "$H/${D}_routed.json" "$H/${D}_routed.untrimmed.json"
  SP=$RF/cmp/$N/spec_untrimmed.spec; sed 's/^TRIMS=.*/TRIMS=-/' "$SPEC" > "$SP"
  echo "route REBUILT, not the spec's (used untrimmed, TRIMS=-): $(tail -n 1 $BQ/rebuild.txt)" > $RF/cmp/$N/route.txt
fi
$RF/bin/cmp_rule3.sh "$SP" "$H" "$RD" $RF/cmp/$N ${6:-SJK}
