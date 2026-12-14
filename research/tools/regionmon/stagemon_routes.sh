#!/usr/bin/env bash
# stagemon_routes.sh LIST WID OUTROOT -- the per-storage bundling monitor (gen_stage_mon.py, via stagemon.sh) on a list
# of board specs (one spec path per line), at bench_gate.sh's corners ${SM_COLS:-max min worst}, run side by side, with
# the monitor's negative controls (STAGEMON_CTRL=1; SM_CTRL=0 drops them).  Audit T264 (2026-12-14): a board item on
# the flow v29 composition's routes needs a bundling check at every storage stage, not only at fork-output links.
# Rebuild and oracle as research/tools/corner/splitcorner.sh (rebuild to the spec's sdf, else REBUILD-FAILED; the
# suite_one.sh vector block; memory kernels through oracle_mem.sh and GATE_MEMEXP).
# Appends one line per route to OUTROOT/rows_WID.tsv:
#   K  SEED  <col>: <stagemon_sum.py's "stages" line> | <its "latch" line> | <its "controls" line> | <bench verdict>   for each corner
# and keeps every corner's sum / gen files in OUTROOT/run/K_S/<col>/.  A route with a row in any rows_*.tsv is skipped.
set -uo pipefail
LIST=$1; WID=$2; OR=$3
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OR/bq" "$OR/run"; OR=$(cd "$OR" && pwd)
COLS=(${SM_COLS:-max min worst})
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
[ -n "$CASE" ] || { echo "stagemon_routes: no vector block in suite_one.sh"; exit 2; }
while read -r SPEC; do
  [ -n "$SPEC" ] || continue
  K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
  grep -qP "^\Q$K\E\t$S\t" "$OR"/rows_*.tsv 2>/dev/null && continue
  HW=$OR/bq/hw/bq_${K}_$S; D=${K}_bench_gen; WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
  if ! { grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt" 2>/dev/null &&
         [ "$(md5sum < "$HW/$D.sdf" 2>/dev/null | cut -c1-8)" = "$WS" ]; }; then
    SL=$(( WID % ${RB_SLOTS:-3} )); LD=${RB_LOCKDIR:-/tmp/bot/rb_locks}; mkdir -p "$LD"
    ( cd "$R" && PNR_TIMEOUT=${PNR_TIMEOUT:-3600} BQ_RUNS=$OR/bq BQ_LANE=sm_$WID \
        flock "$LD/rb_$SL.lock" research/tools/suite/board_rebuild.sh "$SPEC" ) > "$OR/bq/${K}_$S.rebuild.txt" 2>&1 < /dev/null
  fi
  if ! grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt"; then
    printf '%s\t%s\tREBUILD-FAILED %s\n' "$K" "$S" "$(tail -1 "$OR/bq/${K}_$S.rebuild.txt" | cut -c1-120)" >> "$OR/rows_$WID.tsv"
    continue
  fi
  W=$OR/run/${K}_$S; mkdir -p "$W"
  V=""; OC=""
  read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
  ME=""
  if head -1 "$R/$V" | grep -q '^// benchvec'; then
    ( cd "$R" && ORACLE_RUNS=2 ORACLE_MEMOUT="$W/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
      > "$W/exp.txt" 2> "$W/oracle.err" || { printf '%s\t%s\tNO-ORACLE\n' "$K" "$S" >> "$OR/rows_$WID.tsv"; continue; }
    ME=$W/memexp.txt
  else
    ( cd "$R" && $OC < "$V" ) > "$W/exp.txt" 2> "$W/oracle.err" &&
      [ "$(grep -c . "$W/exp.txt")" = "$(grep -c . "$R/$V")" ] || { printf '%s\t%s\tNO-ORACLE\n' "$K" "$S" >> "$OR/rows_$WID.tsv"; continue; }
  fi
  for c in "${COLS[@]}"; do
    ( [ "${SM_CTRL:-1}" = 1 ] && export STAGEMON_CTRL=1
      [ -n "$ME" ] && export GATE_MEMEXP=$ME
      "$R/research/tools/regionmon/stagemon.sh" "$HW" "$D" "$R/$V" "$W/exp.txt" "$c" "$W/${c/:/_}" ) > "$W/${c/:/_}.out" 2>&1 < /dev/null &
  done
  wait
  row="$K	$S"
  for c in "${COLS[@]}"; do
    f=$W/${c/:/_}/sum_${c/:/_}.txt
    if [ -s "$f" ] && grep -q ' stages: ' "$f"; then
      row="$row	$c: $(grep ' stages: ' "$f" | cut -d' ' -f3- | cut -c1-300) | $(grep ' latch: ' "$f" | cut -d' ' -f3-) | $(grep ' controls: ' "$f" | cut -d' ' -f3-) | $(grep ' verdict: ' "$f" | cut -d' ' -f3- | cut -c1-80)"
    else
      row="$row	$c: NO-MONITOR $(tail -1 "$W/${c/:/_}/gen_${c/:/_}.txt" 2>/dev/null | cut -c1-120) $(tail -1 "$W/${c/:/_}.out" | cut -c1-120)"
    fi
    rm -rf "$W/${c/:/_}/env"/*/run_baked.vvp "$W/${c/:/_}/env"/*/gate.vvp 2>/dev/null
  done
  echo "$row" >> "$OR/rows_$WID.tsv"
done < "$LIST"
echo "stagemon_routes worker $WID done"
