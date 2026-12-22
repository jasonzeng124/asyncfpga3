#!/bin/bash
# collect.sh -- copy the small outputs behind REPORT.md into keep/out/ (re-runnable): per trace the call summary
# (calltrace.txt), hop-kind splits (kinds_*.txt), provenance and the annotate gate; the hop lists of the short calls
# (usqrt, crcu8) whole, and of the long calls (ns_search, crc32buf) only the traced trip's window (rawhops_trip.txt).
WD=$SHARED/helpers/valslow2; O=$WD/keep/out; mkdir -p $O
cp $WD/percall2.txt $WD/usq/results.txt $O/ 2>/dev/null; mv $O/results.txt $O/usq_results.txt
cp $WD/dyn/*.est.txt $WD/ffm/*.diff.txt $O/
trip() { awk -v a=$2 -v b=$3 '/^#/ || ($1+0 >= a && $1+0 <= b)' $1; }
for g in $WD/gls/*/; do n=$(basename $g); mkdir -p $O/$n
  cp $g/calltrace.txt $g/kinds_*.txt $g/provenance.txt $g/annotate.txt $O/$n/ 2>/dev/null
  case $n in usqrt*|crcu8*) cp $g/rawhops_c?.txt $O/$n/ ;; esac
done
for n in ns_search_s1_ke:50016:85296 crc32buf_s1_ship:43030:60670 crc32buf_s1_ffmship:1000022:1035678; do IFS=: read g a b <<< "$n"
  [ -f $WD/gls/$g/rawhops_c0.txt ] && trip $WD/gls/$g/rawhops_c0.txt $a $b > $O/$g/rawhops_trip.txt; done
cp $WD/REPORT.md $WD/keep/REPORT.md
echo "$(date -u +%FT%TZ) collect: $(find $O -type f | wc -l) files, $(du -sh $O | cut -f1)"
