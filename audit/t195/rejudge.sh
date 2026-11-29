#!/usr/bin/env bash
# T195: research's own judge re-run offline on each board.log (expectations regenerated as board_suite.sh does).
R=/tmp/bot/wt-r; KD=/tmp/bot/t195/res/results/2026-11-29-item44-suite-v10/kernels; O=/tmp/bot/t195/rj
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
for d in ${ONLY:-$KD/*/}; do K=$(basename $d); W=$O/$K; rm -rf $W; mkdir -p $W
  V=""; OR=""; PV=""; eval "$CASE"
  MEMV=0; head -1 "$R/$V" | grep -q '^// benchvec' && MEMV=1
  if [ "$MEMV" = 1 ]; then ( cd "$R" && ORACLE_RUNS=2 ORACLE_MEMOUT="$W/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) > "$W/exp.txt" 2> "$W/oracle.err"
  else ( cd "$R" && $OR < "$V" ) > "$W/exp.txt" 2> "$W/oracle.err"; fi
  python3 "$R/research/tools/suite/board_vec_judge.py" "$W/exp.txt" "$d/board.log" $([ "$MEMV" = 1 ] && echo "$W/memexp.txt") > "$W/judge.txt" 2>&1
  a=$(head -1 $W/judge.txt); b=$(head -1 $d/judge.txt)
  echo "$K mem=$MEMV offline: $a | board: $b $([ "$a" = "$b" ] && echo SAME || echo DIFF)"
done
