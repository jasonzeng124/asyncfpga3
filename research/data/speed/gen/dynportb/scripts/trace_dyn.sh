#!/bin/bash
# trace_dyn.sh B SIM PERIOD META FROM TO OUTDIR -- every top-level net of tb_ps.dut over [FROM, TO] ps: a fresh vvp (gls38's
# run_baked compile + suite/zz_dump2.v, $dumpvars(1, tb_ps.dut)) against gensim -trace (the binary as the runs use it);
# cmp_trace.py decides (gen_cover's trace_dyn.sh with META and this worktree)
B=$1; SIM=$2; P=$3; MS=$4; F=$5; T=$6; OD=$7
R=${R:-/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_dyn/wt}; G=$R/cells/gls; GEN=$R/research/data/speed/gen
mkdir -p $OD; NW=$(cat $B/nwords); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
cp $GEN/suite/zz_dump2.v $OD/
if [ ! -s $B/gls/dump.vvp ]; then
  ( cd $B/gls && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut ${DYN38_IVL_DEFS:-} -I$G -I. -o dump.vvp $G/ps/tb_ps.v \
      netlist_baked.v $G/prims.v $B/host/dynsil_ps7.v dyn38_mem.v $OD/zz_dump2.v 2>&1 | grep -v 'procedural continuous' > $OD/dump_compile.log )
fi
M=$OD/mem_vvp; rm -rf $M; mkdir -p $M; D=$OD/vvprun; rm -rf $D; mkdir -p $D; ln -sf $B/gls/dyn38_mem.v $D/ 2>/dev/null
( cd $B/gls && /usr/bin/time -f "%e %U %M" -o $OD/vvp_dump.time vvp -n dump.vvp +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM +MEMDIR=$B/mem \
    +MEMOUT=$M +META_SEED=$MS +TEND=200000000 +DUMP_FROM=$F +DUMP_TO=$T > $OD/vvp_dump.log 2>&1; mv dump2.vcd $OD/vvp.vcd )
M2=$OD/mem_gs; rm -rf $M2; mkdir -p $M2
( cd $B/gls && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$G/ps/tb_ps.v $SIM/gensim -d ${DLYBIN:-$SIM/delays.bin} \
    -trace $OD/gs.trace -trace-from $F -trace-end $T +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex \
    +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$M2 +META_SEED=$MS +TEND=200000000 > $OD/gs_trace.log 2> $OD/gs_trace.err )
python3 $GEN/cmp_trace.py $OD/vvp.vcd $OD/gs.trace $T 10 > $OD/cmp.txt 2>&1
head -3 $OD/cmp.txt
