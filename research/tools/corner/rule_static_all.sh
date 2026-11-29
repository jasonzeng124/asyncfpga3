#!/usr/bin/env bash
# rule_static_all.sh CRROOT OUTROOT [SEED] -- the sizing-rule variants of research/tools/corner/rule_static.sh on every
# route of the corner restatement (research/tools/corner/launch.sh's CRROOT) with placer seed SEED (default 1), as each
# route's flow-column run finishes: research/tools/corner/rule_static_route.sh (the four variants base / m36 / rel /
# both and their comparison against the route's critical cycle at the flow column, CRROOT/pc/K_S_worst/eventgraph:
# the P the headline reports).  One OUTROOT/K_S.cmp per route; copied to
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
    "$R/research/tools/corner/rule_static_route.sh" "$spec" "$H" "$X" "$G" "$OUT/$KS.cmp"
    [ -n "$SH" ] && cp "$OUT/$KS.cmp" "$SH/" 2>/dev/null
  done
  [ "$left" = 0 ] && break
  sleep 120
done
echo "rule_static_all: done, $(ls "$OUT"/*.cmp | wc -l) routes"
