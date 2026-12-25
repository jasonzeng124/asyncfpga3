#!/bin/bash
# keepgls.sh -- copy every finished GLS run's info, verdict, annotate summary and gen.py scaling line to keep/gls/<name>/
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/split13/keep/gls
for d in /tmp/bot/tmp/sp13x/gls_*; do
  n=$(basename $d); grep -q "^rc " $d/info.txt 2>/dev/null || continue
  mkdir -p $K/$n; cp $d/info.txt $d/verdict.txt $K/$n/; [ -f $d/band.log ] && cp $d/band.log $d/moved.band $K/$n/
  for c in max min env; do
    [ -d $d/w/$c ] || continue
    tail -4 $d/w/$c/annotate.log > $K/$n/annotate_tail.txt 2>/dev/null
    grep -h "scaled by GLS_SCALE_INST\|GLS_SDF_BAND_INST:" $d/w/$c.build.log 2>/dev/null | cut -c1-300 > $K/$n/fault_injection.txt
    grep -h "^BENCHSUMMARY\|MISMATCH\|^BENCHRES" $d/w/$c/run.log 2>/dev/null | head -40 > $K/$n/run_summary.txt
    [ -f $d/w/$c/shadow/vvp.verdict ] && cp $d/w/$c/shadow/chosen.txt $d/w/$c/shadow/gen.verdict $d/w/$c/shadow/vvp.verdict $K/$n/ 2>/dev/null
  done
done
ls $K
