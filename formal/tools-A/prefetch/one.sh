#!/usr/bin/env bash
# one.sh SEED T WORKDIR -- one random read-only kernel (gen.py) through bdc/frontend.sh's steps 1-4 (source-rewriter,
# clang -O0, the sed cleanups, step 4's pass list verbatim), 4d (fe_unroll.py, x2 on seeds = 3 mod 4, x1 = the rolled form the
# flow's fallback remakes, on the others), 4e (fe_predicate.py x4), then step 4g ($PREFETCH, with the C source for B),
# then five native builds with the generated harness H.c: the C (-O0), 4g's input (-O0, -O2), 4g's output (-O0, -O2).
# Each runs T calls twice: arrays ending on a PROT_NONE page (GUARD=end) and starting after one (GUARD=start); a load
# past either end of an array faults. Prints one line:
#   SEED status :: the 4g line   (OK = all builds agree with the C on all T calls, in both placements, and none faults;
#                                 MISMATCH build@call / FAULT build:guard otherwise)
# Env: DYN (Dynamatic build), BDC (a bdc/ with fe_unroll.py / fe_predicate.py), PREFETCH (the fe_prefetch.py under
# test), FE_PREFETCH_NEG passed through (research's negative controls), KEEP=1 keeps the work directory, IFCONV (a
# bdc/fe_ifconv.py: step 4f, on in the flow since research 72f125bf83, run after step 4 and before 4d as frontend.sh does;
# unset = not run, as in the main runs).
set -u
ulimit -c 0
HERE=$(cd "$(dirname "$0")" && pwd)
S=$1; T=$2; W=$3/k$S; mkdir -p "$W"; cd "$W" || exit 2
DYN=${DYN:-/home/afpga/dynamatic}; LB=$DYN/build/llvm-project/bin; CH=$LB/../lib/clang/18/include
OPT=$LB/opt; CL=$LB/clang; BDC=${BDC:-/tmp/rpf/bdc}
python3 "$HERE/gen.py" "$S" && cp K.c Kref.c
"$DYN/build/bin/source-rewriter" K.c -- -I "$CH" > /dev/null 2>&1 || { echo "$S ERR rewriter"; exit 0; }
"$CL" -O0 -funroll-loops -S -emit-llvm K.c -I "$CH" -Xclang -ffp-contract=off -o clang.ll 2>/dev/null || { echo "$S ERR clang"; exit 0; }
sed -i "s/optnone//g; s/noinline//g; s/^target datalayout = .*$//g; s/^target triple = .*$//g" clang.ll
"$OPT" -S -passes="inline,mem2reg,consthoist,instcombine<max-iterations=1000;no-use-loop-info>,function(loop-mssa(licm<no-allowspeculation>)),function(loop(loop-idiom,indvars,loop-deletion)),simplifycfg,loop-rotate,simplifycfg,sink,lowerswitch,simplifycfg,dce" clang.ll > A0.ll 2>/dev/null || { echo "$S ERR opt"; exit 0; }
if [ -n "${IFCONV:-}" ]; then python3 "$IFCONV" A0.ll A0f.ll "$OPT" K > ic.txt 2>&1 && mv A0f.ll A0.ll \
  || { echo "$S ERR ifconv"; exit 0; }; fi
python3 "$BDC/fe_unroll.py" A0.ll A1.ll $(( S % 4 == 3 ? 2 : 1 )) "$OPT" K > un.txt 2>&1 || { echo "$S ERR unroll"; exit 0; }
python3 "$BDC/fe_predicate.py" A1.ll A.ll 4 "$OPT" K > pr.txt 2>&1 || { echo "$S ERR predicate"; exit 0; }
line=$(python3 "$PREFETCH" A.ll B.ll "$OPT" K "$PWD/Kref.c" 2>&1) || { echo "$S ERR prefetch :: $line"; exit 0; }
"$CL" -O0 -w Kref.c H.c -o ref 2>/dev/null && "$CL" -O0 -w A.ll H.c -o a0 2>/dev/null && "$CL" -O2 -w A.ll H.c -o a2 2>/dev/null \
  && "$CL" -O0 -w B.ll H.c -o b0 2>/dev/null && "$CL" -O2 -w B.ll H.c -o b2 2>/dev/null || { echo "$S ERR build :: $line"; exit 0; }
./ref "$S" "$T" > o.ref || { echo "$S ERR ref faults :: $line"; exit 0; }
st=OK; mm=""
for b in ref a0 a2 b0 b2; do
  for g in end start; do
    GUARD=$g timeout ${TMO:-60} ./$b "$S" "$T" > o.$b.$g 2>/dev/null; rc=$?
    if [ $rc -ne 0 ]; then st=FAULT; mm="$mm $b:$g:rc$rc"; continue; fi
    if ! cmp -s o.ref o.$b.$g; then
      n=$(diff <(cat -n o.ref) <(cat -n o.$b.$g) | grep '^<' | head -1 | awk '{print $2}')
      [ "$st" = OK ] && st=MISMATCH; mm="$mm $b:$g@$((n-1))"
    fi
  done
done
ic=""; [ -n "${IFCONV:-}" ] && ! grep -q "nothing converted" ic.txt 2>/dev/null && ic=" [4f changed K]"
[ "$st" = OK ] && [ -z "${KEEP:-}" ] && cd .. && rm -rf "$W"
echo "$S $st${mm:-}$ic :: $line"
