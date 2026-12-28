#!/bin/bash
# cmp_route.sh NAME [CORNER] -- HEAD vs patched bench_sta.py on a rebuilt route's env (benchclk3); one TSV row
N=$1; C=${2:-smax}; B=/tmp/bot/tmp/bc3; D=$B/sta/$N
K=$(awk '{print $2}' $D/status.txt); S=$(awk '{print substr($3,2)}' $D/status.txt)
RJ=$B/bq/hw/bq_${K}_$S/${K}_bench_gen_routed.json
taskset -c ${CPU:-16} python3 $B/head/cells/gls/ps/bench_sta.py $D/$C $RJ --period 12000 > $D/bs_head_$C.txt 2>&1
taskset -c ${CPU:-16} python3 /tmp/bot/tmp/wt_bc3/cells/gls/ps/bench_sta.py $D/$C $RJ --period 12000 > $D/bs_new_$C.txt 2>&1
h=$(grep '^BENCHSTA' $D/bs_head_$C.txt); n=$(grep '^BENCHSTA' $D/bs_new_$C.txt)
same=DIFF; [ -n "$h" ] && [ "$h" = "$n" ] && same=SAME
ex=$(grep -o 'on the synchronous part of an async-tainted cone: FF [0-9]*, PS7 [0-9]*, async-reset release [0-9]*\|async pins [0-9]*\|worst need of the async-tainted part .*' $D/bs_new_$C.txt | tr '\n' ';')
ha=$(grep -o 'async pins [0-9]*' $D/bs_head_$C.txt)
printf '%s\t%s\t%s\t%s\t%s\tHEAD %s\t%s\t%s\n' "$N" "$C" "$same" "${h#BENCHSTA }" "${n#BENCHSTA }" "$ha" "$ex" "$(head -1 $D/rebuild.log | grep -o 'sdf [0-9a-f]*, trimmed fasm [0-9a-f]*')"
