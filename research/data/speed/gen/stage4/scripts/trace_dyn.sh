#!/bin/bash
# trace_dyn.sh B SIM PERIOD FROM TO OUTDIR -- every top-level net of tb_ps.dut over [FROM, TO] ps: vvp (run_baked + the
# stage-3 zz_dump2.v module, $dumpvars(1, tb_ps.dut)) against gensim -trace; cmp_trace.py decides
B=$1; SIM=$2; P=$3; F=$4; T=$5; OD=$6
R=${R:-$SHARED/helpers/gen_cover/wt}; G=$R/cells/gls; GEN=$R/research/data/speed/gen
mkdir -p $OD; NW=$(cat $B/nwords); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
cp /tmp/bot/speed/gen/routes/fib/dump/zz_dump2.v $OD/ 2>/dev/null || cp $SHARED/helpers/gen_cover/keep/scripts/zz_dump2.v $OD/
if [ ! -s $B/gls/dump.vvp ]; then
  ( cd $B/gls && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut -I$G -I. -o dump.vvp $G/ps/tb_ps.v \
      netlist_baked.v $G/prims.v $B/host/dynsil_ps7.v dyn38_mem.v $OD/zz_dump2.v 2>&1 | grep -v 'procedural continuous' > $OD/dump_compile.log )
fi
M=$OD/mem_vvp; mkdir -p $M
( cd $B/gls && vvp -n dump.vvp +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM +MEMDIR=$B/mem \
    +MEMOUT=$M +META_SEED=0 +TEND=200000000 +DUMP_FROM=$F +DUMP_TO=$T > $OD/vvp_dump.log 2>&1; mv dump2.vcd $OD/vvp.vcd )
M2=$OD/mem_gs; mkdir -p $M2
( cd $B/gls && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v $SIM/gensim -d ${DLYBIN:-$SIM/delays.bin} -faithful \
    -trace $OD/gs.trace -trace-from $F -trace-end $T +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex \
    +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$M2 +META_SEED=0 +TEND=200000000 > $OD/gs_trace.log 2> $OD/gs_trace.err )
python3 $GEN/cmp_trace.py $OD/vvp.vcd $OD/gs.trace $T 10
