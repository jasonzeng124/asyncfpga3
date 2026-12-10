#!/bin/bash
# glsval.sh SPEC NEWTREE OUTROOT -- the faster GLS (research/data/glsfast/glsfast.patch) against today's, on one route
# (owner 2026-12-03 20:35: "the faster GLS gives the same verdict and the same per-call times as today's on the suite's
# current routes, checked on every kernel before it replaces the old one").  SPEC: a board_rebuild.sh spec; the route
# is rebuilt byte for byte first (as research/tools/corner/measband.sh: spec's sdf and trimmed fasm md5s, else no
# run).  Then ONE m50 draw (research/tools/corner/bench_gate_m50.sh, the flow's draw, K = 10000 + 100 * seed + 1,
# GATE_RUNTS=1, the suite's vectors / oracle / GATE_MEMEXP) three times on the same route: in this tree (old), then in
# NEWTREE (this tree + glsfast.patch) twice -- new1 makes the route's GLS cache, new2 reads it.  Compared: the verdict
# line, and every BENCH* / RUNT* / MEMPORT* / RAMB18 line of run.log (per-call results, cycles, latencies, runts, the
# arrays, the RAM checks).  Appends to OUTROOT/rows.tsv:
#   K  SEED  same1  same2  t_old_s  t_new1_s  t_new2_s  verdict(old)
# same1 / same2 = IDENTICAL or DIFFERENT (new1 / new2 against old).
set -uo pipefail
SPEC=$1; NT=$(cd "$2" && pwd); OR=$3
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OR/bq" "$OR/run"; OR=$(cd "$OR" && pwd)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
HW=$OR/bq/hw/bq_${K}_$S; D=${K}_bench_gen; WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1)
row() { printf '%s\t%s\t%s\n' "$K" "$S" "$*" >> "$OR/rows.tsv"; }
# a route built after bdc/mem.py's memory-port fix (flow v18 on, an INPLACE=1 spec: mk_board_specs.py --inplace) rebuilds
# with board_rebuild.sh itself (rebuild_prefix.sh's header); older routes in rebuild_prefix.sh's pre-fix tree, as before
if grep -q '^INPLACE=1' "$SPEC"; then
  BQ_RUNS=$OR/bq BQ_LANE=gv "$R/research/tools/suite/board_rebuild.sh" "$SPEC" > "$OR/bq/${K}_$S.rebuild.txt" 2>&1 < /dev/null
else
  "$R/research/tools/rebuild_prefix.sh" "$SPEC" "$OR/bq" gv > "$OR/bq/${K}_$S.rebuild.txt" 2>&1 < /dev/null
fi
grep -q "board_rebuild: $K seed $S OK" "$OR/bq/${K}_$S.rebuild.txt" && [ "$(md5sum < "$HW/$D.sdf" | cut -c1-8)" = "$WS" ] \
  || { row "REBUILD-FAILED $(tail -1 "$OR/bq/${K}_$S.rebuild.txt" | cut -c1-120)"; exit 0; }
W=$OR/run/${K}_$S; mkdir -p "$W"
V=""; OC=""
read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
ME=""
if head -1 "$R/$V" | grep -q '^// benchvec'; then
  ( cd "$R" && ORACLE_RUNS=2 ORACLE_MEMOUT="$W/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
    > "$W/exp.txt" 2> "$W/oracle.err" || { row "NO-ORACLE"; exit 0; }
  ME=$W/memexp.txt
else
  ( cd "$R" && $OC < "$V" ) > "$W/exp.txt" 2> "$W/oracle.err" &&
    [ "$(grep -c . "$W/exp.txt")" = "$(grep -c . "$R/$V")" ] || { row "NO-ORACLE"; exit 0; }
fi
KD=$(( 10000 + 100 * S + 1 ))
one() {   # one TREE NAME: the draw in TREE, into W/NAME; prints its wall seconds
  local t0; t0=$(date +%s)
  ( cd "$1" && [ -n "$ME" ] && export GATE_MEMEXP=$ME
    GATE_RUNTS=1 research/tools/corner/bench_gate_m50.sh "$HW" "$D" "$W/$2" "$R/$V" "$W/exp.txt" "$KD" < /dev/null 2>&1 | tail -1 ) > "$W/$2.verdict"
  echo $(( $(date +%s) - t0 ))
}
lines() { grep -E '^(BENCH|RUNT|MEMPORT|RAMB18)' "$W/$1/env/run.log" 2>/dev/null; }
same() { if [ -s "$W/old/env/run.log" ] && cmp -s <(lines old) <(lines "$1") && cmp -s "$W/old.verdict" "$W/$1.verdict"; then echo IDENTICAL; else echo DIFFERENT; fi; }
t0=$(one "$R" old); t1=$(one "$NT" new1); t2=$(one "$NT" new2)
row "$(same new1)	$(same new2)	$t0	$t1	$t2	$(cut -c1-160 "$W/old.verdict")"
for n in old new1 new2; do lines "$n" | md5sum | cut -c1-12 > "$W/$n.lines.md5"; rm -rf "$W/$n/env/"*.vvp; done
