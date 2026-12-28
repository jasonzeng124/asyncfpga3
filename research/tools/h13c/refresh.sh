#!/bin/bash
# refresh.sh -- pick up new routes (rcache table routes, FASM-EQUAL Dynamatic rebuilds), floor them, aggregate.
# ALL=1: re-floor every route (after a floor.py change).
H=/tmp/bot/tmp/h13c; cd $H || exit 1
GB=/tmp/bot/tmp/wt_h13c/research/data/gapbreak/gapbreak.tsv
KT=/tmp/bot/tmp/wt_h13c/research/data/v34/table_v341b/kernel_table.tsv
timeout 900 python3 bin/addroutes.py $(cat kernels_all.txt) > addroutes.log 2>&1
grep -v "^MISSING.*\(not in rcache\|not rebuilt\)" addroutes.log
if [ "${ALL:-0}" = 1 ]; then cp list_floor_all.txt list_new.txt
else awk '{f="'$H'/out/"$1"_"$2"_s"$3".json"; if((getline x < f) <= 0) print; close(f)}' list_floor_all.txt > list_new.txt; fi
echo "new rows: $(wc -l < list_new.txt)"
[ -s list_new.txt ] && nice -n 5 timeout 3000 python3 bin/runfloors.py list_new.txt 4 | grep -v "^rc=0"
grep "^ours" list_new.txt | while read s k sd d m f; do [ "$(head -c3 $d/cyc.txt 2>/dev/null)" = "== " ] && echo "$s $k $sd $d $m $f"; done > list_meas_new.txt
[ -s list_meas_new.txt ] && FLOOR_TAG=_meas FLOOR_ARGS="--band 0.2305 --cellband CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30" \
  nice -n 5 timeout 3000 python3 bin/runfloors.py list_meas_new.txt 4 | grep -v "^rc=0"
python3 bin/agg.py out routes_all.tsv $GB table_all.tsv routes_all_out.tsv --kt $KT --loops-out loops_all.tsv
for x in 10 20 50; do python3 bin/agg.py out routes_all.tsv $GB neg/table_negx$x.tsv neg/routes_negx$x.tsv --neg-execs-x $x --kt $KT | head -1; done
awk -F'\t' 'NR>1 && $9!="OK"{print "STATUS", $1,$2,$3,$9}' routes_all_out.tsv
python3 bin/reading.py table_all.tsv > reading.txt; cat reading.txt
