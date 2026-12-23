#!/bin/bash
# ab_one.sh NAME NETLIST VEC TBATCH OUT [extra plusargs...] -- build NETLIST with the baseline gensim.sh (wtb) and the
# patched one (wt), each into its own cache (OUT/cache_b, OUT/cache_n, unless AB_CACHE_N / AB_CACHE_B are set), run both
# binaries with bench_gate's plusargs, compare run.log / stderr (without the timing summary line).
set -u
N=$1; NET=$(readlink -f $2); VEC=$3; TB=$4; O=$5; shift 5; EXTRA="$*"
WT=/tmp/bot/tmp/genfast/wt; WB=/tmp/bot/tmp/genfast/wtb
mkdir -p $O/$N/b $O/$N/n; O=$(cd $O && pwd)
CB=${AB_CACHE_B:-$O/cache_b}; CN=${AB_CACHE_N:-$O/cache_n}; mkdir -p $CB $CN
# monitors beside the netlist are read by gen_sim (runt_mon.v): copy them into both work dirs' netlist dir? gen_sim reads beside NET
TIMEFORMAT='%R %U %S'
export GENSIM_BENCH_SRC=$WT/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$WT/cells/gls/ps/tb_ps.v
for side in b n; do
  [ $side = b ] && { T=$WB; C=$CB; } || { T=$WT; C=$CN; }
  W=$O/$N/$side; rm -f $W/timing.tsv
  { time bash $T/research/tools/eventgraph/gensim.sh build $W $NET $C > $W/build.log 2>&1 ; } 2> $W/build.time
  PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=$TB +TEND=2000000000 $EXTRA"
  ( cd $W && { time timeout ${AB_TIMEOUT:-1200} bash $T/research/tools/eventgraph/gensim.sh run . $PA > run.log 2> gensim.err ; } 2> run.time; echo $? > rc.txt )
done
cb=$(md5sum < $O/$N/b/run.log | cut -c1-12); cn=$(md5sum < $O/$N/n/run.log | cut -c1-12)
eb=$(grep -v '^gensim: ' $O/$N/b/gensim.err | md5sum | cut -c1-8); en=$(grep -v '^gensim: ' $O/$N/n/gensim.err | md5sum | cut -c1-8)
ev_b=$(grep -o '^gensim: [0-9]* events' $O/$N/b/gensim.err); ev_n=$(grep -o '^gensim: [0-9]* events' $O/$N/n/gensim.err)
st=SAME; [ "$cb" = "$cn" ] && [ "$eb" = "$en" ] && [ "$(cat $O/$N/b/rc.txt)" = "$(cat $O/$N/n/rc.txt)" ] && [ "$ev_b" = "$ev_n" ] || st=DIFFERS
printf '%s\t%s\trunlog %s %s\terr %s %s\trc %s %s\tevents %s|%s\tbuild_b %s\tbuild_n %s\trun_b %s\trun_n %s\tgcc_b %s\tgcc_n %s\n' "$N" "$st" "$cb" "$cn" "$eb" "$en" \
  "$(cat $O/$N/b/rc.txt)" "$(cat $O/$N/n/rc.txt)" "${ev_b#gensim: }" "${ev_n#gensim: }" "$(tail -1 $O/$N/b/build.time)" "$(tail -1 $O/$N/n/build.time)" \
  "$(tail -1 $O/$N/b/run.time)" "$(tail -1 $O/$N/n/run.time)" \
  "$(awk -F'\t' '$1 ~ /^gcc/ {u += $3 + $4} END {print u + 0}' $O/$N/b/timing.tsv)" "$(awk -F'\t' '$1 ~ /^gcc/ {u += $3 + $4} END {print u + 0}' $O/$N/n/timing.tsv)" | tee -a $O/ab.tsv
