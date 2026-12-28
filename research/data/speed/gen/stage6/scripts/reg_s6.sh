#!/bin/bash
# reg_s6.sh GEN OUT -- the stage 1-5 regression set with the generator in GEN (no GENSIM_PORTB) against the stored vvp
# references of the earlier helpers (paths below; the printed source paths are those helpers' strings):
#   stage 1-4 (gen_s5's reg_s5.sh): fibcall s1 x3, fill s1 x3, loop_path s1 x3 (Dynamatic), binary_search s1 draw 1 full
#   judge, horner s2 x8 ship, quadrec s4 x8 full judge;
#   stage 5 / 5b (final_s5.sh, b0_checks): dot2 / memsum / digitsum / share_test_2 s1 / share_test_2 s2 at every vvp
#   reference; stage 5's port B route (our fill x2 s1, draw 1).
# One line per comparison in OUT/verdicts.txt.
set -u
SH=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers
export GEN=$1; O=$2; mkdir -p $O; S=$SH/gen_s5; C=$SH/gen_cover; X=/tmp/bot/speed/gen
export TMPDIR=/tmp/bot/tmp/gen_s6; mkdir -p $TMPDIR; cd $O; : > verdicts.txt; unset GENSIM_PORTB
RR=/tmp/bot/runs/gen_s6/wt_run      # judge38.py
run_dyn() {   # B SIM P M OD TBSRC
  local B=$1 SIM=$2 P=$3 MS=$4 OD=$5 TBS=$6
  local NW TCM L M; NW=$(cat $B/nwords); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
  L=$OD/p${P}_m$MS.log; M=$OD/mem_p${P}_m$MS; rm -rf $M; mkdir -p $M
  ( cd $B/gls && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$TBS \
    $SIM/gensim -d $SIM/delays.bin +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM \
    +MEMDIR=$B/mem +MEMOUT=$M +META_SEED=$MS +TEND=200000000 > $L 2> ${L%.log}.err )
  python3 $RR/research/tools/dyn38/judge38.py $L $B $B/est.txt --memout $M > ${L%.log}.judge
}
gdyn() { GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$1/host/dynsil_ps7.v GENSIM_DYN_MEM=$1/gls/dyn38_mem.v $GEN/build.sh $1/gls/netlist_baked.v $2 > $2.build.log 2>&1; }
cmpd() {  # name VVPDIR GSDIR pm
  local n=$1 V=$2 G=$3 pm=$4
  echo "$n $pm: log $(cmp -s $V/$pm.log $G/$pm.log && echo SAME || echo DIFF) judge $(cmp -s $V/$pm.judge $G/$pm.judge && echo SAME || echo DIFF) dumps $( [ -d $V/mem_$pm ] || [ -d $G/mem_$pm ] && { diff -r $V/mem_$pm $G/mem_$pm > /dev/null && echo SAME || echo DIFF; } || echo none)" >> verdicts.txt
}
# fibcall s1 (stage 3)
FB=/tmp/bot/vtest_out/dyn_1/runs/dyn38/fibcall_s1; gdyn $FB $O/fib
for pm in 6880:0 6855:0 6880:1; do p=${pm%%:*}; m=${pm##*:}; run_dyn $FB $O/fib $p $m $O/fib_out $S/wt/cells/gls/ps/tb_ps.v
  echo "fibcall_s1 p$p m$m: log $(cmp -s $O/fib_out/p${p}_m$m.log $X/routes/fib/ref/p${p}_m$m.log && echo SAME || echo DIFF) judge $(cmp -s $O/fib_out/p${p}_m$m.judge $X/routes/fib/ref/p${p}_m$m.judge && echo SAME || echo DIFF)" >> verdicts.txt; done
# fill s1 / loop_path s1 (stage 4)
gdyn $C/dyn/fill_s1 $O/g_fill; gdyn $C/dyn/loop_path_s1 $O/g_lp
for pm in 9605:0 9580:0 9580:2; do run_dyn $C/dyn/fill_s1 $O/g_fill ${pm%%:*} ${pm##*:} $O/gs_fill $C/wt/cells/gls/ps/tb_ps.v; cmpd fill_s1 $C/ref_fill/vvp $O/gs_fill p${pm%%:*}_m${pm##*:}; done
for pm in 9930:0 9905:0 9905:1; do run_dyn $C/dyn/loop_path_s1 $O/g_lp ${pm%%:*} ${pm##*:} $O/gs_lp $C/wt/cells/gls/ps/tb_ps.v; cmpd loop_path_s1 $C/ref_lp/vvp $O/gs_lp p${pm%%:*}_m${pm##*:}; done
# stage 5 / 5b Dynamatic routes, every vvp reference
for d in dot2_s1 memsum_s1 digitsum_s1 share_test_2_s1 share_test_2_s2; do
  case $d in share_test_2_s1) V=$S/cmp/share_test_2/vvp;; share_test_2_s2) V=$S/cmp/share_test_2/vvp_s2;; *) V=$S/cmp/${d%_s1}/vvp;; esac
  [ -d $V ] || { echo "$d: no vvp reference dir found" >> verdicts.txt; continue; }
  gdyn $S/dyn/$d $O/sim_$d || { echo "$d build FAILED: $(tail -1 $O/sim_$d.build.log)" >> verdicts.txt; continue; }
  for j in $V/*.judge; do pm=$(basename $j .judge); p=${pm#p}; p=${p%_m*}; m=${pm##*_m}
    run_dyn $S/dyn/$d $O/sim_$d $p $m $O/out_$d $S/wt/cells/gls/ps/tb_ps.v; cmpd $d $V $O/out_$d $pm; done
done
# binary_search s1 draw 1 full judge (stage 2), horner s2 x8 ship (stage 3), quadrec s4 x8 full judge (stage 1)
bash $GEN/build.sh $X/routes/bs1/draw_1/netlist_split.v $O/bs1 > bs1_build.log 2>&1
( cd $O/bs1 && GENSIM_BENCH_SRC=/tmp/bot/speed/gen/wt2/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$X/routes/bs1/o/vec.hex +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 > run.log 2> time.txt )
echo "binary_search_s1 full judge $(cmp -s $O/bs1/run.log $X/routes/bs1/draw_1/vvp_ref.log && echo SAME || echo DIFF) ($(tail -1 $O/bs1/time.txt))" >> verdicts.txt
bash $GEN/build.sh $X/routes/hor2s/env/netlist_split.v $O/hor > hor_build.log 2>&1
( cd $O/hor && GENSIM_BENCH_SRC=/tmp/bot/speed/gen/wt3/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$X/routes/hor2s/vec.hex +TBATCH=60000 +TEND=2000000000 > run.log 2> time.txt )
echo "horner_s2_x8 ship $(cmp -s $O/hor/run.log $X/routes/hor2s/vref/run.log && echo SAME || echo DIFF) ($(tail -1 $O/hor/time.txt))" >> verdicts.txt
# our fill x2 s1, port B (stage 5), now without GENSIM_PORTB
PB=$S/pb; bash $GEN/build.sh $PB/env/draw_1/netlist_split.v $O/pb > pb_build.log 2>&1
# the reference's vector file path (gen_s5's removed worktree) is printed in its $readmemh WARNING line: our copy of the same
# committed file is used and its path string replaced by that one before the compare
( cd $O/pb && GENSIM_BENCH_SRC=$S/wt/cells/gls/ps/ps7_bench.v ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$SH/gen_s6/wt/kernels/fill/vec.hex +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000 2> err.txt | sed "s|$SH/gen_s6/wt/kernels/fill/vec.hex|$S/wt/kernels/fill/vec.hex|" > run.log )
echo "fill_x2_s1 port B (no GENSIM_PORTB) $(cmp -s $O/pb/run.log $PB/vvp.log && echo SAME || echo DIFF) (build: $(tail -1 pb_build.log | cut -c1-80))" >> verdicts.txt
bash $GEN/build.sh $X/d1/env/netlist_split.v $O/q > q_build.log 2>&1
( cd $O/q && GENSIM_BENCH_SRC=/tmp/bot/repo/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%U user %e wall" ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=/tmp/bot/speed/cvc/inputs/vec.hex +TBATCH=60000 +TEND=2000000000 > full.log 2> time.txt )
echo "quadrec_s4_x8 full judge $(cmp -s $O/q/full.log $X/d1/env/vvp_full_ref_run.log && echo SAME || echo DIFF) ($(tail -1 $O/q/time.txt))" >> verdicts.txt
echo DONE >> verdicts.txt
