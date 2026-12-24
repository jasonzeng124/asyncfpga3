#!/bin/bash
# run_fc.sh OUTFILE [TOOLDIR] -- freq_check.py (mkfreq.py vs Dynamatic's exp-frequency-profiler) on every fixture with
# cf-level IR (cloud/fixtures/frontend + research/data/validation/fixtures/frontend), one at a time; TOOLDIR = a copy of
# research/tools/dynbuf (the negative control runs a mutated mkfreq.py from one)
R=${R:-$(cd "$(dirname "$0")/../../.." && pwd)}; export R
O=$1; TD=${2:-$R/research/tools/dynbuf}; W=${TMPDIR:-/tmp}/fcrun_$(basename $O .txt); rm -rf $W; mkdir -p $W; : > $O
cd $R
for fr in cloud/fixtures/frontend research/data/validation/fixtures/frontend; do
  for f in $fr/*/comp/cf_mem_interface_marked.mlir; do
    K=$(basename $(dirname $(dirname $f)))
    timeout 600 python3 $TD/freq_check.py $K $fr $SHARED/dynbuf_tc/bin/exp-frequency-profiler $W/$K > $W/$K.out 2>&1
    rc=$?; l=$(grep -m1 -E "^$K: (SAME|DIFFERS)" $W/$K.out)
    echo "$fr $K rc=$rc ${l:-ERROR: $(tail -1 $W/$K.out | cut -c1-160)}" | cut -c1-260 >> $O
  done
done
echo "done $(date -u +%FT%TZ): $(grep -c ': SAME' $O) SAME, $(grep -c ': DIFFERS' $O) DIFFERS, $(grep -c 'ERROR' $O) ERROR of $(grep -vc '^done' $O)" >> $O
