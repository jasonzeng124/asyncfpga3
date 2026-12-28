#!/usr/bin/env bash
# cmpv.sh SEED WORKDIR -- formal A110: one random kernel (gen.py, or $GEN) through the same steps as one.sh (1-4, 4d, 4e),
# then step 4h twice on the same input: $V1 (research's v1 fe_exitmerge.py) and $V2 (v2). Prints one line:
#   SEED SAME|V2ONLY|V1ONLY|DIFF|NONE :: v1's line || v2's line
# SAME: both rewrote and their outputs are byte-identical less line 1 (opt's ModuleID names fe_exitmerge's temp dir);
# NONE: neither rewrote (both wrote their input). V2ONLY: v2 rewrote, v1 did not (a widened latch); V1ONLY / DIFF: a
# loop v1 took that v2 rewrote differently or not at all (v2's docstring says this cannot happen).
set -u
ulimit -c 0
HERE=$(cd "$(dirname "$0")" && pwd)
S=$1; W=$2/c$S; mkdir -p "$W"; cd "$W" || exit 2
DYN=${DYN:-/home/afpga/dynamatic}; LB=$DYN/build/llvm-project/bin; CH=$LB/../lib/clang/18/include
OPT=$LB/opt; CL=$LB/clang; BDC=${BDC:-/tmp/rs/bdc}
python3 "$HERE/${GEN:-gen.py}" "$S" > K.c
"$DYN/build/bin/source-rewriter" K.c -- -I "$CH" > /dev/null 2>&1 || { echo "$S ERR rewriter"; exit 0; }
"$CL" -O0 -funroll-loops -S -emit-llvm K.c -I "$CH" -Xclang -ffp-contract=off -o clang.ll 2>/dev/null || { echo "$S ERR clang"; exit 0; }
sed -i "s/optnone//g; s/noinline//g; s/^target datalayout = .*$//g; s/^target triple = .*$//g" clang.ll
"$OPT" -S -passes="inline,mem2reg,consthoist,instcombine<max-iterations=1000;no-use-loop-info>,function(loop-mssa(licm<no-allowspeculation>)),function(loop(loop-idiom,indvars,loop-deletion)),simplifycfg,loop-rotate,simplifycfg,sink,lowerswitch,simplifycfg,dce" clang.ll > A0.ll 2>/dev/null || { echo "$S ERR opt"; exit 0; }
python3 "$BDC/fe_unroll.py" A0.ll A1.ll $(( S % 2 ? 2 : 1 )) "$OPT" K > un.txt 2>&1 || { echo "$S ERR unroll"; exit 0; }
python3 "$BDC/fe_predicate.py" A1.ll A.ll 4 "$OPT" K > pr.txt 2>&1 || { echo "$S ERR predicate"; exit 0; }
l1=$(python3 "$V1" A.ll B1.ll "$OPT" K 2>&1) || l1="ERR $l1"
l2=$(python3 "$V2" A.ll B2.ll "$OPT" K 2>&1) || l2="ERR $l2"
r1=0; r2=0
case "$l1" in *"given one exit"*) r1=1;; esac
case "$l2" in *"given one exit"*) r2=1;; esac
if [ $r1 = 1 ] && [ $r2 = 1 ]; then
  if cmp -s <(tail -n +2 B1.ll) <(tail -n +2 B2.ll); then st=SAME; else st=DIFF; fi
elif [ $r1 = 0 ] && [ $r2 = 0 ]; then
  cmp -s A.ll B1.ll && cmp -s A.ll B2.ll && st=NONE || st=DIFF
elif [ $r2 = 1 ]; then st=V2ONLY; else st=V1ONLY; fi
[ "$st" = DIFF ] || [ "$st" = V1ONLY ] || { cd .. && rm -rf "$W"; }
echo "$S $st :: $l1 || $l2"
