#!/bin/bash
# real route tm18 + a runt monitor (gen_runt_mon.py's template via tgen.make_rmon) on its 305 META LUT outputs;
# A: the gate's plusargs with GATE_RUNTS' RUNT_T*; B: odd FCLK_PS, PSTEP, FID_LEVEL_PS, META_SEED
cd /tmp/bot/t267/gen/realrun/tm18r
S=/tmp/bot/t267/gen/src; G=/tmp/bot/t267/gen/gls
( python3 -I $S/gen_sim.py code netlist_split.v gbuild && cp $S/rt_ext.c $S/bench.c $S/bench_dyn.c gbuild/ && cp $S/rt_ft.c gbuild/rt_x.c && cd gbuild && gcc -O2 -w -o gensim rt_x.c -lm && gcc -O2 -w -DNC_SAMP_INACT -o gensim_nc rt_x.c -lm ) > gen_build.log 2>&1
( iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I. -o run.vvp $G/tb_ps.v netlist_split.v $G/prims.v $G/ps7_bench.v runt_mon.v ) > iverilog.log 2>&1
export GENSIM_BENCH_SRC=$G/ps7_bench.v GENSIM_TB_SRC=$G/tb_ps.v
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=ps_vec.hex +TBATCH=1200000 +TEND=2000000000 +NBATCH=2 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000"
PB="+FCLK_PS=11999 +PSTEP=37 +MODE=1 +NRUNS=2 +VECFILE=ps_vec.hex +TBATCH=1200000 +TEND=2000000000 +NBATCH=2 +RUNT_T1=150 +RUNT_T2=500 +RUNT_T3=1000 +FID_LEVEL_PS=3 +META_SEED=7"
for X in A B; do
  eval P=\$P$X
  gbuild/gensim -d gbuild/delays.bin $P -ftrace g$X.tr > g$X.log 2>&1
  gbuild/gensim -d gbuild/delays.bin $P -faithful -ftrace gf$X.tr > gf$X.log 2>&1
  gbuild/gensim_nc -d gbuild/delays.bin $P -ftrace nc$X.tr > nc$X.log 2>&1
  vvp -M /tmp/bot/t267/gen -m nettrace run.vvp $P +NETTRACE=v$X.tr > v$X.log 2>&1
done
echo done > DONE
