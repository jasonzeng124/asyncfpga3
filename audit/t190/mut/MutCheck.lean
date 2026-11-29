import Formal.Rewrite.PlainRoutePassInst.Controls
/-! T190 6(a)/(b): the weakened checks of lmut_check.sh (a1: no NotMax requirement on the plain test's inputs;
a2: guard pair accepts `n != x`), rebuilt from formal's own pieces, ACCEPT graphs on which the move is wrong at the
32-bit edge, while formal's `check` refuses them. (Behaviour at the edge: mut/edge.c, mut/edge_sim.log.) -/
namespace T190Mut
open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp Formal.Rewrite.PlainRoutePass
open Formal.Rewrite.PlainPass (allL chkPair)
open Formal.Rewrite.PlainRoutePassInst

/-- `check` without `cls X X.e1 == 1 && cls X X.k == 1` (mutation a1). -/
def checkA1 (rules : List Rule) (X : Cert) : Bool :=
  chkClass rules X && chkTest rules X && chkPair (rs2 rules X) (pG rules X) && chkPair (rs2 rules X) (pT X) &&
  allL (rs2 rules X) (fun l r => l == X.El || l == X.tB || safeR X r) &&
  (cls X X.t == 0 || cls X X.t == 1) && cls X X.f == 0 &&
  (cls X X.tt == 0 || cls X X.tt == 1) && cls X X.tf == 0 &&
  (List.range X.na).all (fun ch => cls X ch == 0) &&
  (X.K ++ [X.ne, X.ne', X.s, X.y, X.e0, X.e1, X.gx, X.gc, X.cb, X.s0, X.c, X.tcb]).all (fun ch => decide (X.na ≤ ch))

/-- the guard pair with `cmpi ne` in place of `cmpi sgt` (mutation a2). -/
def pGne (rules : List Rule) (X : Cert) : Formal.Rewrite.ChanInv.Pair :=
  { pG rules X with F := match X.gcmp with
      | none => E.bin (BOp.cmpi Pred.ne) 32 (E.var 0) (E.var 1)
      | some c => E.bin (BOp.cmpi Pred.ne) 32 (E.var 0) (E.lit c) }

/-- `check` with the guard pair of a2. -/
def checkA2 (rules : List Rule) (X : Cert) : Bool :=
  chkClass rules X && chkTest rules X && chkPair (rs2 rules X) (pGne rules X) && chkPair (rs2 rules X) (pT X) &&
  allL (rs2 rules X) (fun l r => l == X.El || l == X.tB || safeR X r) &&
  (cls X X.t == 0 || cls X X.t == 1) && cls X X.f == 0 &&
  (cls X X.tt == 0 || cls X X.tt == 1) && cls X X.tf == 0 &&
  cls X X.e1 == 1 && cls X X.k == 1 &&
  (List.range X.na).all (fun ch => cls X ch == 0) &&
  (X.K ++ [X.ne, X.ne', X.s, X.y, X.e0, X.e1, X.gx, X.gc, X.cb, X.s0, X.c, X.tcb]).all (fun ch => decide (X.na ≤ ch))

/-- sanity: checkA1 is `check` minus one conjunct, so it accepts brhash too. -/
theorem a1_brhash : checkA1 Brhash.rulesIn Brhash.cX = true := by decide +kernel

/-- brhash with the counter's start value (rule 8, `extui` of the constant 0) replaced by INT_MAX. -/
def rulesInitMax : List Rule := Brhash.rulesIn.set 8 (.comp [16] 18 (.lit 2147483647))
def cNoMax : Cert := { Brhash.cX with c1 := [] }
theorem a1_accepts : checkA1 rulesInitMax cNoMax = true := by decide +kernel
theorem real_refuses_1 : check rulesInitMax cNoMax = false := by decide +kernel
theorem real_refuses_2 : check rulesInitMax Brhash.cX = false := by decide +kernel

/-- a2 accepts formal's own control graph (guard `n != 0`), which `check` refuses (`control_guard_ne`). -/
theorem a2_accepts : checkA2 Controls.rulesGuardNe Brhash.cX = true := by decide +kernel
theorem real_refuses_ne : check Controls.rulesGuardNe Brhash.cX = false := Controls.control_guard_ne

/-- the edge values: at i = INT_MAX the corrected and plain tests differ (formal: slt_inc_plain_false). -/
theorem edge_i : fSlt.eval [fInc.eval [2147483647], 1] % 2 = 1 ∧ fSlt.eval [2147483647, gDec.eval [1]] % 2 = 0 := by
  decide

/-- a1d breaks at `agree`; what it needs without NotMax is false: the corrected and plain tests differ at i = INT_MAX. -/
theorem a1_obligation_false : ¬ ∀ a b : Nat, fSltXor.eval [a, b] = fSlt.eval [a, b] := by
  intro h; have := h 2147483647 5; revert this; decide
/-- a2 breaks in `inv_rs2` (okG); the pair obligation it needs (a true guard puts a NotMax `n - 1` on the class) is
false for `n != 0`: n = INT_MIN passes and n - 1 = INT_MAX. (cls of brhash's t = 21 is 1, so Q t = NotMax.) -/
theorem a2_obligation_false : ¬ ∀ v w : Nat, (E.bin (BOp.cmpi Pred.ne) 32 (E.var 0) (E.lit 0)).eval [v, w] % 2 = 1 →
    NotMax (gDec.eval [v]) := by
  intro h; have := h 2147483648 0 (by decide); revert this; unfold NotMax; decide
theorem t_cls_one : cls Brhash.cX Brhash.cX.t = 1 := by decide +kernel

end T190Mut
#print axioms T190Mut.a1_accepts
#print axioms T190Mut.a2_accepts
#print axioms T190Mut.real_refuses_1
#print axioms T190Mut.a1_obligation_false
#print axioms T190Mut.a2_obligation_false
