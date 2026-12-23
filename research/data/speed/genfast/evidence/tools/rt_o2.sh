#!/bin/bash
# rt_o2.sh NAME KERNEL REPS TBATCH [EXTRA] -- the split binary with the model at -O2 (n2) vs the bar's n (model -O1) and b
set -u
N=$1; K=$2; REP=$3; TB=$4; EX=${5:-}; S=/tmp/bot/tmp/genfast; O=$S/rt_o2/$N; GEN=$S/wt/research/data/speed/gen
rm -rf $O; mkdir -p $O; cd $O
export GENSIM_BENCH_SRC=$S/wt/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$S/wt/cells/gls/ps/tb_ps.v
python3 -I $GEN/gen_sim.py code $S/envs/$N/netlist_split.v g > gen.log 2>&1
mem=""; head -1 $S/vec/$K.hex | grep -q '^// benchvec' && mem="+MEMDUMP=1"
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$S/vec/$K.hex +TBATCH=$TB +TEND=2000000000 $mem $EX"
mkdir -p n2/m n2/b; cp g/model_gen.c $GEN/rt.c n2/m/
/usr/bin/time -f '%e %U %S %M' -o n2/model.time gcc -O2 -w -c -DGS_MODEL_TU -o n2/model.o n2/m/rt.c
cp $GEN/rt.c $GEN/rt_ext.c $GEN/bench.c $GEN/bench_dyn.c n2/b/; cp g/net_tab.c n2/b/net_gen.c
gcc -O1 -w -o n2/gensim n2/b/rt.c n2/model.o -lm
: > times.tsv
for i in $(seq $REP); do
  for side in b n n2; do
    case $side in b|n) X=$(cat $S/bar_ours/$N/$side/gensim.bin);; *) X=$O/$side/gensim;; esac
    /usr/bin/time -f '%e %U %S' -o t.txt $X -d g/delays.bin $PA > run_$side.$i.log 2> /dev/null
    printf '%s\t%s\t%s\n' $side $i "$(tail -1 t.txt)" >> times.tsv
  done
done
same=$(md5sum run_*.log | awk '{print $1}' | sort -u | wc -l)
for side in b n n2; do
  awk -v s=$side '$1 == s {print $4}' times.tsv | sort -n | awk -v s=$side -v n=$N '{a[NR]=$1} END {printf "%s %s user median %.3f min %.3f max %.3f (n=%d)\n", n, s, a[int((NR+1)/2)], a[1], a[NR], NR}'
done
echo "$N distinct run.log md5s: $same; model gcc -O2 (wall user sys maxrss_kb): $(cat n2/model.time)"
rm -f g/delays.bin run_*.log; rm -rf n2/b n2/m
