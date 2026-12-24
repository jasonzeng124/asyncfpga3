#!/usr/bin/env bash
# reg_s5.sh GEN OUT -- the stage 1-4 regression with the generator in GEN against the stored vvp references:
# fibcall s1 x3 (Dynamatic), binary_search s1 draw 1 full judge, horner s2 x8 ship, quadrec s4 x8 full judge, and stage 4's
# fill s1 x3 / loop_path s1 x3 (Dynamatic memories).  One line per comparison in OUT/verdicts.txt.
set -u
export GEN=$1; O=$2; mkdir -p $O; S=$SHARED/helpers/gen_s5; C=$SHARED/helpers/gen_cover; X=/tmp/bot/speed/gen
export TMPDIR=$S/tmp; cd $O; : > verdicts.txt
FB=/tmp/bot/vtest_out/dyn_1/runs/dyn38/fibcall_s1
GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$FB/host/dynsil_ps7.v GENSIM_DYN_MEM=$FB/gls/dyn38_mem.v $GEN/build.sh $FB/gls/netlist_baked.v $O/fib > fib_build.log 2>&1
for pm in 6880:0 6855:0 6880:1; do p=${pm%%:*}; m=${pm##*:}
  R=$S/wt $S/scripts/run_dyn.sh $FB $O/fib $p $m $O/fib_out > /dev/null 2>&1
  v=DIFF; cmp -s $O/fib_out/p${p}_m$m.log $X/routes/fib/ref/p${p}_m$m.log && v=SAME
  j=DIFF; cmp -s $O/fib_out/p${p}_m$m.judge $X/routes/fib/ref/p${p}_m$m.judge && j=SAME
  echo "fibcall_s1 p$p m$m log $v judge $j" >> verdicts.txt
done
one() {  # stage 4: name B VVPDIR period meta
  local n=$1 B=$2 RD=$3 p=$4 m=$5
  [ -x $O/g_$n/gensim ] || GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=$B/gls/dyn38_mem.v $GEN/build.sh $B/gls/netlist_baked.v $O/g_$n > $O/g_$n.log 2>&1
  R=$C/wt $S/scripts/run_dyn.sh $B $O/g_$n $p $m $O/gs_$n > /dev/null 2>&1
  echo "$n p$p m$m: log $(cmp -s $RD/p${p}_m$m.log $O/gs_$n/p${p}_m$m.log && echo SAME || echo DIFF) judge $(cmp -s $RD/p${p}_m$m.judge $O/gs_$n/p${p}_m$m.judge && echo SAME || echo DIFF) dumps $(diff -r $RD/mem_p${p}_m$m $O/gs_$n/mem_p${p}_m$m >/dev/null && echo SAME || echo DIFF)" >> verdicts.txt
}
for pm in 9605:0 9580:0 9580:2; do one fill_s1 $C/dyn/fill_s1 $C/ref_fill/vvp ${pm%%:*} ${pm##*:}; done
for pm in 9930:0 9905:0 9905:1; do one loop_path_s1 $C/dyn/loop_path_s1 $C/ref_lp/vvp ${pm%%:*} ${pm##*:}; done
bash $GEN/build.sh $X/routes/bs1/draw_1/netlist_split.v $O/bs1 > bs1_build.log 2>&1
( cd $O/bs1 && GENSIM_BENCH_SRC=/tmp/bot/speed/gen/wt2/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$X/routes/bs1/o/vec.hex +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 > run.log 2> time.txt )
cmp -s $O/bs1/run.log $X/routes/bs1/draw_1/vvp_ref.log && echo "binary_search_s1 full judge SAME" >> verdicts.txt || echo "binary_search_s1 full judge DIFF" >> verdicts.txt
bash $GEN/build.sh $X/routes/hor2s/env/netlist_split.v $O/hor > hor_build.log 2>&1
( cd $O/hor && GENSIM_BENCH_SRC=/tmp/bot/speed/gen/wt3/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$X/routes/hor2s/vec.hex +TBATCH=60000 +TEND=2000000000 > run.log 2> time.txt )
cmp -s $O/hor/run.log $X/routes/hor2s/vref/run.log && echo "horner_s2_x8 SAME" >> verdicts.txt || echo "horner_s2_x8 DIFF" >> verdicts.txt
bash $GEN/build.sh $X/d1/env/netlist_split.v $O/q > q_build.log 2>&1
( cd $O/q && GENSIM_BENCH_SRC=/tmp/bot/repo/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=/tmp/bot/speed/cvc/inputs/vec.hex +TBATCH=60000 +TEND=2000000000 > full.log 2> time.txt )
cmp -s $O/q/full.log $X/d1/env/vvp_full_ref_run.log && echo "quadrec_s4_x8 full judge SAME" >> verdicts.txt || echo "quadrec_s4_x8 full judge DIFF" >> verdicts.txt
echo DONE >> verdicts.txt
