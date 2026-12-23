#!/bin/bash
# verdicts_post.sh BAROUT -- the verdict line (bench_gate.sh's verdict code, scripts/verdict.py) on both sides' run.log
# of every route of BAROUT/bar.tsv, with expected values compiled from the C (research/tools/suite/oracle.sh, or
# oracle_mem.sh with ORACLE_RUNS=2 + ORACLE_MEMOUT for a benchvec file), never from a run. Writes BAROUT/verdicts.tsv.
set -u
O=$1; S=/tmp/bot/tmp/genfast; WB=$S/wtb; X=$S/oracle; mkdir -p $X
: > $O/verdicts.tsv
while read -r n k tb extra; do
  [ -s $O/$n/n/run.log ] || continue
  if [ ! -s $X/$k.exp ]; then
    if head -1 $S/vec/$k.hex | grep -q '^// benchvec'; then
      ( cd $WB && ORACLE_RUNS=2 ORACLE_MEMOUT=$X/$k.memexp research/tools/suite/oracle_mem.sh $k $S/vec/$k.hex ) > $X/$k.exp 2> $X/$k.err
    else
      ( cd $WB && research/tools/suite/oracle.sh $k < $S/vec/$k.hex ) > $X/$k.exp 2> $X/$k.err
    fi
  fi
  me=""; [ -s $X/$k.memexp ] && me=$X/$k.memexp
  vb=$(cd $O/$n/b && python3 $S/scripts/verdict.py $X/$k.exp run.log "VERDICT: EQUIVALENT" "$me" "" 2>&1 | tail -1)
  vn=$(cd $O/$n/n && python3 $S/scripts/verdict.py $X/$k.exp run.log "VERDICT: EQUIVALENT" "$me" "" 2>&1 | tail -1)
  st=SAME; [ "$vb" = "$vn" ] || st=DIFFERS
  printf '%s\t%s\t%s\t%s\n' "$n" "$st" "$vb" "$vn" >> $O/verdicts.tsv
done < $S/bar_ours_all.txt
