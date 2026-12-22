#!/bin/bash
# replay_u8v.sh -- step 3: the harness seeded exactly as dynedge38_u8v (seed = research/data/unroll8/dyn_farm/u8_K_sS/sweep_sorted.tsv
# at edd65b0e16, SEED_STA = its edge.txt cols 3-7, DYN38_J=8), verdicts = the u8v result's own sweep_sorted.tsv; also the
# uninterrupted search (no resume) on the same verdicts. Compares cache_use.txt / cache.txt / edge.txt with the farm's.
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); T=$H/../tables; CR=/tmp/bot/w/cluster/results/dynedge38_u8v; W=/tmp/bot/t267/patch; RUN=$W/runs
for x in "8 varshift_s3" "9 quadrec_s3"; do set -- $x; n=$1; t=$2
  git -C /tmp/bot/repo show edd65b0e16:research/data/unroll8/dyn_farm/u8_$t/sweep_sorted.tsv > $W/seed_$t.tsv
  git -C /tmp/bot/repo show edd65b0e16:research/data/unroll8/dyn_farm/u8_$t/edge.txt > $W/seededge_$t.txt
  STA=$(tail -1 $W/seededge_$t.txt | cut -f3-7 | tr '\t' ' ')
  rm -rf $RUN/u8v_${n}_unint $RUN/u8v_${n}_seed
  HK_TSV=$CR/$n/sweep_sorted.tsv STAS="$STA" VT=$T/tsv_table.py RESUME1=0 JS=8 $H/run_case.sh $RUN/u8v_${n}_unint > /dev/null 2>&1
  HK_TSV=$CR/$n/sweep_sorted.tsv STAS="$STA" VT=$T/tsv_table.py RESUME1=1 JS=8 SEED_ROWS=$W/seed_$t.tsv SEED_STA="$STA" $H/run_case.sh $RUN/u8v_${n}_seed > /dev/null 2>&1
  echo "task $n: cache_use.txt $(cmp -s $RUN/u8v_${n}_seed/out0/cache_use.txt $CR/$n/cache_use.txt && echo IDENTICAL || echo DIFFERS);" \
       "cache.txt $(cmp -s $RUN/u8v_${n}_seed/out0/cache.txt $CR/$n/cache.txt && echo IDENTICAL || echo DIFFERS);" \
       "edge row cols 3-15 (kernel name is a stub) $( [ "$(tail -1 $RUN/u8v_${n}_seed/out0/edge.txt | cut -f3-15)" = "$(tail -1 $CR/$n/edge.txt | cut -f3-15)" ] && echo EQUAL || echo DIFFERS);" \
       "uninterrupted asks for the result's rows: $(cmp -s <(cut -f1,2 $RUN/u8v_${n}_unint/out0/sweep/sweep_sorted.tsv) <(cut -f1,2 $CR/$n/sweep_sorted.tsv) && echo YES || echo NO);" \
       "unknown (p,m) asked: $(cat $RUN/u8v_${n}_unint/hk0/unknown 2>/dev/null | wc -l)"
done
