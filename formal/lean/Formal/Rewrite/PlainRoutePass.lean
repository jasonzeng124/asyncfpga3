import Formal.Rewrite.ClassMap
import Formal.Rewrite.PlainPass

/-!
# Formal.Rewrite.PlainRoutePass -- the plain loop-test rewrite when the bound reaches the test through routing, as a pass (shard A, 2026-11-29)

**Problem, plainly.** `PlainPass` proves the plain loop-test rewrite (`i + 1 < n` -> `i < n - 1`) for every graph
whose bound circulates on one fixed ring. Research's flow v13 also applies it to brhash and nested, where the bound
`n` travels from the loop guard to the test through more routing (the guard's cond_br, the loop header's mux, the
if / else branches of the body, forks); `ring_dec_route.py` makes that edit, and until now each such graph was
proved only per kernel, against its C (A33 / A34, `plain_route_tv`). Is there one statement, for ANY imported
graph, with side conditions a machine can check?

**Proved** (`route_forward`, `route_backward`): for every rule list `rules` and every certificate `X` with
`check rules X = true`, from any store holding tokens only on the input channels (`0 .. X.na - 1`), every complete
run of `rules` is matched by a complete run of the rewritten graph `rs2p rules X` ending in the same store outside
`changed X`, and vice versa. The program enters only through `check ... = true`.

