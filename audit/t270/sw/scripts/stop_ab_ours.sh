#!/bin/bash
# stop_ab_ours.sh OUT -- audit T270 sw: OUR shipped judge path at the chain tree (margin_gate.sh meas -> bench_gate.sh ->
# gensim.sh), as edge_task.sh's judge() runs it, on memsum s1 x2's rungs ke1 (the reference's FIRST_FAIL) and ke (EDGE),
# META 0, once with GATE_STOP_FIRST=1 (edge_task.sh's setting) and once without (every other caller).  The route is
# rebuilt as gs_task.sh does (board_rebuild.sh, INPLACE=1), the rungs by mkrung.sh from the reference's trims (fasm md5
# checked), EXP / MEMEXP = gs_task's own (kept from my gs_task e2e run), TBATCH = that run's (134496).
set -uo pipefail
O=$(mkdir -p "$1" && cd "$1" && pwd)
R=/tmp/bot/t270/sw/wt; SPEC=$R/research/data/tripfuse/board_cutall/memsum_s1.spec; REF=$R/research/data/speed/gen/suite/ref2/memsum_s1_x2.ref
E2=/tmp/bot/t270/sw/tmp/e2e/gs_memsum; EXP=$E2/exp.txt; ME=$E2/memexp.txt; TB=134496; K=memsum
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18; unset NEXTPNR_ASYNC_GRAPH
export KE_D=${K}_bench_gen KE_K=$K OE_TC=$TC   # as gs_task.sh line 79 sets them for mkrung.sh
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh"); V=""
read -r V _ <<< "$(eval "$CASE"; echo "$V x")"; echo "vector $V"
BQ=$O/bq; HW=$BQ/hw/bq_${K}_1; t0=$(date +%s)
( cd "$R" && BQ_RUNS=$BQ BQ_LANE=gsab research/tools/suite/board_rebuild.sh "$SPEC" > "$O/rebuild.txt" 2>&1 < /dev/null )
tail -1 "$O/rebuild.txt"; echo "rebuild $(( $(date +%s) - t0 )) s"
for r in ke1 ke; do
  mkdir -p "$O/g/$r"; sed -n "s/^trim $r //p" "$REF" > "$O/g/$r/trims.txt"
  ( cd "$R" && research/tools/ouredge/mkrung.sh "$SPEC" "$HW" "$O/g/$r/trims.txt" "$O/h/$r" ) > "$O/g/$r/mkrung.txt" 2>&1
  echo "rung $r: $(cat "$O/h/$r/md5.txt" 2>/dev/null) (reference: $(grep "^rungmd5 $r " "$REF"))"
  for st in 1 0; do
    Y=$O/v/${r}_stop$st; mkdir -p "$Y"; t0=$(date +%s)
    ( cd "$R" && export GATE_MEMEXP=$ME
      if [ $st = 1 ]; then export GATE_STOP_FIRST=1; else unset GATE_STOP_FIRST; fi
      GATE_PLUSARGS= GATE_TBATCH=$TB research/tools/margin/margin_gate.sh "$O/h/$r" "$K" "$R/$V" "$EXP" "$Y/meas" meas < /dev/null 2>&1 | tail -1 ) > "$Y/verdict.txt"
    echo "$r GATE_STOP_FIRST=$st ($(( $(date +%s) - t0 )) s): $(head -1 "$Y/verdict.txt" | cut -c1-230)"
    grep -E '^(BENCHRES|BENCHSTOP|RAMB18|BENCHSUMMARY)' "$Y/meas/env/run.log" 2>/dev/null | cut -c1-200 > "$Y/lines.txt"
  done
  a=$O/v/${r}_stop1/lines.txt; b=$O/v/${r}_stop0/lines.txt
  n=$(grep -c '^BENCHRES' "$a"); echo "$r: stop1 BENCHRES lines $n, stop0 $(grep -c '^BENCHRES' "$b"); first $n BENCHRES lines identical: $(cmp -s <(grep '^BENCHRES' "$a") <(grep '^BENCHRES' "$b" | head -"$n") && echo yes || echo NO); BENCHSTOP: $(grep -c '^BENCHSTOP' "$a")"
done
find "$O" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name '*.bit' -o -name '*.frames' -o -name 'delays*.bin' -o -name gensim -o -name 'net_gen.c' \) -delete 2>/dev/null
find "$O" -type d \( -name fid -o -name gls_cache -o -name gensim_cache \) -prune -exec rm -rf {} + 2>/dev/null
for w in $(git -C "$R" worktree list --porcelain | sed -n "s#^worktree \($O/bq/.*\)#\1#p"); do git -C "$R" worktree remove --force "$w" && echo "removed lane worktree $w"; done
rm -rf "$O/bq"
