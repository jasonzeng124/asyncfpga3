#!/bin/bash
# emit_all.sh SPEC OUTDIR -- bdc/emit.py on the spec's MLIR with the spec's BDC_*/FE_* env; prints a census line
R=$SHARED/helpers/gen_cover/wt
spec=$1; O=$2; mkdir -p $O
n=$(basename $spec .spec)
K=$(grep -m1 '^K=' $spec | cut -d= -f2)
M=$(grep -m1 '^MLIR=' $spec | cut -d= -f2-)
[ "$M" = "-" ] && M=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
ENVL=$(grep -m1 '^ENV=' $spec | cut -d= -f2-)
envs=$(for kv in $ENVL; do case $kv in BDC_*|FE_*) echo -n "$kv ";; esac; done)
cd $R
env -i PATH=$PATH HOME=$HOME $envs python3 bdc/emit.py $M --no-top --host-mem -o $O/$n.v > $O/$n.log 2>&1
rc=$?
v=$O/$n.v
if [ $rc != 0 ]; then echo "$n EMITFAIL $(tail -1 $O/$n.log)"; exit; fi
m2p=$(grep -c "^ *bd_mem2p " $v); m1=$(grep -c "^ *bd_mem " $v); mff=$(grep -c "^ *bd_mem_ff " $v)
mul=$(grep -c " \* " $v)
echo "$n K=$K mlir=$M bd_mem=$m1 bd_mem_ff=$mff bd_mem2p=$m2p mul_exprs=$mul"
