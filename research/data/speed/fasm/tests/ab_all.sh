#!/bin/bash
# ab_all.sh CPU ROUTE... : per route, textx x1 then antlr x3, on one CPU; one line per run into ab/results.txt
cd /tmp/bot/tmp/fasm_tmp; export FASM_ANTLR_PY=/tmp/bot/tmp/fasm_tmp/pkg TMPDIR=/tmp/bot/tmp/fasm_tmp
C=$1; shift
for r in "$@"; do
  f=$(ls routes/$r/*_bench_gen.fasm | head -1)
  for arm in textx antlr antlr antlr; do
    n=$(ls -d ab/$r/${arm}_* 2>/dev/null | wc -l)
    line=$(taskset -c $C scripts/f2f_one.sh "$f" ab/$r/${arm}_$n $arm)
    echo "$r $line" >> ab/results.txt
  done
done
echo "lane $C done $(date -u +%FT%TZ)" >> ab/results.txt
