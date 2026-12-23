#!/bin/bash
# splitcorner.sh LIST WID OUTROOT -- the owner's corner sanity check (PROGRAM.md, "Owner, 2026-12-01: an occasional
# corner sanity check, not a gate"): every race of a shipped route timed with BOTH racing paths at one prjxray corner,
# and a derate between them -- the data path slower, the delay line faster. Not a gate; once per flow version, on its
# seed-1 routes. One full-stack gate run per point (research/tools/eventgraph/bench_gate.sh env: the netlist decoded
# from the bits, the prjxray SDF, fid, the kernel's gate vectors, answers from the C oracle, the runt monitor on), with
#   * every arc of every cell type (LUT, routing, CARRY4, MUXF7/F8, slice FF, RAMB18, DSP) at band X: one corner for
#     the whole die, no within-die scatter (the derate stands in for it);
#   * the matched delay lines (every bd_delay chain LUT, research/tools/band_inst_list.py's regex, as dieshift.sh) and
#     the wires into them at band XC, faster than X.
# A band b is fast_min + b (slow_max - fast_min) per arc; with dieshift.sh's rho (delay / slow_max = 0.314 + 0.686 b,
# LUT and routing) the default points are a 10 % derate:
#   slow  X 1.0    (SLOW_MAX)           XC 0.854  the lines at 0.900 of the rest's slow-max delay
#   fast  X 0.046  (1.10 x FAST_MIN)    XC 0.0    the lines at FAST_MIN, the rest 10 % slower
# SC_POINTS="name:X:XC ..." overrides them. LIST: board_rebuild.sh specs, one path per line; each is rebuilt byte for
# byte first (board_rebuild.sh: the spec's sdf and trimmed fasm md5s, else no run), as corner_routes.sh rebuilds.
# Memory kernels (a "// benchvec" vector file): oracle_mem.sh with ORACLE_RUNS=2 and GATE_MEMEXP, as board_suite.sh.
# Appends one line per route to OUTROOT/rows_WID.tsv:  K  SEED  name=<bench_gate verdict line>  for each point.
# A point at x >= 0.5 (the slow point) takes the WHOLE netlist's verdict at a 24 ns bench clock (whole_rejudge.sh):
#   name=<whole verdict> | whole netlist, 24 ns; gsplit 12 ns: <gsplit verdict, cut>   (2026-12-12, audit T261 Q5).
# Work: OUTROOT/bq (builds; worktree lane sc_WID), OUTROOT/run/K_S/{exp.txt, NAME/{gate.out, chains.band}}.
# A route with a row in any rows_*.tsv is skipped (resume).
set -uo pipefail
LIST=$1; WID=$2; OR=$3
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OR/bq" "$OR/run"; OR=$(cd "$OR" && pwd)
PTS=(${SC_POINTS:-slow:1.0:0.854 fast:0.046:0.0})
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
[ -n "$CASE" ] || { echo "splitcorner: no vector block in suite_one.sh"; exit 2; }
while read -r SPEC; do
  [ -n "$SPEC" ] || continue
  K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
  grep -qP "^\Q$K\E\t$S\t" "$OR"/rows_*.tsv 2>/dev/null && continue
  HW=$OR/bq/hw/bq_${K}_$S; D=${K}_bench_gen; WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
  if ! { grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt" 2>/dev/null &&
         [ "$(md5sum < "$HW/$D.sdf" 2>/dev/null | cut -c1-8)" = "$WS" ]; }; then
    SL=$(( WID % ${RB_SLOTS:-3} )); LD=${RB_LOCKDIR:-/tmp/bot/rb_locks}; mkdir -p "$LD"
    ( cd "$R" && PNR_TIMEOUT=${PNR_TIMEOUT:-3600} BQ_RUNS=$OR/bq BQ_LANE=sc_$WID \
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
  for p in "${PTS[@]}"; do
    IFS=: read -r NM X XC <<< "$p"; P=$W/$NM; mkdir -p "$P"
    BI=""
    python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "$XC" "$P/chains.band" \
      > "$P/chains.log" 2>&1 && BI=@$P/chains.band
    ( export GLS_SDF_FIELD=band GLS_SDF_BAND=$X GATE_RUNTS=1
      [ -n "$BI" ] && export GLS_SDF_BAND_INST=$BI
      [ -n "$ME" ] && export GATE_MEMEXP=$ME
      "$R/research/tools/eventgraph/bench_gate.sh" "$HW" "$D" "$P" "$R/$V" "$W/exp.txt" env ) > "$P/gate.out" 2>&1 < /dev/null &
  done
  wait
  # A point at x >= 0.5 (the slow point) is judged on the WHOLE netlist at a 24 ns bench clock (whole_rejudge.sh), its
  # gsplit verdict kept beside it.  Why (audit T261 Q5, 2026-12-12): there gsplit's clocked harness misses its own 12 ns
  # setup, and three slow-point FAILs (ipow s1, image_resize s1, share_test_1 s1) were the harness's -- share_test_1's
  # traced to bench_o_ack set in a state its RTL never reaches -- so gsplit's slow PASSes were unverified too.  The whole
  # netlist does catch an o_req edge without a level (the audit's negative control).  About 4x gsplit's wall.
  # (Since benchclk, v34, bench_gate.sh runs the bench and gsplit at bench_sta.py's period, so the gsplit verdict is no
  # longer at 12 ns; whole_rejudge.sh refuses 24 ns if the point's bench needs more: benchclk3, audit T273 B3-4.)
  for p in "${PTS[@]}"; do
    IFS=: read -r NM X XC <<< "$p"
    awk -v x="$X" 'BEGIN { exit !(x >= 0.5) }' || continue
    "$R/research/tools/corner/whole_rejudge.sh" "$W/$NM" "$R/$V" 24000 > "$W/$NM/whole.out" 2>&1 < /dev/null &
  done
  wait
  row="$K	$S"
  for p in "${PTS[@]}"; do
    IFS=: read -r NM X XC <<< "$p"
    nc=$(sed -n 's/^# \([0-9]*\) cells.*/\1/p' "$W/$NM/chains.band" 2>/dev/null)
    v=$(tail -1 "$W/$NM/gate.out" | cut -c1-200)
    if [ -f "$W/$NM/whole.out" ]; then
      wv=$(tail -1 "$W/$NM/whole.out" | cut -c1-200)
      bp=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\) .*/\1/p' "$W/$NM/env/bench_sta.txt" 2>/dev/null | tail -1)
      case $wv in PASS*|FAIL*) v="$wv | whole netlist, 24 ns; gsplit at the bench period ${bp:-NA} ps: $(echo "$v" | cut -c1-60)";;
                  *) v="$v | whole netlist: NO VERDICT ($(echo "$wv" | cut -c1-60))";; esac
    fi
    row="$row	$NM(x $X, lines $XC, ${nc:-0} line cells)=$v"
  done
  echo "$row" >> "$OR/rows_$WID.tsv"
done < "$LIST"
echo "splitcorner worker $WID done"
