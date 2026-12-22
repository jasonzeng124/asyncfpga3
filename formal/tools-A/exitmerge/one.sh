#!/usr/bin/env bash
# one.sh SEED T WORKDIR -- one random kernel (gen.py) through bdc/frontend.sh's steps 1-4 (source-rewriter, clang -O0,
# the sed cleanups, step 4's pass list verbatim), 4d (fe_unroll.py, x1 on even seeds = the rolled form the flow's
# fallback remakes, x2 on odd ones) and 4e (fe_predicate.py x4), then step 4h ($EXITMERGE), then five native builds of
# the same harness: the C (-O0), 4h's input (-O0, -O2) and 4h's output (-O0, -O2). Prints one line:
#   SEED status :: the 4h line   (status OK = all five agree on all T inputs; MISMATCH build@input otherwise)
# Env: DYN (Dynamatic build), BDC (a bdc/ with fe_unroll.py / fe_predicate.py), EXITMERGE (the fe_exitmerge.py under test),
# INJECT=1 (A110: inject_copies.py on 4h's input first; the C is still the reference, so a wrong injection shows too).
set -u
ulimit -c 0
HERE=$(cd "$(dirname "$0")" && pwd)
S=$1; T=$2; W=$3/k$S; mkdir -p "$W"; cd "$W" || exit 2
DYN=${DYN:-/home/afpga/dynamatic}; LB=$DYN/build/llvm-project/bin; CH=$LB/../lib/clang/18/include
OPT=$LB/opt; CL=$LB/clang; BDC=${BDC:-/tmp/rs/bdc}
python3 "$HERE/${GEN:-gen.py}" "$S" > K.c && cp K.c Kref.c
"$DYN/build/bin/source-rewriter" K.c -- -I "$CH" > /dev/null 2>&1 || { echo "$S ERR rewriter"; exit 0; }
"$CL" -O0 -funroll-loops -S -emit-llvm K.c -I "$CH" -Xclang -ffp-contract=off -o clang.ll 2>/dev/null || { echo "$S ERR clang"; exit 0; }
sed -i "s/optnone//g; s/noinline//g; s/^target datalayout = .*$//g; s/^target triple = .*$//g" clang.ll
"$OPT" -S -passes="inline,mem2reg,consthoist,instcombine<max-iterations=1000;no-use-loop-info>,function(loop-mssa(licm<no-allowspeculation>)),function(loop(loop-idiom,indvars,loop-deletion)),simplifycfg,loop-rotate,simplifycfg,sink,lowerswitch,simplifycfg,dce" clang.ll > A0.ll 2>/dev/null || { echo "$S ERR opt"; exit 0; }
python3 "$BDC/fe_unroll.py" A0.ll A1.ll $(( S % 2 ? 2 : 1 )) "$OPT" K > un.txt 2>&1 || { echo "$S ERR unroll"; exit 0; }
python3 "$BDC/fe_predicate.py" A1.ll A.ll 4 "$OPT" K > pr.txt 2>&1 || { echo "$S ERR predicate"; exit 0; }
if [ -n "${INJECT:-}" ]; then   # A110: one-entry phis put into every latch (inject_copies.py; semantics-preserving)
  python3 "$HERE/inject_copies.py" A.ll Ai.ll > inj.txt 2>&1 && "$OPT" -passes=verify -S Ai.ll -o /dev/null 2>>inj.txt \
    && mv Ai.ll A.ll || { echo "$S ERR inject"; exit 0; }
fi
line=$(python3 "$EXITMERGE" A.ll B.ll "$OPT" K 2>&1) || { echo "$S ERR exitmerge :: $line"; exit 0; }
H=$HERE/harness.c
"$CL" -O0 -w Kref.c "$H" -o ref 2>/dev/null && "$CL" -O0 -w A.ll "$H" -o a0 2>/dev/null && "$CL" -O2 -w A.ll "$H" -o a2 2>/dev/null \
  && "$CL" -O0 -w B.ll "$H" -o b0 2>/dev/null && "$CL" -O2 -w B.ll "$H" -o b2 2>/dev/null || { echo "$S ERR build :: $line"; exit 0; }
./ref "$S" "$T" > o.ref; st=OK; mm=""
for b in a0 a2 b0 b2; do
  timeout ${TMO:-60} ./$b "$S" "$T" > o.$b
  if ! cmp -s o.ref o.$b; then
    n=$(diff <(cat -n o.ref) <(cat -n o.$b) | grep '^<' | head -1 | awk '{print $2}')
    st="MISMATCH" ; mm="$mm $b@$((n-1))"
  fi
done
cnt=""
case "$line" in *"given one exit"*) if [ -n "${COUNT:-}" ]; then python3 "$HERE/${GEN:-gen.py}" "$S" c > Kc.c \
  && "$CL" -O0 -w -DCOUNT Kc.c "$H" -o cnt 2>/dev/null && cnt=" guardcalls=$(./cnt "$S" "$T")"; fi;; esac
[ "$st" = OK ] && [ -z "${KEEP:-}" ] && cd .. && rm -rf "$W"
echo "$S $st${mm:-}${cnt} :: $line"
