#!/bin/bash
# run_vvp.sh B PERIOD META OUTDIR [VVP] -- one sweep38 period with vvp (sweep38.sh's `one`, keeping the dumps of every run)
B=$1; P=$2; MS=$3; OD=$4; V=${5:-$B/gls/run_baked.vvp}
R=${R:-$SHARED/helpers/gen_cover/wt}
NW=$(cat $B/nwords); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
mkdir -p $OD; L=$OD/p${P}_m$MS.log; M=$OD/mem_p${P}_m$MS; rm -rf $M; mkdir -p $M
t0=$(date +%s.%N)
( cd $B/gls && /usr/bin/time -f "%e %U" -o ${L%.log}.time vvp -n $V +FCLK_PS=$P +NWORDS=$NW +VECFILE=$B/vec.hex +TCFILE=$B/tcall.hex \
  +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$M +META_SEED=$MS +TEND=200000000 ${VVP_EXTRA:-} > $L 2>&1 )
python3 $R/research/tools/dyn38/judge38.py $L $B $B/est.txt --memout $M > ${L%.log}.judge
head -1 ${L%.log}.judge
