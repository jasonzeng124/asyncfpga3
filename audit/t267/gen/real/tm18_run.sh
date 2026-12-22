#!/bin/bash
# real route (valslow helper's test_memory_18 s1 ke netlist_split.v): both engines, full net traces
cd /tmp/bot/t267/gen/realrun/tm18
S=/tmp/bot/t267/gen/src; G=/tmp/bot/t267/gen/gls
P="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=ps_vec.hex +TBATCH=1200000 +TEND=2000000000 +NBATCH=${NB:-2}"
( /usr/bin/time -v python3 -I $S/gen_sim.py code netlist_split.v gbuild && cp $S/rt_ext.c $S/bench.c $S/bench_dyn.c gbuild/ && cp $S/rt_ft.c gbuild/rt_x.c && cd gbuild && gcc -O2 -w -o gensim rt_x.c -lm ) > gen_build.log 2>&1
GENSIM_BENCH_SRC=$G/ps7_bench.v GENSIM_TB_SRC=$G/tb_ps.v /usr/bin/time -v gbuild/gensim -d gbuild/delays.bin $P -ftrace g.tr > g.log 2>&1
GENSIM_BENCH_SRC=$G/ps7_bench.v GENSIM_TB_SRC=$G/tb_ps.v /usr/bin/time -v gbuild/gensim -d gbuild/delays.bin $P -faithful -ftrace gf.tr > gf.log 2>&1
( iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I. -o run.vvp $G/tb_ps.v netlist_split.v $G/prims.v $G/ps7_bench.v ) > iverilog.log 2>&1
/usr/bin/time -v vvp -M /tmp/bot/t267/gen -m nettrace run.vvp $P +NETTRACE=v.tr > v.log 2>&1
echo done > DONE
