#!/bin/bash
# job_opt.sh -- gcc -O0 / -O1 / -O2 on lfsrfind s1 and binary_search s1 draw 1: compile CPU, run CPU, run.log against vvp's
WD=$SHARED/helpers/gen_flow; GEN=$WD/wt/research/data/speed/gen
[ -f $WD/tmp/opt.done ] && exit 0
[ -f $WD/tmp/opt.running ] && exit 0
touch $WD/tmp/opt.running
rm -f $WD/tmp/opt/result.txt
for rt in lfsr:10101 bs1:10101; do r=${rt%:*}; k=${rt#*:}; X=$WD/tmp/opt/$r; rm -rf $X; mkdir -p $X
  D=$WD/routes/$r/gen/d$k/draw_$k
  python3 -I $GEN/gen_sim.py code $D/netlist_split.v $X > $X/gen.log 2>&1; cp $GEN/{rt.c,rt_ext.c,bench.c,bench_dyn.c} $X/
  pa=$(cd $WD/routes/$r/vvp/d$k/draw_$k && cat ../draw_$k.build.log > /dev/null; echo)
  for o in -O0 -O1 -O2; do
    /usr/bin/time -f "%e %U %S" -o $X/gcc$o.time gcc $o -w -o $X/gensim$o $X/rt.c -lm
    ME=""; [ $r = bs1 ] && ME=+MEMDUMP=1
    V=$WD/routes/$r/vec.hex
    ( cd $X && GENSIM_BENCH_SRC=$WD/wt/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$WD/wt/cells/gls/ps/tb_ps.v /usr/bin/time -f "%e %U %S" -o run$o.time \
      ./gensim$o -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$V $ME +TBATCH=1200000 +TEND=2000000000 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 > run$o.log 2> run$o.err )
    cmp -s $X/run$o.log $WD/routes/$r/vvp/d$k/draw_$k/run.log && s=IDENTICAL || s=DIFFERENT
    echo "$r d$k $o gcc $(cat $X/gcc$o.time) run $(cat $X/run$o.time) run.log-vs-vvp $s" >> $WD/tmp/opt/result.txt
  done
done
echo DONE > $WD/tmp/opt.done
