#!/usr/bin/env bash
# reg5.sh -- regression of the gen_cover code (dyn38 memories + ICBUF wake-parity order) on the stage-1..3 routes,
# against the vvp references kept in /tmp/bot/speed/gen (stage 3's reg3/run.sh, same plusargs)
set -u
S=$SHARED/helpers/gen_cover; R=$S/reg5; G=$S/wt/research/data/speed/gen; X=/tmp/bot/speed/gen
export TMPDIR=$S/tmp
cd $R
( # quadrec s4 x8 ship, full judge
bash $G/build.sh $X/d1/env/netlist_split.v $R/q > q_build.log 2>&1
( cd $R/q && GENSIM_BENCH_SRC=/tmp/bot/repo/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=/tmp/bot/speed/cvc/inputs/vec.hex +TBATCH=60000 +TEND=2000000000 > full.log 2> time.txt )
cmp -s $R/q/full.log $X/d1/env/vvp_full_ref_run.log && echo "q SAME" >> verdicts.txt || echo "q DIFF" >> verdicts.txt ) &
QPID=$!
# fibcall s1 (Dynamatic, memories none): 3 sweep periods, judge38
FB=/tmp/bot/vtest_out/dyn_1/runs/dyn38/fibcall_s1
$S/scripts/gen_dyn.sh $FB $R/fib > fib_build.log 2>&1
for pm in 6880:0 6855:0 6880:1; do p=${pm%%:*}; m=${pm##*:}
  $S/scripts/run_dyn.sh $FB $R/fib $p $m $R/fib_out > /dev/null 2>&1
  v=DIFF; cmp -s $R/fib_out/p${p}_m$m.log $X/routes/fib/ref/p${p}_m$m.log && v=SAME
  j=DIFF; cmp -s $R/fib_out/p${p}_m$m.judge $X/routes/fib/ref/p${p}_m$m.judge && j=SAME
  echo "fib p$p m$m log $v judge $j" >> verdicts.txt
done
# binary_search s1 draw 1, full judge
bash $G/build.sh $X/routes/bs1/draw_1/netlist_split.v $R/bs1 > bs1_build.log 2>&1
( cd $R/bs1 && GENSIM_BENCH_SRC=/tmp/bot/speed/gen/wt2/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$X/routes/bs1/o/vec.hex +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 > run.log 2> time.txt )
cmp -s $R/bs1/run.log $X/routes/bs1/draw_1/vvp_ref.log && echo "bs1 SAME" >> verdicts.txt || echo "bs1 DIFF" >> verdicts.txt
# horner s2 x8 ship, 3 runs judge (source path normalised as stage 3 did)
bash $G/build.sh $X/routes/hor2s/env/netlist_split.v $R/hor > hor_build.log 2>&1
( cd $R/hor && GENSIM_BENCH_SRC=/tmp/bot/speed/gen/wt3/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$X/routes/hor2s/vec.hex +TBATCH=60000 +TEND=2000000000 > run.log 2> time.txt )
cmp -s $R/hor/run.log $X/routes/hor2s/vref/run.log && echo "hor SAME" >> verdicts.txt || echo "hor DIFF" >> verdicts.txt
wait $QPID
echo DONE >> verdicts.txt
