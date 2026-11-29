#!/bin/bash
# T188 Lean mutation: one literal in a COPY of formal's `rules`, compiled against the auditor's oleans; the proof must stop building.
#   l1: rule 3 (constant3, c's initial value)    .lit 3144134277 -> .lit 3144134276
#   l2: rule 41 (t = a + (b^c) + (d >> 3))       shrui ... (.lit 3) -> (.lit 4)
L=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean; F=/tmp/bot/wt-f188/formal/lean/Formal/Rewrite/Board/AutoQuadrecBQ13.lean
m=$1; S=/tmp/bot/t188/lmut/$m; rm -rf $S; mkdir -p $S/src/LM $S/out/LM
case $m in
  l1) sed '29s/(.lit 3144134277),  -- 3: constant3/(.lit 3144134276),  -- 3: constant3/' $F > $S/src/LM/AutoQuadrecBQ13.lean;;
  l2) sed '67s/(.bin .shrui 32 (.var 3) (.lit 3))),  -- 41:/(.bin .shrui 32 (.var 3) (.lit 4))),  -- 41:/' $F > $S/src/LM/AutoQuadrecBQ13.lean;;
esac
echo "== $m: diff against formal's file"; diff $F $S/src/LM/AutoQuadrecBQ13.lean
echo "== compile"; env LEAN_PATH=/tmp/bot/t188/olean:$S/out $L -j2 -DautoImplicit=false --root=$S/src -o $S/out/LM/AutoQuadrecBQ13.olean $S/src/LM/AutoQuadrecBQ13.lean 2>&1 | grep -E "error" | cut -c1-220
echo "lean rc=${PIPESTATUS[0]}"
