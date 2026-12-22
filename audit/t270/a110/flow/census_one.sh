#!/usr/bin/env bash
# census_one.sh CONFIG KERNEL: CONFIG in a110x2 | v2x2 | a110u1. One line: config kernel rc starts fallback hs-md5 samecond muxside exitmerge-head
A=/tmp/bot/t270/a110; C=$1; K=$2
case $C in
  a110x2) T=$A/tree_a110;   E=(FE_EXITMERGE=1);;
  v2x2)   T=$A/tree_v2;     E=(FE_EXITMERGE=1);;
  a110u1) T=$A/tree_a110u1; E=(FE_EXITMERGE=1 FE_UNROLL_N=1);;
esac
O=$A/flow/census/$C/$K; rm -rf "$O"; mkdir -p "$O"
( cd $T && env -u FE_EXITMERGE -u FE_EXITMERGE_A110 -u FE_UNROLL_N "${E[@]}" timeout 900 bash bdc/frontend.sh "$K" ) > "$O/log.txt" 2>&1; rc=$?
c=$T/build/frontend/$K/comp
hs=$( [ -f $c/handshake_transformed.mlir ] && md5sum < $c/handshake_transformed.mlir | cut -c1-8 || echo none)
sc=$( [ -f $c/cf_mem_interface_marked.mlir ] && { python3 -I $A/checker/samecond_check.landed.py $c/cf_mem_interface_marked.mlir > /dev/null; echo $?; } || echo -)
mx=$( [ -f $c/handshake.mlir ] && python3 -I $A/lower/muxside.py $c/handshake.mlir | grep -o 'hits=[0-9]*' | cut -d= -f2 || echo -)
em=$( [ -f $c/exitmerge.txt ] && head -1 $c/exitmerge.txt | cut -c1-60 | tr '\t' ' ' || echo -)
st=$(grep -c "^== $K: source" "$O/log.txt"); fb=$(grep -c "compiling again without 4h" "$O/log.txt")
cp $c/exitmerge.txt $c/cf_mem_interface_marked.mlir "$O/" 2>/dev/null
printf '%s\t%s\trc=%s\tstarts=%s\tfallback=%s\ths=%s\tsamecond=%s\tmuxside=%s\t%s\n' "$C" "$K" "$rc" "$st" "$fb" "$hs" "$sc" "$mx" "$em"
