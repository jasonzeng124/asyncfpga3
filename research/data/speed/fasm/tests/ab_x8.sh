#!/bin/bash
# ab_x8.sh: the x8 route's FASM through f2f_one.sh, textX x1 (TC npnr_a21's image fasm) then antlr x3 (fasm410 build), CPU 47
cd /tmp/bot/tmp/fasm_tmp; export TMPDIR=/tmp/bot/tmp/fasm_tmp TC=${SHARED:?}/research_tc/npnr_a21
export FASM_ANTLR_PY=${SHARED:?}/research_tc/fasm410/lib/python
r=x8_varshift; f=routes/$r/varshift_bench_gen.fasm
for arm in textx antlr antlr antlr; do
  n=$(ls -d ab/$r/${arm}_* 2>/dev/null | wc -l)
  line=$(taskset -c 47 scripts/f2f_one.sh "$f" ab/$r/${arm}_$n $arm)
  echo "$r $line" >> ab/results.txt
done
echo "x8 done $(date -u +%FT%TZ)" >> ab/results.txt
