#!/usr/bin/env bash
# rule_static_all.sh CRROOT OUTROOT [SEED] -- the sizing-rule variants of research/tools/corner/rule_static.sh on every
# route of the corner restatement (research/tools/corner/launch.sh's CRROOT) with placer seed SEED (default 1), as each
# route's flow-column run finishes: base = the flow's rule with flow v13's environment (AUTO_GUARD_E=0.90,1.10), then
#   m36   CA_CELL_BAND=m36 (CARRY4 / F7F8 at board item 36's band, carried to each rule corner; was SLOW_MAX)
#   rel   CA_CHAIN_BAND_REL=0.02 at AUTO_RULE_CORNERS "0.21 0.32" (the chains 0.02 below the rest at every corner,
#         where the rule now puts them at 0.20 against the rest at 0.20 and 0.31)
#   both  the two together
# and research/tools/corner/rule_static_cmp.py against the route's critical cycle at the flow column
# (CRROOT/pc/K_S_worst/eventgraph: the P the headline reports).  One OUTROOT/K_S.cmp per route; copied to
# $SHARED/local_corner/rs_s$SEED when set (a requeue wipes /tmp).  Polls until every route of that seed has one, or
# its row says the route failed.  Builds nothing.
set -uo pipefail
CR=$(cd "$1" && pwd); OUT=$2; SEED=${3:-1}
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
SH=""; [ -n "${SHARED:-}" ] && [ -d "$SHARED" ] && { SH=$SHARED/local_corner/rs_s$SEED; mkdir -p "$SH"; cp -n "$SH"/*.cmp "$OUT"/ 2>/dev/null; }
SKIP=" $(awk -F'\t' '{print $1 "_" $2}' "$CR/rows_skip.tsv" 2>/dev/null | tr '\n' ' ') "
while :; do
  left=0
  for spec in "$R"/research/data/corner/specs_v10/*_s"$SEED".spec; do
    K=$(sed -n 's/^K=//p' "$spec" | head -1); KS=${K}_$SEED
    [ -s "$OUT/$KS.cmp" ] && continue
    case $SKIP in *" $KS "*) continue;; esac
    G=$CR/pc/${KS}_worst/eventgraph; X=$CR/pc/${KS}_worst/xray.sdf; H=$CR/bq/hw/bq_$KS
    if grep -qP "^\Q$K\E\t$SEED\t.*(REBUILD-FAILED|worst=NA)" "$CR"/rows_[0-9]*.tsv 2>/dev/null; then
      echo "# $KS: no flow-column run (its corner row: $(grep -hP "^\Q$K\E\t$SEED\t" "$CR"/rows_[0-9]*.tsv | head -1 | cut -c1-120))" > "$OUT/$KS.cmp"
      continue
    fi
    if ! { grep -q 'period P = [0-9]' "$G/check.txt" 2>/dev/null && [ -s "$X" ] && [ -f "$H/${K}_bench_gen_routed.json" ]; }; then
      left=$((left + 1)); continue
    fi
    W=$OUT/w/$KS; rm -rf "$W"; mkdir -p "$W"
    AUTO_GUARD_E=0.90,1.10 "$R/research/tools/corner/rule_static.sh" "$spec" "$H" "$X" "$W/base" > "$W/base.log" 2>&1
    AUTO_GUARD_E=0.90,1.10 CA_CELL_BAND=m36 "$R/research/tools/corner/rule_static.sh" "$spec" "$H" "$X" "$W/m36" > "$W/m36.log" 2>&1
    AUTO_GUARD_E=0.90,1.10 CA_CHAIN_BAND_REL=0.02 AUTO_RULE_CORNERS="0.21 0.32" \
      "$R/research/tools/corner/rule_static.sh" "$spec" "$H" "$X" "$W/rel" > "$W/rel.log" 2>&1
    AUTO_GUARD_E=0.90,1.10 CA_CELL_BAND=m36 CA_CHAIN_BAND_REL=0.02 AUTO_RULE_CORNERS="0.21 0.32" \
      "$R/research/tools/corner/rule_static.sh" "$spec" "$H" "$X" "$W/both" > "$W/both.log" 2>&1
    if [ -s "$W/base/o/rule_0.vh" ]; then
      python3 "$R/research/tools/corner/rule_static_cmp.py" "$W/base/o/rule_0.vh" "$W/m36/o/rule_0.vh" "$W/rel/o/rule_0.vh" \
        "$W/both/o/rule_0.vh" --graph "$G" --name "$KS" > "$OUT/$KS.cmp.tmp" 2>&1 && mv "$OUT/$KS.cmp.tmp" "$OUT/$KS.cmp"
    else
      echo "# $KS: the base rule failed ($(tail -n1 "$W/base.log" | cut -c1-150))" > "$OUT/$KS.cmp"
    fi
    [ -n "$SH" ] && cp "$OUT/$KS.cmp" "$SH/" 2>/dev/null
    rm -rf "$W"/*/ca "$W"/*/hw "$W"/*/r
  done
  [ "$left" = 0 ] && break
  sleep 120
done
echo "rule_static_all: done, $(ls "$OUT"/*.cmp | wc -l) routes"
