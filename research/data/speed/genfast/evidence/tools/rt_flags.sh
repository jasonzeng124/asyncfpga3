#!/bin/bash
# rt_flags.sh NAME KERNEL REPS TBATCH [EXTRA] -- the split binary with other code-generation flags, vs the bar's b and n:
#   nh = model + tables with -fvisibility=hidden;  np = model + tables -fno-pie, linked -no-pie
set -u
N=$1; K=$2; REP=$3; TB=$4; EX=${5:-}; S=/tmp/bot/tmp/genfast; O=$S/rt_flags/$N; GEN=$S/wt/research/data/speed/gen
rm -rf $O; mkdir -p $O; cd $O
export GENSIM_BENCH_SRC=$S/wt/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$S/wt/cells/gls/ps/tb_ps.v
python3 -I $GEN/gen_sim.py code $S/envs/$N/netlist_split.v g > gen.log 2>&1
mem=""; head -1 $S/vec/$K.hex | grep -q '^// benchvec' && mem="+MEMDUMP=1"
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$S/vec/$K.hex +TBATCH=$TB +TEND=2000000000 $mem $EX"
mk() {   # mk DIR CFLAGS LDFLAGS
  local d=$1; mkdir -p $d/m $d/b; cp g/model_gen.c $GEN/rt.c $d/m/
  gcc -O1 $2 -w -c -DGS_MODEL_TU -o $d/model.o $d/m/rt.c
  cp $GEN/rt.c $GEN/rt_ext.c $GEN/bench.c $GEN/bench_dyn.c $d/b/; cp g/net_tab.c $d/b/net_gen.c
  gcc -O1 $2 $3 -w -o $d/gensim $d/b/rt.c $d/model.o -lm
}
mk nh -fvisibility=hidden ""; mk np -fno-pie -no-pie
: > times.tsv
for i in $(seq $REP); do
  for side in b n nh np; do
    case $side in b|n) X=$(cat $S/bar_ours/$N/$side/gensim.bin);; *) X=$O/$side/gensim;; esac
    /usr/bin/time -f '%e %U %S' -o t.txt $X -d g/delays.bin $PA > run_$side.$i.log 2> /dev/null
    printf '%s\t%s\t%s\n' $side $i "$(tail -1 t.txt)" >> times.tsv
  done
done
same=$(md5sum run_*.log | awk '{print $1}' | sort -u | wc -l)
for side in b n nh np; do
  awk -v s=$side '$1 == s {print $4}' times.tsv | sort -n | awk -v s=$side -v n=$N '{a[NR]=$1} END {printf "%s %s user median %.3f min %.3f max %.3f (n=%d)\n", n, s, a[int((NR+1)/2)], a[1], a[NR], NR}'
done
echo "$N distinct run.log md5s: $same"
rm -f g/delays.bin run_*.log; rm -rf nh/b nh/m np/b np/m
