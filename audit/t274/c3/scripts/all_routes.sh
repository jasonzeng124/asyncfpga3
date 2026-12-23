#!/usr/bin/env bash
# all_routes.sh -- per route, CPU 50: HEAD xray_delay.py + patched (xray_both.sh), my inserter on HEAD's output,
# coverage.py, and patched-vs-mine DI line comparison (kernel / harness instances).
B=/tmp/bot/t274/c3; export XRAY_DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7
for R in $B/work/routes/o_*; do
  n=$(basename $R | sed 's/_8eb763d9_.*//; s/^o_//'); J=$(ls $R/hw/*_routed.json)
  [ -f $R/x/pat.sdf ] || CPU=50 $B/scripts/xray_both.sh $R > $R/x_both.log 2>&1
  rm -f $R/x/mine.sdf; taskset -c 50 python3 $B/scripts/myins.py $J $R/x/head.sdf $R/x/mine.sdf > $R/x/mine.log 2>&1
  taskset -c 50 python3 $B/scripts/coverage.py $J $R/x/mine.sdf $n > $R/x/cov.txt 2>&1
  for f in mine pat; do awk '/\(INSTANCE/{i=$0} /IOPATH DI/{print i" | "$0}' $R/x/$f.sdf | sed 's/  */ /g' | sort > $R/x/di_$f.txt; done
  dk=$(diff $R/x/di_mine.txt $R/x/di_pat.txt | grep '^[<>]' | grep -c 'bridge_i\\\.udut\\\.'); dh=$(diff $R/x/di_mine.txt $R/x/di_pat.txt | grep -c '^[<>]')
  echo "== $n | $(grep -h 'cache r/xray' $R/x_both.log) | $(grep -h 'pat minus' $R/x_both.log) | DI lines pat $(wc -l < $R/x/di_pat.txt) mine $(wc -l < $R/x/di_mine.txt) | differing lines: kernel $dk all $dh"
  grep -v "NO-TWIN e.g." $R/x/cov.txt
done
echo ALLDONE
