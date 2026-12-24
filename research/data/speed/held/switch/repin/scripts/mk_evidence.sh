#!/bin/bash
# mk_evidence.sh NAME OUTDIR... -- one text file per check: the run's task / result / cmp / cache / shim summary, verbatim
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/dynrepin; N=$1; shift
{ for O in "$@"; do
    echo "######## $O"
    for f in run.txt task.txt result_line.txt result.txt resume.txt cache.txt edge.txt cmp.txt; do
      [ -s $WD/out/$O/$f ] && { echo "=== $f"; cat $WD/out/$O/$f; }; done
    [ -s $WD/out/$O/cache_use.txt ] && echo "=== cache_use.txt: $(grep -c '^cache' $WD/out/$O/cache_use.txt) cache, $(grep -c '^run' $WD/out/$O/cache_use.txt) run; cached: $(grep '^cache' $WD/out/$O/cache_use.txt | cut -d' ' -f2,3 | tr '\n' ',')"
    [ -s $WD/out/$O/shim_calls.log ] && { echo "=== vvp / iverilog calls (PATH shims)"; python3 $WD/scripts/shim_summary.py $WD/out/$O/shim_calls.log; }
    [ -s $WD/out/$O/edge_keep/timing.tsv ] && { echo "=== gensim build (gls/timing.tsv)"; cat $WD/out/$O/edge_keep/timing.tsv; }
  done; } > $WD/keep/evidence/$N.txt
echo "$WD/keep/evidence/$N.txt: $(wc -l < $WD/keep/evidence/$N.txt) lines"
