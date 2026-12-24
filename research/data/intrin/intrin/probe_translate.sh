#!/bin/bash
# probe_translate.sh WORK -- which calls dynamatic's translate-llvm-to-std imports: one function per intrinsic (i32),
# plus a call of a function without a body; prints rc, the abort message and the ops it made.
W=${1:?usage: probe_translate.sh WORK}; mkdir -p "$W"; cd "$W" || exit 2
R=$(cd "$(dirname "$0")/../../.." && pwd); DYN=$R/dynamatic; TR=$DYN/build/bin/translate-llvm-to-std
echo 'int k(int a, int b, int c) { return a; }' > k.c
probe() { # name decl call-args
  printf 'define i32 @k(i32 %%a, i32 %%b, i32 %%c) {\n  %%r = call i32 %s\n  ret i32 %%r\n}\n%s\n' "$3" "$2" > $1.ll
  ( "$TR" $1.ll -function-name k -csource k.c -dynamatic-path "$DYN" -o $1.mlir > $1.err 2>&1 ) 2> /dev/null; rc=$?
  printf '%-11s rc=%-3s %s :: %s\n' $1 $rc "$(grep -m1 'LLVM ERROR' $1.err | cut -c1-70)" \
    "$(grep -o 'arith\.[a-z]*\|math\.[a-z]*\|: i[0-9]*' $1.mlir 2>/dev/null | sort | uniq -c | tr -s ' ' | tr '\n' ' ')"
}
for f in smax smin umax umin uadd.sat usub.sat sadd.sat ssub.sat; do probe $f "declare i32 @llvm.$f.i32(i32, i32)" "@llvm.$f.i32(i32 %a, i32 %b)"; done
for f in fshl fshr; do probe $f "declare i32 @llvm.$f.i32(i32, i32, i32)" "@llvm.$f.i32(i32 %a, i32 %b, i32 %c)"; done
for f in abs ctlz cttz; do probe $f "declare i32 @llvm.$f.i32(i32, i1)" "@llvm.$f.i32(i32 %a, i1 false)"; done
for f in ctpop bswap bitreverse; do probe $f "declare i32 @llvm.$f.i32(i32)" "@llvm.$f.i32(i32 %a)"; done
probe external "declare i32 @port_A(i32)" "@port_A(i32 %a)"
echo "fshl's import (the amount %arg2 is not reduced modulo 32):"; grep -v '^module\|^}\|^  }' fshl.mlir
