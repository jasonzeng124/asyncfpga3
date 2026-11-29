#!/usr/bin/env bash
# rule_static_route.sh SPEC HWDIR XRAYSDF GRAPHDIR OUTCMP -- the four sizing-rule variants on one built route and their
# comparison (research/tools/corner/rule_static.sh, rule_static_cmp.py; research/JOURNAL.md 2026-11-29): base = the
# flow's rule with flow v13's environment (AUTO_GUARD_E=0.90,1.10), then
#   m36   CA_CELL_BAND=m36 (CARRY4 / F7F8 at board item 36's band, carried to each rule corner; was SLOW_MAX)
#   rel   CA_CHAIN_BAND_REL=0.02 at AUTO_RULE_CORNERS "0.21 0.32" (the chains 0.02 below the rest at every corner)
#   both  the two together
# against the critical cycle of GRAPHDIR (the route's timed event graph at the flow column, p_corner.sh's
# WORK/eventgraph).  Writes OUTCMP (rule_static_cmp.py's lines; "# K_S: ..." when the base rule fails); work in
# OUTCMP.work (removed at the end, but for the logs).  Used by rule_static_all.sh (local) and the farm's corner_v10b / c.
set -uo pipefail
SPEC=$1; H=$2; X=$3; G=$4; OC=$5
R=$(cd "$(dirname "$0")/../../.." && pwd)
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1); KS=${K}_$S
W=$OC.work; rm -rf "$W"; mkdir -p "$W"
AUTO_GUARD_E=0.90,1.10 "$R/research/tools/corner/rule_static.sh" "$SPEC" "$H" "$X" "$W/base" > "$W/base.log" 2>&1
AUTO_GUARD_E=0.90,1.10 CA_CELL_BAND=m36 "$R/research/tools/corner/rule_static.sh" "$SPEC" "$H" "$X" "$W/m36" > "$W/m36.log" 2>&1
AUTO_GUARD_E=0.90,1.10 CA_CHAIN_BAND_REL=0.02 AUTO_RULE_CORNERS="0.21 0.32" \
  "$R/research/tools/corner/rule_static.sh" "$SPEC" "$H" "$X" "$W/rel" > "$W/rel.log" 2>&1
AUTO_GUARD_E=0.90,1.10 CA_CELL_BAND=m36 CA_CHAIN_BAND_REL=0.02 AUTO_RULE_CORNERS="0.21 0.32" \
  "$R/research/tools/corner/rule_static.sh" "$SPEC" "$H" "$X" "$W/both" > "$W/both.log" 2>&1
if [ -s "$W/base/o/rule_0.vh" ]; then
  python3 "$R/research/tools/corner/rule_static_cmp.py" "$W/base/o/rule_0.vh" "$W/m36/o/rule_0.vh" "$W/rel/o/rule_0.vh" \
    "$W/both/o/rule_0.vh" --graph "$G" --name "$KS" > "$OC.tmp" 2>&1 && mv "$OC.tmp" "$OC"
else
  echo "# $KS: the base rule failed ($(tail -n1 "$W/base.log" | cut -c1-150))" > "$OC"
fi
[ -s "$OC" ] || echo "# $KS: no comparison ($(tail -n1 "$OC.tmp" 2>/dev/null | cut -c1-150))" > "$OC"
rm -rf "$W"/*/ca "$W"/*/hw "$W"/*/r
