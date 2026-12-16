#!/usr/bin/env bash
# board_wide.sh SPECDIR K_sS... -- research/tools/suite/board_suite.sh one spec at a time (its rebuild, col18.hex from
# suite_one.sh's case block, its judge: unchanged, into $BQ_OUT/K_sS/), then THE SAME BIT, still in
# cells/build/hw/K_bench_gen/, on a second vector file: research/data/dynsil/col_wide.hex (item 64's 16 wide calls,
# n to 0x22e7c53c; with col18's 17 they are the 33 calls item 64 called Dynamatic's edge on), into $BQ_OUT/K_sS_wide/
# (exp.txt from the C through suite_one.sh's oracle for K, board.log, judge.txt; board_vec_judge.py as board_suite.sh).
# The bit is checked against the rebuild's own report (rebuild.txt "bit XXXXXXXX") before the second file runs, so
# a bit left by another spec is never judged as this one. Lines: board_suite.sh's "K_sS: ..." and "K_sS_wide: PASS k/n"
# / "FAIL ..." / "NOT RUN (why)"; last line "board_wide: P of N col18, Q of N col_wide PASS"; exit 0 iff all passed.
# BQ_MOCK=1 BQ_SKIP_REBUILD=1 as board_suite.sh (the mock bench answers with the oracle's values; no bit check).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
SD=$(readlink -f "${1:?usage: board_wide.sh SPECDIR K_sS...}"); shift
XSDB=${XSDB:-/home/jayjay/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb}
OUT=${BQ_OUT:-$HOME/runs/bq_suite}; mkdir -p "$OUT"
VW=${OE_WIDE_VEC:-research/data/dynsil/col_wide.hex}
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
n=0; p18=0; pw=0
for KN in "$@"; do
  if [[ $KN =~ ^(.+)_s[0-9]+$ ]]; then K=${BASH_REMATCH[1]}; else K=$KN; fi
  n=$((n + 1))
  l=$(BQ_OUT=$OUT XSDB=$XSDB "$R/research/tools/suite/board_suite.sh" "$SD" "$KN" | grep -v '^board_suite: ')
  echo "$l"; [[ $l == "$KN: PASS"* ]] && p18=$((p18 + 1))
  W=$OUT/${KN}_wide; rm -rf "$W"; mkdir -p "$W"
  if [[ $l == *"NOT RUN"* ]]; then echo "${KN}_wide: NOT RUN (col18 not run)"; continue; fi
  BIT=build/hw/${K}_bench_gen/${K}_bench_gen.bit
  if [ "${BQ_SKIP_REBUILD:-0}" != 1 ]; then
    want=$(tail -1 "$OUT/$KN/rebuild.txt" | sed -n 's/.* OK .* bit \([0-9a-f]*\) .*/\1/p')
    have=$(md5sum "$R/cells/$BIT" 2>/dev/null | cut -c1-8)
    [ -n "$want" ] && [ "$want" = "$have" ] ||
      { echo "${KN}_wide: NOT RUN (bit $have is not the rebuild's ${want:-?})"; continue; }
    echo "bit $have = rebuild's" > "$W/bitcheck.txt"
  fi
  V=""; OR=""; PV=""; eval "$CASE"
  ( cd "$R" && $OR < "$VW" ) > "$W/exp.txt" 2> "$W/oracle.err" || { echo "${KN}_wide: NOT RUN (oracle: $(head -1 "$W/oracle.err"))"; continue; }
  [ "$(grep -c . "$W/exp.txt")" = "$(grep -c . "$R/$VW")" ] || { echo "${KN}_wide: NOT RUN (oracle: line count)"; continue; }
  if [ "${BQ_MOCK:-0}" = 1 ]; then
    ( cd "$R/cells" && MOCK_EXP="$W/exp.txt" MOCK_LAYOUT=0 MOCK_MEMINFO="" MOCK_MEMEXP="$W/memexp.txt" \
        tclsh hw/mock_xsdb_vec.tcl hw/xsdb_bench_vec.tcl "$BIT" "$R/$VW" 2 0x00100C00 0 0 ) > "$W/board.log" 2>&1
  else
    ( cd "$R/cells" && hw/board.sh "$XSDB" hw/xsdb_bench_vec.tcl "$BIT" "$R/$VW" 2 0x00100C00 0 0 ) > "$W/board.log" 2>&1
  fi
  python3 "$R/research/tools/suite/board_vec_judge.py" "$W/exp.txt" "$W/board.log" > "$W/judge.txt" 2>&1
  rc=$?
  echo "${KN}_wide: $(head -1 "$W/judge.txt")"
  [ "$rc" = 0 ] && pw=$((pw + 1))
done
echo "board_wide: $p18 of $n col18, $pw of $n col_wide PASS"
[ "$p18" = "$n" ] && [ "$pw" = "$n" ]
