#!/bin/bash
# test_read.sh -- item65_read.py against stand-ins for the board's output, before any board run:
#  (1) "GLS as board": each role's board.log = the measured-band GLS run.log of that seed's rung (the GLS prints the
#      board script's BENCHRES lines), judge.txt = board_vec_judge.py on it; the same for collatz_sS_wide from the rung's
#      col_wide.hex GLS where there is one -- must print ITEM65_PASS, with the GLS's own slopes as ns_iter;
#  (2) the mock bench (board_wide.sh, i.e. board_suite.sh, with BQ_MOCK=1 BQ_SKIP_REBUILD=1: every answer right on
#      every rung, col18 and col_wide) -- must print ITEM65_FAIL, naming the negative control all1 on every seed: the
#      reader can fail;
#  (3) as (1) with edge s1's col18 board.log replaced by rung d3's (the first rung the GLS fails on col18) -- must
#      print ITEM65_FAIL naming edge s1;
#  (4) as (1) with edge s1's col_wide board.log replaced by rung d2's (which the GLS fails on col_wide) -- must print
#      ITEM65_FAIL naming edge s1 col_wide.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); O=${OE_RUNS:-/tmp/bot/runs/ouredge}; T=$O/test_read; rm -rf "$T"; mkdir -p "$T"
P=$R/research/data/ouredge/prediction.tsv
mk1() {  # mk1 GLSDIR OUTDIR
  mkdir -p "$2"; cp "$1/meas/env/run.log" "$2/board.log"
  python3 "$R/research/tools/suite/board_vec_judge.py" "$1/exp.txt" "$2/board.log" > "$2/judge.txt" 2>&1
}
mk() {  # mk ROOT ROLE SEED RUNG
  mk1 "$O/s$3/$4/gls" "$1/$2/collatz_s$3"
  [ -f "$O/s$3/$4/gls_wide/meas/env/run.log" ] && mk1 "$O/s$3/$4/gls_wide" "$1/$2/collatz_s$3_wide"
  return 0
}
while IFS=$'\t' read -r role s rung g rest; do [ "$role" = role ] && continue; mk "$T/gls" "$role" "$s" "$rung"; done < "$P"
echo "== (1) GLS as board"; python3 "$R/research/tools/ouredge/item65_read.py" "$T/gls" "$P"; echo "exit $?"
echo "== (2) mock bench"
for role in ship ke edge fail fail2 all1; do
  BQ_MOCK=1 BQ_SKIP_REBUILD=1 BQ_OUT=$T/mock/$role "$R/research/tools/ouredge/board_wide.sh" "$R/research/data/ouredge/specs/$role" \
    collatz_s1 collatz_s2 collatz_s3 collatz_s4 > "$T/mock_$role.txt" 2>&1
  echo "$role: $(tail -1 "$T/mock_$role.txt")"
done
python3 "$R/research/tools/ouredge/item65_read.py" "$T/mock" "$P" | tail -1; echo "exit ${PIPESTATUS[0]}"
echo "== (3) edge s1 given rung d3's col18 log"
cp -r "$T/gls" "$T/bad"; mk1 "$O/s1/d3/gls" "$T/bad/edge/collatz_s1"
python3 "$R/research/tools/ouredge/item65_read.py" "$T/bad" "$P" | tail -1; echo "exit ${PIPESTATUS[0]}"
echo "== (4) edge s1 given rung d2's col_wide log"
cp -r "$T/gls" "$T/badw"; mk1 "$O/s1/d2/gls_wide" "$T/badw/edge/collatz_s1_wide"
python3 "$R/research/tools/ouredge/item65_read.py" "$T/badw" "$P" | tail -1; echo "exit ${PIPESTATUS[0]}"
