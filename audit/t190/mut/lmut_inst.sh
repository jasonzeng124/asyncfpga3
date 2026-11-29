#!/bin/bash
# T190 6(c): one literal in a COPY of formal's PlainRoutePassInst/Brhash.lean (module LMut.Brhash), compiled against the
# auditor's oleans; which instance theorems stop building.
#   c1: rulesIn  rule 32 body constant  shrui (.lit 13) -> (.lit 14)      (not a side condition: hRen must fail)
#   c2: rulesIn  rule 3  guard literal  sgt n (.lit 0) -> (.lit 1)       (guard shape: hcheck must fail)
#   c3: rulesOut the plain test         cmpi .slt -> cmpi .sle           (OUT differs from rs2p: hRen must fail)
L=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean; F=/tmp/bot/wt-f190/formal/lean/Formal/Rewrite/PlainRoutePassInst/Brhash.lean
m=$1; S=/tmp/bot/t190/imut/$m; rm -rf $S; mkdir -p $S/src/LMut $S/out/LMut
python3 -I - "$m" "$F" "$S/src/LMut/Brhash.lean" <<'PY'
import sys
m, src, dst = sys.argv[1:4]
s = open(src).read()
i_in, i_out = s.index('def rulesIn'), s.index('def rulesOut')
def rep_in_block(start, end, a, b):
    global s
    blk = s[start:end]; assert blk.count(a) == 1, (m, a); s = s[:start] + blk.replace(a, b) + s[end:]
if m == 'c1': rep_in_block(i_in, i_out, "(.bin .xori 32 (.var 0) (.bin .shrui 32 (.var 0) (.lit 13)))", "(.bin .xori 32 (.var 0) (.bin .shrui 32 (.var 0) (.lit 14)))")
if m == 'c2': rep_in_block(i_in, i_out, ".comp [8, 9] 10 (.bin (.cmpi .sgt) 32 (.var 0) (.lit 0))", ".comp [8, 9] 10 (.bin (.cmpi .sgt) 32 (.var 0) (.lit 1))")
if m == 'c3': rep_in_block(i_out, s.index('def cX'), ".comp [79, 73] 81 (.bin (.cmpi .slt) 32 (.var 0) (.var 1))", ".comp [79, 73] 81 (.bin (.cmpi .sle) 32 (.var 0) (.var 1))")
open(dst, 'w').write(s)
PY
echo "== $m: diff against formal's Brhash.lean"; diff $F $S/src/LMut/Brhash.lean
echo "== compile"; env LEAN_PATH=/tmp/bot/t190/olean:$S/out $L -j2 -DautoImplicit=false --root=$S/src -o $S/out/LMut/Brhash.olean $S/src/LMut/Brhash.lean > $S/lean.out 2>&1; rc=$?
grep -E "error" $S/lean.out | cut -c1-160 | sed "s#$S/src/##"
for t in hcheck hRen out_kept pass_forward pass_backward; do echo "   theorem $t at line $(grep -n "^theorem $t " $S/src/LMut/Brhash.lean | cut -d: -f1)"; done
echo "lean rc=$rc"
