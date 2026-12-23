#!/bin/bash
# runtime_ab.sh NAME KERNEL REPS TBATCH [EXTRA_PLUSARGS] -- the run alone on envs/NAME, the same delays.bin and plusargs,
# alternated b n n0 nb b n n0 nb ... REPS times:
#   b  = the baseline binary of the bar (one unit, -O1)        n  = the split binary of the bar (model.o -O1 + tables -O1)
#   n0 = split with the model at -O0 (tables -O1; built here)  nb = the gs_bind variant (var_bind/: the runtime's val / DLY
#        static as in the one-unit build, the model's unit gets them from gs_bind; model -O1; built here)
# prints each side's user-time median / min / max, whether all run.logs were identical, the model compile times.
set -u
N=$1; K=$2; REP=$3; TB=$4; EX=${5:-}; S=/tmp/bot/tmp/genfast; O=$S/rt_ab/$N; GEN=$S/wt/research/data/speed/gen; VB=$S/var_bind
rm -rf $O; mkdir -p $O; cd $O
export GENSIM_BENCH_SRC=$S/wt/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$S/wt/cells/gls/ps/tb_ps.v
python3 -I $GEN/gen_sim.py code $S/envs/$N/netlist_split.v g > gen.log 2>&1
python3 -I $VB/gen_sim.py code $S/envs/$N/netlist_split.v gb > genb.log 2>&1
cmp -s g/delays.bin gb/delays.bin || echo "WARNING: delays.bin differ between gen_sim variants"
mem=""; head -1 $S/vec/$K.hex | grep -q '^// benchvec' && mem="+MEMDUMP=1"
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$S/vec/$K.hex +TBATCH=$TB +TEND=2000000000 $mem $EX"
mk() {   # mk DIR SRCDIR GENDIR MODELOPT
  local d=$1; mkdir -p $d/m $d/b; cp $3/model_gen.c $2/rt.c $d/m/
  /usr/bin/time -f '%e %U %S %M' -o $d/model.time gcc $4 -w -c -DGS_MODEL_TU -o $d/model.o $d/m/rt.c
  cp $2/rt.c $2/rt_ext.c $2/bench.c $2/bench_dyn.c $d/b/; cp $3/net_tab.c $d/b/net_gen.c
  /usr/bin/time -f '%e %U %S %M' -o $d/tab.time gcc -O1 -w -o $d/gensim $d/b/rt.c $d/model.o -lm
}
mk n0 $GEN g -O0; mk nb $VB gb -O1
: > times.tsv
for i in $(seq $REP); do
  for side in b n n0 nb; do
    case $side in b|n) X=$(cat $S/bar_ours/$N/$side/gensim.bin);; *) X=$O/$side/gensim;; esac
    /usr/bin/time -f '%e %U %S' -o t.txt $X -d g/delays.bin $PA > run_$side.$i.log 2> /dev/null
    printf '%s\t%s\t%s\n' $side $i "$(tail -1 t.txt)" >> times.tsv
  done
done
same=$(md5sum run_*.log | awk '{print $1}' | sort -u | wc -l)
for side in b n n0 nb; do
  awk -v s=$side '$1 == s {print $4}' times.tsv | sort -n | awk -v s=$side -v n=$N '{a[NR]=$1} END {printf "%s %s user median %.3f min %.3f max %.3f (n=%d)\n", n, s, a[int((NR+1)/2)], a[1], a[NR], NR}'
done
echo "$N distinct run.log md5s over all $((REP * 4)) runs: $same; model gcc (wall user sys maxrss_kb): n0 -O0 $(cat n0/model.time); nb -O1 $(cat nb/model.time); tables: $(cat nb/tab.time)"
rm -f g/delays.bin gb/delays.bin run_*.log; rm -rf n0/b n0/m nb/b nb/m