**The rewrite** (`rs2p`, what `ring_dec_route.py` emits, up to channel renaming):
- the loop guard `cond_br (n > x), n` reads `n - 1` (one new rule `n - 1` between the guard's fork and the guard);
  so every channel of the bound's routing class carries `n - 1`;
- the loop test `slt(i + 1, m)` on the class becomes `slt(i, m)` on the counter before its increment, which moves
  behind a fork.

**The side conditions** (`check`, each decidable on the rule list and the certificate):
- the class `X.K`: every rule other than the guard and the test is `ClassMap.compatB` (routing copies class
  membership; conditions, selects and computed values stay outside); the guard's outputs and the test's bound input
  are in the class; nothing else reads the guard's data input or touches the new channel;
- the guard: its condition is `sgt(n, .)` on a fork of the same token (ChanInv pair, through the conversion);
- the test's back edge only carries `i + 1` from a true test (ChanInv pair);
- every other rule copies a channel's NotMax / NotMin class or leaves its output unconstrained (`safeR`);
- the counter and the bound read by the plain test are NotMax; the input channels are unconstrained;
- the internal channels are not input channels.

**The certificate is untrusted** (`formal/tools-A/rewrite/plain_route_pass.py` finds it); a wrong one makes `check`
false.

**Not covered:** token level only (no gates, delays or cells); a bound entering the class anywhere but at one loop
guard; the tie of `rs2p rules X` to the MLIR that `ring_dec_route.py` writes is per program (`Rename`, decidable).
-/

namespace Formal.Rewrite.PlainRoutePass

open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp Formal.Rewrite.ChanInv
open Formal.Rewrite.PlainPass (allL of_allL sameL of_sameL notIn of_notIn privB priv_of chkPair pairOK_of)

/-- Everything the pass needs to know about one program; found by an untrusted script, checked by `check`. -/
structure Cert where
  /-- The input channels are `0 .. na - 1` (dfimport: the arguments, then the start token). -/
  na : Nat
  /-- The bound's routing class. -/
  K : List Nat
  /-- The loop guard `branch cb ne t f`; its data input `ne` is converted to `ne'`. -/
  El : Nat
  cb : Nat
  ne : Nat
  ne' : Nat
  t : Nat
  f : Nat
  /-- The loop test `comp [y, k] c fSlt`. -/
  C : Nat
  y : Nat
  k : Nat
  c : Nat
  /-- The counter's increment `lb: comp [e] s fInc` and its fork `ld: fork s [s0, y]`. -/
  lb : Nat
  ld : Nat
  e : Nat
  s : Nat
  s0 : Nat
  e0 : Nat
  e1 : Nat
  /-- The guard pair: `gF: fork ge [ne, gx]`, `gC: comp [gx, gk] gc (sgt)`, `gK: fork gc gos` (with `cb`). -/
  gF : Nat
  gC : Nat
  gK : Nat
  ge : Nat
  gx : Nat
  gc : Nat
  gk : Nat
  gos : List Nat
  /-- The test pair's fork of the test result and its back-edge branch. -/
  tK : Nat
  tB : Nat
  tcb : Nat
  tt : Nat
  tf : Nat
  tos : List Nat
  /-- NotMax and NotMin channels. -/
  c1 : List Nat
  c2 : List Nat
  /-- The loop guard compares `n` with a channel (`none`) or with a folded literal (`some c`). -/
  gcmp : Option Nat := none

variable (rules : List Rule) (X : Cert)

/-! ## The rewrite -/

/-- The class carries `n - 1` (ClassMap): the guard reads the converted entry, the test compensates. -/
def rs1 : List Rule :=
  ((rules.set X.El (.branch X.cb X.ne' X.t X.f)).set X.C (.comp [X.y, X.k] X.c fSltInc)) ++
    [.comp [X.ne] X.ne' gDec]

/-- The test moved before the increment, corrected (IncCmp2). -/
def rs2 : List Rule :=
  (((rs1 rules X).set X.lb (.fork X.e [X.e0, X.e1])).set X.ld (.comp [X.e0] X.s0 fInc)).set X.C
    (.comp [X.e1, X.k] X.c fSltXor)

/-- The plain test `slt(i, m)`: what `ring_dec_route.py` emits. -/
def rs2p : List Rule := (rs2 rules X).set X.C (.comp [X.e1, X.k] X.c fSlt)

/-- The channels the rewrite may leave different. -/
def changed : List Nat := X.K ++ [X.ne, X.ne', X.s, X.y, X.e0, X.e1]

/-! ## Classes -/

def cls (ch : Nat) : Nat := if ch ∈ X.c1 then 1 else if ch ∈ X.c2 then 2 else 0

def Q (ch v : Nat) : Prop := if cls X ch = 1 then NotMax v else if cls X ch = 2 then NotMin v else True

variable {X}

theorem Q_cls {a b : Nat} (h : cls X a = cls X b) (v : Nat) (hv : Q X a v) : Q X b v := by
  unfold Q at *; rw [← h]; exact hv

theorem Q_zero {a : Nat} (h : cls X a = 0) (v : Nat) : Q X a v := by
  unfold Q; rw [h]; simp

theorem Q_one {a : Nat} (h : cls X a = 1) (v : Nat) : Q X a v ↔ NotMax v := by
  unfold Q; rw [h]; simp

theorem Q_two {a : Nat} (h : cls X a = 2) (v : Nat) : Q X a v ↔ NotMin v := by
  unfold Q; rw [h]; simp

variable (X)

/-! ## The two branch pairs -/

/-- The guard: `fork ge [ne, gx]`, the conversion `ne' = ne - 1` (label `rules.length`), the compare
`sgt(gx, .)`, its fork, and the guard branch reading `ne'`. -/
def pG : Pair where
  lF := X.gF
  lA := rules.length
  lC := X.gC
  lK := X.gK
  lB := X.El
  e := X.ge
  d0 := X.ne
  d := X.ne'
  x := X.gx
  c := X.gc
  cb := X.cb
  k := X.gk
  t := X.t
  f := X.f
  os := X.gos
  hasA := true
  fA := gDec
  F := match X.gcmp with
    | none => E.bin (BOp.cmpi Pred.sgt) 32 (E.var 0) (E.var 1)
    | some c => E.bin (BOp.cmpi Pred.sgt) 32 (E.var 0) (E.lit c)

def pT : Pair where
  lF := X.lb
  lA := X.ld
  lC := X.C
  lK := X.tK
  lB := X.tB
  e := X.e
  d0 := X.e0
  d := X.s0
  x := X.e1
  c := X.c
  cb := X.tcb
  k := X.k
  t := X.tt
  f := X.tf
  os := X.tos
  hasA := true
  fA := fInc
  F := fSltXor

/-! ## The checker -/

def mem (ch : Nat) (L : List Nat) : Bool := decide (ch ∈ L)

/-- ClassMap.Pat on (rules, rs1). -/
def chkClass : Bool :=
  decide (rules[X.El]? = some (.branch X.cb X.ne X.t X.f) ∧
    (rs1 rules X)[X.El]? = some (.branch X.cb X.ne' X.t X.f) ∧
    rules[X.C]? = some (.comp [X.y, X.k] X.c fSlt) ∧
    (rs1 rules X)[X.C]? = some (.comp [X.y, X.k] X.c fSltInc) ∧
    (rs1 rules X)[rules.length]? = some (.comp [X.ne] X.ne' gDec) ∧
    X.t ∈ X.K ∧ X.f ∈ X.K ∧ X.k ∈ X.K ∧ X.cb ∉ X.K ∧ X.y ∉ X.K ∧ X.c ∉ X.K ∧ X.ne ∉ X.K ∧ X.ne' ∉ X.K ∧
    X.ne ≠ X.ne' ∧ X.cb ≠ X.ne ∧ X.cb ≠ X.ne' ∧ X.y ≠ X.ne ∧ X.y ≠ X.ne' ∧ X.c ≠ X.ne ∧ X.c ≠ X.ne') &&
  sameL rules (rs1 rules X) (fun l => l == X.El || l == X.C || l == rules.length) &&
  allL rules (fun l r => l == X.El || l == X.C || ClassMap.compatB X.K r) &&
  allL rules (fun l r => l == X.El || l == X.C || r.insL.all (fun ch => notIn ch [X.ne, X.ne'])) &&
  allL rules (fun l r => l == X.El || l == X.C || r.outsL.all (fun ch => notIn ch [X.ne']))

theorem patClass (h : chkClass rules X = true) :
    ClassMap.Pat rules (rs1 rules X) X.K X.El X.C rules.length X.cb X.ne X.ne' X.t X.f X.y X.k X.c fSlt fSltInc
      gDec := by
  simp only [chkClass, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨hE, hE', hC, hC', hD', tK, fK, kK, cbK, yK, cK, neK, nepK, h1, h2, h3, h4, h5, h6, h7⟩, hsame⟩,
    hcomp⟩, hins⟩, houts⟩ := h
  exact {
    hE := hE, hE' := hE', hC := hC, hC' := hC'
    hD := List.getElem?_eq_none (Nat.le_refl _)
    hD' := hD'
    hsame := by
      intro l a1 a2 a3
      exact of_sameL hsame l (by simp [a1, a2, a3])
    hcompat := by
      intro l ru a1 a2 hr
      have := of_allL hcomp l ru hr
      simpa [a1, a2] using this
    hins := by
      intro l ru a1 a2 hr ch hch
      have := of_allL hins l ru hr
      simp only [Bool.or_eq_true, beq_iff_eq, a1, a2, false_or, List.all_eq_true] at this
      have := of_notIn (this ch hch)
      simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at this
      exact this
    houts := by
      intro l ru a1 a2 hr ch hch
      have := of_allL houts l ru hr
      simp only [Bool.or_eq_true, beq_iff_eq, a1, a2, false_or, List.all_eq_true] at this
      have := of_notIn (this ch hch)
      simpa using this
    tK := tK, fK := fK, kK := kK, cbK := cbK, yK := yK, cK := cK, neK := neK, nepK := nepK
    ne_nep := h1, cb_ne := h2, cb_nep := h3, y_ne := h4, y_nep := h5, c_ne := h6, c_nep := h7
    hH := ring_T2_id }

/-- IncCmp2.Pat2 on (rs1, rs2). -/
def chkTest : Bool :=
  decide ((rs1 rules X)[X.lb]? = some (.comp [X.e] X.s fInc) ∧
    (rs2 rules X)[X.lb]? = some (.fork X.e [X.e0, X.e1]) ∧
    (rs1 rules X)[X.ld]? = some (.fork X.s [X.s0, X.y]) ∧ (rs2 rules X)[X.ld]? = some (.comp [X.e0] X.s0 fInc) ∧
    (rs1 rules X)[X.C]? = some (.comp [X.y, X.k] X.c fSltInc) ∧
    (rs2 rules X)[X.C]? = some (.comp [X.e1, X.k] X.c fSltXor) ∧
    [X.k, X.e, X.s, X.s0, X.y, X.c, X.e0, X.e1].Nodup ∧ X.lb ≠ X.ld ∧ X.lb ≠ X.C ∧ X.ld ≠ X.C) &&
  sameL (rs1 rules X) (rs2 rules X) (fun l => l == X.lb || l == X.ld || l == X.C) &&
  allL (rs1 rules X) (fun l r => l == X.lb || l == X.ld || l == X.C ||
    r.insL.all (fun ch => notIn ch [X.e, X.s, X.y, X.e0, X.e1, X.k])) &&
  allL (rs1 rules X) (fun l r => l == X.lb || l == X.ld || l == X.C ||
    r.outsL.all (fun ch => notIn ch [X.s, X.y, X.e0, X.e1, X.s0, X.c]))

theorem patTest (h : chkTest rules X = true) :
    Pat2 (rs1 rules X) (rs2 rules X) X.lb X.ld X.C X.e X.s X.s0 X.y X.c X.k X.e0 X.e1 fInc fSltInc fSltXor := by
  simp only [chkTest, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨hb, hb', hd, hd', hf, hf', hnd, hbd, hbf, hdf⟩, hsame⟩, hins⟩, houts⟩ := h
  exact {
    hb := hb, hb' := hb', hd := hd, hd' := hd', hf := hf, hf' := hf'
    hsame := by
      intro l h1 h2 h3
      exact of_sameL hsame l (by simp [h1, h2, h3])
    hins := by
      intro l ru h1 h2 h3 hr ch hch
      have := of_allL hins l ru hr
      simp only [Bool.or_eq_true, beq_iff_eq, h1, h2, h3, false_or, List.all_eq_true] at this
      have := of_notIn (this ch hch)
      simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at this
      exact ⟨this.1, this.2.1, this.2.2.1, this.2.2.2.1, this.2.2.2.2.1, this.2.2.2.2.2⟩
    houts := by
      intro l ru h1 h2 h3 hr ch hch
      have := of_allL houts l ru hr
      simp only [Bool.or_eq_true, beq_iff_eq, h1, h2, h3, false_or, List.all_eq_true] at this
      have := of_notIn (this ch hch)
      simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at this
      exact ⟨this.1, this.2.1, this.2.2.1, this.2.2.2.1, this.2.2.2.2.1, this.2.2.2.2.2⟩
    hnd := hnd, hbd := hbd, hbf := hbf, hdf := hdf
    hH := ring_T1_id }

/-! ## Rule safety, checked rule by rule -/

def safeR (r : Rule) : Bool :=
  match r with
  | .fork i os => os.all (fun o => cls X o == 0 || cls X o == cls X i)
  | .mux _ ds o _ => cls X o == 0 || ds.all (fun d => cls X d == cls X o)
  | .branch _ d t f => (cls X t == 0 || cls X t == cls X d) && (cls X f == 0 || cls X f == cls X d)
  | .comp ins o e => cls X o == 0 ||
      (cls X o == 1 && ins.length == 1 && decide (e = .un .extui 1 (.var 0))) ||
      (cls X o == 1 && decide (e = gDec) && (match ins with | [i] => cls X i == 2 | _ => false))
  | .cm _ res idx _ => cls X res == 0 && cls X idx == 0
  | .sink _ => true

theorem safeR_ok (r : Rule) (h : safeR X r = true) : RuleSafe (Q X) r := by
  cases r with
  | fork i os =>
    refine fork_safe (fun o ho v hv => ?_)
    simp only [safeR, List.all_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    rcases h o ho with h0 | h1
    · exact Q_zero h0 v
    · exact Q_cls h1.symm v hv
  | mux s ds o iw =>
    refine mux_safe (fun d hd v hv => ?_)
    simp only [safeR, Bool.or_eq_true, beq_iff_eq, List.all_eq_true] at h
    rcases h with h0 | h1
    · exact Q_zero h0 v
    · exact Q_cls (h1 d hd) v hv
  | branch c d t f =>
    refine branch_safe (fun v hv => ⟨?_, ?_⟩)
    all_goals simp only [safeR, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    · rcases h.1 with h0 | h1
      · exact Q_zero h0 v
      · exact Q_cls h1.symm v hv
    · rcases h.2 with h0 | h1
      · exact Q_zero h0 v
      · exact Q_cls h1.symm v hv
  | comp ins o e =>
    simp only [safeR, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
    rcases h with (h0 | ⟨⟨h1, hl⟩, he⟩) | ⟨⟨h1, he⟩, hi⟩
    · exact comp_safe_triv (fun v => Q_zero h0 v)
    · subst he
      match ins, hl with
      | [i], _ =>
        refine comp1_safe (fun v _ => ?_)
        rw [Q_one h1]
        simp only [E.eval, UOp.ev, List.getD_cons_zero]
        exact extui_notmax v
    · subst he
      match ins, hi with
      | [i], hi =>
        simp only [beq_iff_eq] at hi
        refine comp1_safe (fun v hv => ?_)
        rw [Q_one h1]; rw [Q_two hi] at hv
        exact dec_notmax v hv
  | cm i res idx k =>
    simp only [safeR, Bool.and_eq_true, beq_iff_eq] at h
    exact cm_safe (fun v _ => Q_zero h.1 v) (Q_zero h.2 k)
  | sink i => exact sink_safe

/-! ## The whole check -/

/-- Every channel some rule reads but no rule writes (a graph input) is one of the `na` input channels: a certificate
with too small an `na` (which would make the theorems vacuous for a real call) fails `check` (audit T190). -/
def inputsBelow (rs : List Rule) (na : Nat) : Bool :=
  (rs.flatMap Rule.insL).all (fun ch => decide (ch < na) || decide (ch ∈ rs.flatMap Rule.outsL))

def check : Bool :=
  chkClass rules X && chkTest rules X && chkPair (rs2 rules X) (pG rules X) && chkPair (rs2 rules X) (pT X) &&
  allL (rs2 rules X) (fun l r => l == X.El || l == X.tB || safeR X r) &&
  -- value obligations of the pairs, as class facts
  (cls X X.t == 0 || cls X X.t == 1) && cls X X.f == 0 &&
  (cls X X.tt == 0 || cls X X.tt == 1) && cls X X.tf == 0 &&
  -- the plain test reads two NotMax channels
  cls X X.e1 == 1 && cls X X.k == 1 &&
  -- the arguments carry no constraint, and every graph input is an argument
  (List.range X.na).all (fun ch => cls X ch == 0) && inputsBelow rules X.na &&
  -- internal channels start empty
  (X.K ++ [X.ne, X.ne', X.s, X.y, X.e0, X.e1, X.gx, X.gc, X.cb, X.s0, X.c, X.tcb]).all (fun ch => decide (X.na ≤ ch))

/-! ## The theorem -/

/-- The internal channels that must start empty. -/
def internal : List Nat := X.K ++ [X.ne, X.ne', X.s, X.y, X.e0, X.e1, X.gx, X.gc, X.cb, X.s0, X.c, X.tcb]

/-- `check`, read as named facts. -/
structure Parts : Prop where
  cl : chkClass rules X = true
  test : chkTest rules X = true
  pg : chkPair (rs2 rules X) (pG rules X) = true
  pt : chkPair (rs2 rules X) (pT X) = true
  safe : allL (rs2 rules X) (fun l r => l == X.El || l == X.tB || safeR X r) = true
  gt : cls X X.t = 0 ∨ cls X X.t = 1
  gf : cls X X.f = 0
  tt : cls X X.tt = 0 ∨ cls X X.tt = 1
  tf : cls X X.tf = 0
  e1 : cls X X.e1 = 1
  k : cls X X.k = 1
  args : ∀ ch, ch < X.na → cls X ch = 0
  emp : ∀ ch ∈ internal X, X.na ≤ ch

theorem parts (h : check rules X = true) : Parts rules X := by
  simp only [check, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, and_assoc] at h
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, -, h13⟩ := h
  refine ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, fun ch hch => ?_, fun ch hch => ?_⟩
  · have := List.all_eq_true.mp h12 ch (List.mem_range.mpr hch)
    simpa using this
  · have := List.all_eq_true.mp h13 ch hch
    simpa using this

variable {rules X}

theorem emp0 (P : Parts rules X) {σ0 : Store Nat Nat} (h0 : ∀ ch, X.na ≤ ch → σ0 ch = []) :
    ∀ ch ∈ internal X, σ0 ch = [] := fun ch hc => h0 ch (P.emp ch hc)

theorem inv_rs2 (P : Parts rules X) {σ0 : Store Nat Nat} (h0 : ∀ ch, X.na ≤ ch → σ0 ch = []) :
    ∀ m s, Run (step (graph (rs2 rules X))) σ0 m s → SInvS (Q X) s := by
  intro m s hr
  have hS : SInv (Q X) σ0 := by
    intro ch v hv
    by_cases a : ch < X.na
    · exact Q_zero (P.args ch a) v
    rw [h0 ch (by omega)] at hv; cases hv
  have hsafe : ∀ l r, (rs2 rules X)[l]? = some r → (∀ p ∈ [pG rules X, pT X], l ≠ p.lB) →
      RuleSafe (Q X) r := by
    intro l r hr hl
    have := of_allL P.safe l r hr
    have h1 : l ≠ X.El := hl (pG rules X) (by simp)
    have h2 : l ≠ X.tB := hl (pT X) (by simp)
    simp only [Bool.or_eq_true, beq_iff_eq, h1, h2, false_or] at this
    exact safeR_ok X r this
  have okG : PairOK (rs2 rules X) (Q X) (pG rules X) := by
    refine pairOK_of P.pg (fun v w h => ?_) (fun v => Q_zero P.gf v)
    change Q X X.t ((pG rules X).g v)
    have hg : (pG rules X).g v = gDec.eval [v] := by simp [Pair.g, pG]
    rw [hg]
    have hs : ∃ u, Ops.cmpi .sgt 32 v u % 2 = 1 := by
      cases hc : X.gcmp with
      | none =>
        refine ⟨w, ?_⟩
        simp only [pG, hc, E.eval, BOp.ev, List.getD_cons_zero, List.getD_cons_succ] at h; exact h
      | some c =>
        refine ⟨c, ?_⟩
        simp only [pG, hc, E.eval, BOp.ev, List.getD_cons_zero] at h; exact h
    obtain ⟨u, hu⟩ := hs
    rcases P.gt with g0 | g1
    · exact Q_zero g0 _
    · exact (Q_one g1 _).mpr (dec_notmax v (sgt_true v u hu))
  have okT : PairOK (rs2 rules X) (Q X) (pT X) := by
    refine pairOK_of P.pt (fun v w h => ?_) (fun v => Q_zero P.tf v)
    change fSltXor.eval [v, w] % 2 = 1 at h
    change Q X X.tt (fInc.eval [v])
    rcases P.tt with t0 | t1
    · exact Q_zero t0 _
    · exact (Q_one t1 _).mpr (test_true_inc v w h)
  have he := emp0 P h0
  have := chan_inv hsafe (by
      intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl
      · exact okG
      · exact okT) hS (by
      intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl
      · exact ⟨he _ (by simp [internal, pG]), he _ (by simp [internal, pG]), he _ (by simp [internal, pG]),
          he _ (by simp [internal, pG]), he _ (by simp [internal, pG])⟩
      · exact ⟨he _ (by simp [internal, pT]), he _ (by simp [internal, pT]), he _ (by simp [internal, pT]),
          he _ (by simp [internal, pT]), he _ (by simp [internal, pT])⟩) hr
  exact this.1

theorem agree (P : Parts rules X) (a b : Nat) (ha : Q X X.e1 a) (hb : Q X X.k b) :
    fSltXor.eval [a, b] = fSlt.eval [a, b] :=
  xor_eq_plain a b ((Q_one P.e1 a).mp ha) ((Q_one P.k b).mp hb)

theorem hC2 (P : Parts rules X) : (rs2 rules X)[X.C]? = some (.comp [X.e1, X.k] X.c fSltXor) :=
  (patTest rules X P.test).hf'

theorem hC2p (P : Parts rules X) : (rs2p rules X)[X.C]? = some (.comp [X.e1, X.k] X.c fSlt) := by
  obtain ⟨hlt, -⟩ := List.getElem?_eq_some_iff.mp (hC2 P)
  simp only [rs2p]; rw [List.getElem?_set_self hlt]

theorem hsame2 : ∀ l, l ≠ X.C → (rs2p rules X)[l]? = (rs2 rules X)[l]? := by
  intro l hl; simp only [rs2p]; rw [List.getElem?_set_ne (by omega)]

theorem cls_empty (P : Parts rules X) {σ0 : Store Nat Nat} (h0 : ∀ ch, X.na ≤ ch → σ0 ch = []) :
    σ0 X.ne' = [] ∧ ∀ ch ∈ X.K, σ0 ch = [] := by
  have he := emp0 P h0
  exact ⟨he _ (by simp [internal]), fun ch hc => he ch (by simp [internal, hc])⟩

/-- **The pass, forward.** Every complete run of `rules` is matched by a complete run of `rs2p rules X`. -/
theorem route_forward (h : check rules X = true) {σ0 t : Store Nat Nat} {n : Nat}
    (h0 : ∀ ch, X.na ≤ ch → σ0 ch = [])
    (hr : Run (step (graph rules)) σ0 n t) (ht : Terminal (step (graph rules)) t) :
    ∃ t' m, Run (step (graph (rs2p rules X))) σ0 m t' ∧ Terminal (step (graph (rs2p rules X))) t' ∧
      ∀ ch, ch ∉ changed X → t' ch = t ch := by
  have P := parts rules X h
  have he := emp0 P h0
  obtain ⟨hnep, hK⟩ := cls_empty P h0
  obtain ⟨t1, m1, r1, ht1, o1⟩ := ClassMap.forward (patClass rules X P.cl) hnep hK hr ht
  obtain ⟨t2, m2, r2, ht2, o2⟩ := forward2 (patTest rules X P.test)
    ⟨he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal])⟩
    r1 ht1
  have hinv := inv_rs2 P h0
  refine ⟨t2, m2, swap_run (hC2 P) (hC2p P) hsame2 (agree P) hinv r2,
    (swap_terminal (hC2 P) (hC2p P) hsame2 (agree P) (hinv m2 t2 r2)).mpr ht2, fun ch hc => ?_⟩
  simp only [changed, List.mem_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hc
  obtain ⟨hK', h1, h2, h3, h4, h5, h6⟩ := hc
  rw [o2 ch h3 h4 h5 h6, o1 ch ⟨hK', h1, h2⟩]

/-- **The pass, backward.** Every complete run of `rs2p rules X` is matched by a complete run of `rules`. -/
theorem route_backward (h : check rules X = true) {σ0 t' : Store Nat Nat} {n : Nat}
    (h0 : ∀ ch, X.na ≤ ch → σ0 ch = [])
    (hr : Run (step (graph (rs2p rules X))) σ0 n t') (ht : Terminal (step (graph (rs2p rules X))) t') :
    ∃ t m, Run (step (graph rules)) σ0 m t ∧ Terminal (step (graph rules)) t ∧
      ∀ ch, ch ∉ changed X → t ch = t' ch := by
  have P := parts rules X h
  have he := emp0 P h0
  obtain ⟨hnep, hK⟩ := cls_empty P h0
  have hinv := inv_rs2 P h0
  have r2 := swap_run_back (hC2 P) (hC2p P) hsame2 (agree P) hinv hr
  have ht2 := (swap_terminal (hC2 P) (hC2p P) hsame2 (agree P) (hinv n t' r2)).mp ht
  obtain ⟨t1, m1, r1, ht1, o1⟩ := backward2 (patTest rules X P.test)
    ⟨he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal])⟩
    r2 ht2
  obtain ⟨t0, m0, r0, ht0, o0⟩ := ClassMap.backward (patClass rules X P.cl) hnep hK r1 ht1
  refine ⟨t0, m0, r0, ht0, fun ch hc => ?_⟩
  simp only [changed, List.mem_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hc
  obtain ⟨hK', h1, h2, h3, h4, h5, h6⟩ := hc
  rw [o0 ch ⟨hK', h1, h2⟩, o1 ch h3 h4 h5 h6]

end Formal.Rewrite.PlainRoutePass
