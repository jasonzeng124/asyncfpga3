#!/bin/bash
# real Dynamatic route (bar helper's fibcall_s1, dyn38 host): gen (GENSIM_HOST=dyn38) vs vvp + nettrace, two periods
cd /tmp/bot/t267/gen/realrun/fib
S=/tmp/bot/t267/gen/src; G=/tmp/bot/t267/gen/gls
export GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$PWD/dynsil_ps7.v GENSIM_DYN_MEM=$PWD/dyn38_mem.v
( python3 -I $S/gen_sim.py code netlist_baked.v gbuild && cp $S/rt_ext.c $S/bench.c $S/bench_dyn.c gbuild/ && cp $S/rt_ft.c gbuild/rt_x.c && cd gbuild && gcc -O2 -w -o gensim rt_x.c -lm && gcc -O2 -w -DNC_SAMP_INACT -o gensim_nc rt_x.c -lm ) > gen_build.log 2>&1
( iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I$G -I. -o run.vvp $G/tb_ps.v netlist_baked.v $G/prims.v dynsil_ps7.v dyn38_mem.v ) > iverilog.log 2>&1
export GENSIM_BENCH_SRC=$PWD/dynsil_ps7.v GENSIM_TB_SRC=$G/tb_ps.v
NW=$(cat nwords); TCM=$(python3 -c "print(max(int(x, 16) for x in open('tcall.hex').read().split()))")
for p in ${PERIODS:-12000 7000}; do
  P="+FCLK_PS=$p +NWORDS=$NW +VECFILE=vec.hex +TCFILE=tcall.hex +TCALL=$TCM +MEMDIR=mem +META_SEED=0 +TEND=200000000"
  mkdir -p mo_v$p mo_g$p mo_gf$p
  gbuild/gensim -d gbuild/delays.bin $P +MEMOUT=mo_g$p -ftrace g$p.tr > g$p.log 2>&1
  gbuild/gensim -d gbuild/delays.bin $P +MEMOUT=mo_gf$p -faithful -ftrace gf$p.tr > gf$p.log 2>&1
  gbuild/gensim_nc -d gbuild/delays.bin $P +MEMOUT=mo_g$p -ftrace nc$p.tr > nc$p.log 2>&1
  vvp -n -M /tmp/bot/t267/gen -m nettrace run.vvp $P +MEMOUT=mo_v$p +NETTRACE=v$p.tr > v$p.log 2>&1
done
echo done > DONE
