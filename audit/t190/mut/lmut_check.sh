#!/bin/bash
# T190 6(a): weaken one side condition of `check` in a COPY of formal's PlainRoutePass.lean (module MutX.PlainRoutePass),
# compile against the auditor's oleans; route_forward / route_backward must stop building.
#   a1 : drop `cls X X.e1 == 1 && cls X X.k == 1` (the plain test reads NotMax channels) from check only
#   a1d: same, and drop the two matching fields from `Parts` / `parts` (so the break shows where the fact is USED)
#   a2 : the guard pair pG expects `cmpi ne` instead of `cmpi sgt` (the guard n > x becomes n != x)
#   a3 : drop the rule-safety conjunct `allL (rs2 ..) (.. safeR ..)` from check, and from Parts / parts
L=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean; F=/tmp/bot/wt-f190/formal/lean/Formal/Rewrite/PlainRoutePass.lean
m=$1; S=/tmp/bot/t190/lmut/$m; rm -rf $S; mkdir -p $S/src/Mut $S/out/Mut
python3 -I - "$m" "$F" "$S/src/Mut/PlainRoutePass.lean" <<'PY'
import sys
m, src, dst = sys.argv[1:4]
s = open(src).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (m, a)
    s = s.replace(a, b)
if m in ('a1', 'a1d'):
    rep("  cls X X.e1 == 1 && cls X X.k == 1 &&\n", "")
if m == 'a1d':
    rep("  e1 : cls X X.e1 = 1\n  k : cls X X.k = 1\n", "")
    rep("obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩ := h\n  refine ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, fun",
        "obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h12, h13⟩ := h\n  refine ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, fun")
if m == 'a2':
    rep("| none => E.bin (BOp.cmpi Pred.sgt) 32 (E.var 0) (E.var 1)", "| none => E.bin (BOp.cmpi Pred.ne) 32 (E.var 0) (E.var 1)")
    rep("| some c => E.bin (BOp.cmpi Pred.sgt) 32 (E.var 0) (E.lit c)", "| some c => E.bin (BOp.cmpi Pred.ne) 32 (E.var 0) (E.lit c)")
if m == 'a3':
    rep("  allL (rs2 rules X) (fun l r => l == X.El || l == X.tB || safeR X r) &&\n  -- value", "  -- value")
    rep("  safe : allL (rs2 rules X) (fun l r => l == X.El || l == X.tB || safeR X r) = true\n", "")
    rep("obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩ := h\n  refine ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, fun",
        "obtain ⟨h1, h2, h3, h4, h6, h7, h8, h9, h10, h11, h12, h13⟩ := h\n  refine ⟨h1, h2, h3, h4, h6, h7, h8, h9, h10, h11, fun")
open(dst, 'w').write(s)
PY
echo "== $m: diff against formal's PlainRoutePass.lean"; diff $F $S/src/Mut/PlainRoutePass.lean
echo "== compile"; env LEAN_PATH=/tmp/bot/t190/olean:$S/out $L -j2 -DautoImplicit=false --root=$S/src -o $S/out/Mut/PlainRoutePass.olean $S/src/Mut/PlainRoutePass.lean > $S/lean.out 2>&1; rc=$?
grep -E "error" $S/lean.out | cut -c1-200 | sed "s#$S/src/##"
echo "lean rc=$rc"
for d in check parts inv_rs2 agree route_forward route_backward; do
  ln=$(grep -n "^theorem $d \|^def $d \|^def $d$\|^theorem $d$" $S/src/Mut/PlainRoutePass.lean | head -1 | cut -d: -f1); echo "   decl $d starts at line $ln"
done
