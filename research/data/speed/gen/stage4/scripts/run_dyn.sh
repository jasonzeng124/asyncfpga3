#!/bin/bash
# run_dyn.sh B SIM PERIOD META OUTDIR [extra args] -- one sweep38 period with the generated simulator (sweep38.sh's
# plusargs; run in B/gls as vvp is), judged by judge38.py; prints the judge's first line
B=$1; SIM=$2; P=$3; MS=$4; OD=$5; shift 5
R=${R:-$SHARED/helpers/gen_cover/wt}
NW=$(cat $B/nwords); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
L=$OD/p${P}_m$MS.log; M=$OD/mem_p${P}_m$MS; rm -rf $M; mkdir -p $M
( cd $B/gls && GENSIM_BENCH_SRC=${BENCH_SRC:-$B/host/dynsil_ps7.v} GENSIM_TB_SRC=${TB_SRC:-$R/cells/gls/ps/tb_ps.v} \
  $SIM/gensim -d $SIM/delays.bin "$@" +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex +TCALL=$TCM \
  +MEMDIR=$B/mem +MEMOUT=$M +META_SEED=$MS +TEND=200000000 > $L 2> ${L%.log}.err )
python3 $R/research/tools/dyn38/judge38.py $L $B $B/est.txt --memout $M > ${L%.log}.judge
head -1 ${L%.log}.judge
