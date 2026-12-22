#!/usr/bin/env bash
# one.sh SEED T WORKDIR -- one random kernel through bdc/frontend.sh's steps 1-4 (source-rewriter, clang -O0,
# the sed cleanups, step 4's pass list verbatim), then step 4f (fe_ifconv.py, $IFCONV), then five native builds of the
# same harness: the C (-O0), step 4's IR (-O0, -O2) and 4f's IR (-O0, -O2). Prints one line:
#   SEED status converted-line  (status OK = all five agree on all T inputs; MISMATCH build@input otherwise)
# Env: DYN (Dynamatic build), IFCONV (the fe_ifconv.py under test), GEN_ARGS (extra args to gen.py).
set -u
S=$1; T=$2; W=$3/k$S; mkdir -p "$W"; cd "$W" || exit 2
HERE=$(cd "$(dirname "$0")" && pwd)
DYN=${DYN:-/home/afpga/dynamatic}; LB=$DYN/build/llvm-project/bin; CH=$LB/../lib/clang/18/include
OPT=$LB/opt; CL=$LB/clang
python3 "$HERE/gen.py" "$S" ${GEN_ARGS:-} > K.c && cp K.c Kref.c
"$DYN/build/bin/source-rewriter" K.c -- -I "$CH" > /dev/null 2>&1 || { echo "$S ERR rewriter"; exit 0; }
"$CL" -O0 -funroll-loops -S -emit-llvm K.c -I "$CH" -Xclang -ffp-contract=off -o clang.ll 2>/dev/null || { echo "$S ERR clang"; exit 0; }
sed -i "s/optnone//g; s/noinline//g; s/^target datalayout = .*$//g; s/^target triple = .*$//g" clang.ll
"$OPT" -S -passes="inline,mem2reg,consthoist,instcombine<max-iterations=1000;no-use-loop-info>,function(loop-mssa(licm<no-allowspeculation>)),function(loop(loop-idiom,indvars,loop-deletion)),simplifycfg,loop-rotate,simplifycfg,sink,lowerswitch,simplifycfg,dce" clang.ll > A.ll 2>/dev/null || { echo "$S ERR opt"; exit 0; }
line=$(python3 "$IFCONV" A.ll B.ll "$OPT" K 2>&1) || { echo "$S ERR ifconv :: $line"; exit 0; }
H=$HERE/harness.c
"$CL" -O0 -w Kref.c "$H" -o ref 2>/dev/null && "$CL" -O0 -w A.ll "$H" -o a0 2>/dev/null && "$CL" -O2 -w A.ll "$H" -o a2 2>/dev/null \
  && "$CL" -O0 -w B.ll "$H" -o b0 2>/dev/null && "$CL" -O2 -w B.ll "$H" -o b2 2>/dev/null || { echo "$S ERR build :: $line"; exit 0; }
./ref "$S" "$T" > o.ref; st=OK; mm=""
for b in a0 a2 b0 b2; do
  ./$b "$S" "$T" > o.$b
  if ! cmp -s o.ref o.$b; then
    n=$(diff <(cat -n o.ref) <(cat -n o.$b) | grep '^<' | head -1 | awk '{print $2}')
    st="MISMATCH" ; mm="$mm $b@$((n-1))"
  fi
done
[ "$st" = OK ] && cd .. && rm -rf "$W"
echo "$S $st${mm:-} :: $line"
