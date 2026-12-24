#!/bin/bash
# measband.sh LIST WID OUTROOT -- the board's measured-band GLS of routes that ran on silicon, for per-call time against
# the board (research/tools/suite/board_lat_cmp.py). BOARD-QUEUE item 62's follow-up: four seeds of one kernel on
# silicon separate the route's share of the model error from the kernel's. LIST: board_rebuild.sh specs, one path per
# line; each route is rebuilt byte for byte first (board_rebuild.sh: the spec's sdf and trimmed fasm md5s, else no
# run), then judged once by research/tools/margin/margin_gate.sh at `meas` (LUT / routing / chains 0.2305, CARRY4 0.365,
# F7 0.32, FF 0.40, RAMB18 0.30; no scatter -- the same point as item 59's comparison, research/data/twoport/
# item59_board_vs_gls.txt) with bench_gate.sh's own batch limit (GATE_TBATCH 1.2 ms: margin_gate.sh's 60 us would call a
# long memory call a HANG). Vectors and oracle as board_suite.sh (memory kernels: oracle_mem.sh, ORACLE_RUNS=2,
# GATE_MEMEXP). Appends "K  SEED  <verdict line>" to OUTROOT/rows_WID.tsv; the gate's files in OUTROOT/run/K_S/meas.
# A route with a row in any rows_*.tsv is skipped (resume). Same skeleton as splitcorner.sh.
set -uo pipefail
LIST=$1; WID=$2; OR=$3
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OR/bq" "$OR/run"; OR=$(cd "$OR" && pwd)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
[ -n "$CASE" ] || { echo "measband: no vector block in suite_one.sh"; exit 2; }
while read -r SPEC; do
  [ -n "$SPEC" ] || continue
  K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
  grep -qP "^\Q$K\E\t$S\t" "$OR"/rows_*.tsv 2>/dev/null && continue
  HW=$OR/bq/hw/bq_${K}_$S; D=${K}_bench_gen; WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
  if ! { grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt" 2>/dev/null &&
         [ "$(md5sum < "$HW/$D.sdf" 2>/dev/null | cut -c1-8)" = "$WS" ]; }; then
    SL=$(( WID % ${RB_SLOTS:-3} )); LD=${RB_LOCKDIR:-/tmp/bot/rb_locks}; mkdir -p "$LD"
    ( cd "$R" && PNR_TIMEOUT=${PNR_TIMEOUT:-3600} BQ_RUNS=$OR/bq BQ_LANE=mb_$WID \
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
  v=$( [ -n "$ME" ] && export GATE_MEMEXP=$ME
       GATE_TBATCH=${GATE_TBATCH:-1200000} "$R/research/tools/margin/margin_gate.sh" "$HW" "$K" "$R/$V" "$W/exp.txt" "$W/meas" meas < /dev/null 2>&1 )
  printf '%s\t%s\t%s\n' "$K" "$S" "$(echo "$v" | tail -1 | cut -c1-200)" >> "$OR/rows_$WID.tsv"
done < "$LIST"
echo "measband worker $WID done"
