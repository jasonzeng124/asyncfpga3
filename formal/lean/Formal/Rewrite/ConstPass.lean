import Formal.Rewrite.PlainPass
import Formal.Rewrite.Oblivious

/-!
# Formal.Rewrite.ConstPass -- the loop-test move against a CONSTANT bound, as a pass (shard A, 2026-11-29)

**Problem, plainly.** `ring_dec_route.py` also edits loop tests whose bound is a literal read only by the test:
`ult(i + 1, c)` becomes `ult(i, c - 1)` on the counter before its increment (lfsrfind: `i` an 8-bit counter
zero-extended to 9 bits, `c = 256`). The census (A41) refused it: no certificate shape. Is it a pass?

**Proved** (`const_forward`, `const_backward`): for every rule list and certificate with `check rules X = true`, from
any store with tokens only on the input channels, every complete run of `rules` is matched by a complete run of the
rewritten graph `rs3 rules X` ending in the same store outside `changed X`, and vice versa.

**The rewrite** (`rs3`): the increment `s = e + 1` moves behind a fork of `e`, the test reads `e` and compares with
the literal `c - 1`, and the constant's own rule (`comp kins k (lit c)`, kept by dfimport for its token) writes `c - 1`
too (`Formal.Rewrite.Oblivious`: its only reader, the test, ignores the value; `k` is a changed channel).

**The side conditions** (`check`, decidable): the test is `ult_w(y, lit c)` with `1 <= c < 2^w`, `y` the second output
of the fork of `s = addi_w(e, 1)` (IncCmp2's pattern); the counter `e` is in a class of channels whose tokens are below
`2^kw` with `kw < w`, a class whose only producers are `extui kw` and copies (forks, muxes, branches of class
channels): so `e + 1` never wraps at width `w`, whatever the loop does. No loop invariant is needed.

**Not covered:** `slt` tests, bounds that are not literals, token level only; dfimport (MLIR -> rules) trusted.
-/

namespace Formal.Rewrite.ConstPass

open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp Formal.Rewrite.ChanInv
open Formal.Rewrite.PlainPass (allL of_allL sameL of_sameL notIn of_notIn)

structure Cert where
  na : Nat
  w : Nat
  kw : Nat
  cst : Nat
  C : Nat
  y : Nat
  k : Nat
  c : Nat
  lb : Nat
  ld : Nat
  e : Nat
  s : Nat
  s0 : Nat
  e0 : Nat
  e1 : Nat
  cls : List Nat
  /-- The constant's own rule `comp kins k (lit cst)` (dfimport keeps it for the token; its value is unused). -/
  l0 : Nat
  kins : List Nat

def fIncW (w : Nat) : E := .bin .addi w (.var 0) (.lit 1)
def fUlt (w c : Nat) : E := .bin (.cmpi .ult) w (.var 0) (.lit c)
def fUltInc (w c : Nat) : E := .bin (.cmpi .ult) w (fIncW w) (.lit c)

variable (rules : List Rule) (X : Cert)

/-- The test moved before the increment, with the exact correction `ult(e + 1, c)`. -/
def rs2 : List Rule :=
  ((rules.set X.lb (.fork X.e [X.e0, X.e1])).set X.ld (.comp [X.e0] X.s0 (fIncW X.w))).set X.C
    (.comp [X.e1, X.k] X.c (fUltInc X.w X.cst))

/-- The plain test against `c - 1`: what `ring_dec_route.py` emits. -/
def rs2p : List Rule := (rs2 rules X).set X.C (.comp [X.e1, X.k] X.c (fUlt X.w (X.cst - 1)))

/-- The constant's own rule edited too, as `ring_dec_route.py` does. -/
def rs3 : List Rule := (rs2p rules X).set X.l0 (.comp X.kins X.k (.lit (X.cst - 1)))

def changed : List Nat := [X.s, X.y, X.e0, X.e1, X.k]

/-- Does an expression read its second input? -/
def usesV1 : E → Bool
  | .var k => k == 1
  | .lit _ => false
  | .un _ _ a => usesV1 a
  | .bin _ _ a b => usesV1 a || usesV1 b
  | .sel s a b => usesV1 s || usesV1 a || usesV1 b

theorem eval_noV1 : ∀ (e : E), usesV1 e = false → ∀ v u u', e.eval [v, u] = e.eval [v, u']
  | .var k, h, v, u, u' => by
    simp only [usesV1, beq_eq_false_iff_ne, ne_eq] at h
    simp only [E.eval]
    match k, h with
    | 0, _ => rfl
    | 1, h => exact absurd rfl h
    | k + 2, _ => simp
  | .lit _, _, _, _, _ => rfl
  | .un o w a, h, v, u, u' => by simp only [usesV1] at h; simp only [E.eval, eval_noV1 a h v u u']
  | .bin o w a b, h, v, u, u' => by
    simp only [usesV1, Bool.or_eq_false_iff] at h
    simp only [E.eval, eval_noV1 a h.1 v u u', eval_noV1 b h.2 v u u']
  | .sel c a b, h, v, u, u' => by
    simp only [usesV1, Bool.or_eq_false_iff] at h
    simp only [E.eval, eval_noV1 c h.1.1 v u u', eval_noV1 a h.1.2 v u u', eval_noV1 b h.2 v u u']

/-- The readers of `k` in `rs2p`: two-input comps that ignore it. -/
def oblivR (l : Nat) (r : Rule) : Bool :=
  l == X.l0 || !decide (X.k ∈ r.insL) ||
  (match r with
   | .comp [x, k'] _ e => k' == X.k && x != X.k && !usesV1 e
   | _ => false)

def chkObl : Bool :=
  decide ((rs2p rules X)[X.l0]? = some (.comp X.kins X.k (.lit X.cst)) ∧ X.k ∉ X.kins ∧
    X.l0 ≠ X.lb ∧ X.l0 ≠ X.ld ∧ X.l0 ≠ X.C) &&
  allL (rs2p rules X) (fun l r => l == X.l0 || r.outsL.all (fun ch => ch != X.k)) &&
  allL (rs2p rules X) (oblivR X)

/-- Tokens on a class channel are below `2^kw`. -/
def Q (ch v : Nat) : Prop := ch ∈ X.cls → v < 2 ^ X.kw

def mem (ch : Nat) (L : List Nat) : Bool := decide (ch ∈ L)

def chkTest : Bool :=
  decide (rules[X.lb]? = some (.comp [X.e] X.s (fIncW X.w)) ∧
    (rs2 rules X)[X.lb]? = some (.fork X.e [X.e0, X.e1]) ∧
    rules[X.ld]? = some (.fork X.s [X.s0, X.y]) ∧ (rs2 rules X)[X.ld]? = some (.comp [X.e0] X.s0 (fIncW X.w)) ∧
    rules[X.C]? = some (.comp [X.y, X.k] X.c (fUlt X.w X.cst)) ∧
    (rs2 rules X)[X.C]? = some (.comp [X.e1, X.k] X.c (fUltInc X.w X.cst)) ∧
    [X.k, X.e, X.s, X.s0, X.y, X.c, X.e0, X.e1].Nodup ∧ X.lb ≠ X.ld ∧ X.lb ≠ X.C ∧ X.ld ≠ X.C) &&
  sameL rules (rs2 rules X) (fun l => l == X.lb || l == X.ld || l == X.C) &&
  allL rules (fun l r => l == X.lb || l == X.ld || l == X.C ||
    r.insL.all (fun ch => notIn ch [X.e, X.s, X.y, X.e0, X.e1, X.k])) &&
  allL rules (fun l r => l == X.lb || l == X.ld || l == X.C ||
    r.outsL.all (fun ch => notIn ch [X.s, X.y, X.e0, X.e1, X.s0, X.c]))

theorem hH (w c : Nat) : ∀ v w', (fUlt w c).eval [(fIncW w).eval [v], w'] = (fUltInc w c).eval [v, w'] := by
  intro v w'; simp [fUlt, fUltInc, fIncW, E.eval]

theorem patTest (h : chkTest rules X = true) :
    Pat2 rules (rs2 rules X) X.lb X.ld X.C X.e X.s X.s0 X.y X.c X.k X.e0 X.e1 (fIncW X.w) (fUlt X.w X.cst)
      (fUltInc X.w X.cst) := by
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
    hH := hH X.w X.cst }

/-! ## The class: tokens below `2^kw` -/

/-- A rule keeps the class: class outputs come only from class inputs or from `extui kw`. -/
def safeR (r : Rule) : Bool :=
  match r with
  | .fork i os => os.all (fun o => !mem o X.cls || mem i X.cls)
  | .mux _ ds o _ => !mem o X.cls || ds.all (fun d => mem d X.cls)
  | .branch _ d t f => (!mem t X.cls || mem d X.cls) && (!mem f X.cls || mem d X.cls)
  | .comp ins o e => !mem o X.cls || (ins.length == 1 && decide (e = .un .extui X.kw (.var 0)))
  | .cm _ res idx _ => !mem res X.cls && !mem idx X.cls
  | .sink _ => true

theorem safeR_ok (r : Rule) (h : safeR X r = true) : RuleSafe (Q X) r := by
  cases r with
  | fork i os =>
    refine fork_safe (fun o ho v hv hoc => ?_)
    simp only [safeR, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', mem, decide_eq_false_iff_not,
      decide_eq_true_eq] at h
    rcases h o ho with h0 | h1
    · exact absurd hoc h0
    · exact hv h1
  | mux s ds o iw =>
    refine mux_safe (fun d hd v hv hoc => ?_)
    simp only [safeR, Bool.or_eq_true, Bool.not_eq_true', mem, decide_eq_false_iff_not, List.all_eq_true,
      decide_eq_true_eq] at h
    rcases h with h0 | h1
    · exact absurd hoc h0
    · exact hv (h1 d hd)
  | branch c d t f =>
    refine branch_safe (fun v hv => ⟨fun hoc => ?_, fun hoc => ?_⟩)
    all_goals simp only [safeR, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', mem,
      decide_eq_false_iff_not, decide_eq_true_eq] at h
    · rcases h.1 with h0 | h1
      · exact absurd hoc h0
      · exact hv h1
    · rcases h.2 with h0 | h1
      · exact absurd hoc h0
      · exact hv h1
  | comp ins o e =>
    simp only [safeR, Bool.or_eq_true, Bool.not_eq_true', mem, decide_eq_false_iff_not, Bool.and_eq_true,
      beq_iff_eq, decide_eq_true_eq] at h
    rcases h with h0 | ⟨hl, he⟩
    · exact comp_safe_triv (fun v hoc => absurd hoc h0)
    · subst he
      match ins, hl with
      | [i], _ =>
        refine comp1_safe (fun v _ _ => ?_)
        simp only [E.eval, UOp.ev, List.getD_cons_zero, Ops.extui]
        exact Nat.mod_lt _ (Nat.two_pow_pos _)
  | cm i res idx k =>
    simp only [safeR, Bool.and_eq_true, Bool.not_eq_true', mem, decide_eq_false_iff_not] at h
    exact cm_safe (fun v _ hoc => absurd hoc h.1) (fun hoc => absurd hoc h.2)
  | sink i => exact sink_safe

/-! ## The check and the theorem -/

def internal : List Nat := [X.e, X.s, X.y, X.e0, X.e1, X.s0, X.c]

/-- Every channel some rule reads but no rule writes (a graph input) is one of the `na` input channels: a certificate
with too small an `na` (which would make the theorems vacuous for a real call) fails `check` (audit T190). -/
def inputsBelow (rs : List Rule) (na : Nat) : Bool :=
  (rs.flatMap Rule.insL).all (fun ch => decide (ch < na) || decide (ch ∈ rs.flatMap Rule.outsL))

def check : Bool :=
  chkTest rules X && chkObl rules X &&
  allL (rs2 rules X) (fun _ r => safeR X r) &&
  mem X.e1 X.cls && !mem X.k X.cls && decide (X.kw < X.w) && decide (1 ≤ X.cst) && decide (X.cst < 2 ^ X.w) &&
  (List.range X.na).all (fun ch => !mem ch X.cls) && inputsBelow rules X.na &&
  (internal X ++ X.cls).all (fun ch => decide (X.na ≤ ch))

structure Parts : Prop where
  test : chkTest rules X = true
  obl : chkObl rules X = true
  safe : allL (rs2 rules X) (fun _ r => safeR X r) = true
  e1 : X.e1 ∈ X.cls
  k : X.k ∉ X.cls
  kw : X.kw < X.w
  c1 : 1 ≤ X.cst
  c2 : X.cst < 2 ^ X.w
  args : ∀ ch, ch < X.na → ch ∉ X.cls
  emp : ∀ ch ∈ internal X ++ X.cls, X.na ≤ ch

theorem parts (h : check rules X = true) : Parts rules X := by
  simp only [check, Bool.and_eq_true, Bool.not_eq_true', mem, decide_eq_false_iff_not, decide_eq_true_eq,
    and_assoc] at h
  obtain ⟨h1, h0, h2, h3, h4, h5, h6, h7, h8, -, h9⟩ := h
  refine ⟨h1, h0, h2, h3, h4, h5, h6, h7, fun ch hch => ?_, fun ch hch => ?_⟩
  · have := List.all_eq_true.mp h8 ch (List.mem_range.mpr hch)
    simpa [mem] using this
  · have := List.all_eq_true.mp h9 ch hch
    simpa using this

variable {rules X}

/-- The arithmetic: below `2^kw` with `kw < w`, `e + 1` does not wrap, so the two tests agree. -/
theorem agree (P : Parts rules X) (a b : Nat) (ha : Q X X.e1 a) (_hb : Q X X.k b) :
    (fUltInc X.w X.cst).eval [a, b] = (fUlt X.w (X.cst - 1)).eval [a, b] := by
  have ha' : a < 2 ^ X.kw := ha P.e1
  have hk : 2 ^ X.kw < 2 ^ X.w := Nat.pow_lt_pow_right (by decide) P.kw
  have h1 : a + 1 < 2 ^ X.w := by omega
  have h2 : a < 2 ^ X.w := by omega
  have h3 : X.cst - 1 < 2 ^ X.w := by have := P.c2; omega
  simp only [fUltInc, fUlt, fIncW, E.eval, BOp.ev, List.getD_cons_zero, Ops.cmpi, Ops.addi,
    Nat.mod_eq_of_lt h1, Nat.mod_eq_of_lt h2, Nat.mod_eq_of_lt h3, Nat.mod_eq_of_lt P.c2]
  have := P.c1
  by_cases hlt : a + 1 < X.cst
  · have : a < X.cst - 1 := by omega
    simp [hlt, this]
  · have : ¬ a < X.cst - 1 := by omega
    simp [hlt, this]

theorem inv_rs2 (P : Parts rules X) {σ0 : Store Nat Nat} (h0 : ∀ ch, X.na ≤ ch → σ0 ch = []) :
    ∀ m s, Run (step (graph (rs2 rules X))) σ0 m s → SInvS (Q X) s := by
  intro m s hr
  have hS : SInv (Q X) σ0 := by
    intro ch v hv hc
    by_cases a : ch < X.na
    · exact absurd hc (P.args ch a)
    rw [h0 ch (by omega)] at hv; cases hv
  have hsafe : ∀ l r, (rs2 rules X)[l]? = some r → (∀ p ∈ ([] : List Pair), l ≠ p.lB) → RuleSafe (Q X) r :=
    fun l r hr _ => safeR_ok X r (of_allL P.safe l r hr)
  exact (chan_inv hsafe (fun p hp => by cases hp) hS (fun p hp => by cases hp) hr).1

theorem hC2 (P : Parts rules X) : (rs2 rules X)[X.C]? = some (.comp [X.e1, X.k] X.c (fUltInc X.w X.cst)) :=
  (patTest rules X P.test).hf'

theorem hC2p (P : Parts rules X) : (rs2p rules X)[X.C]? = some (.comp [X.e1, X.k] X.c (fUlt X.w (X.cst - 1))) := by
  obtain ⟨hlt, -⟩ := List.getElem?_eq_some_iff.mp (hC2 P)
  simp only [rs2p]; rw [List.getElem?_set_self hlt]

theorem hsame2 : ∀ l, l ≠ X.C → (rs2p rules X)[l]? = (rs2 rules X)[l]? := by
  intro l hl; simp only [rs2p]; rw [List.getElem?_set_ne (by omega)]

theorem emp0 (P : Parts rules X) {σ0 : Store Nat Nat} (h0 : ∀ ch, X.na ≤ ch → σ0 ch = []) :
    ∀ ch ∈ internal X, σ0 ch = [] := fun ch hc => h0 ch (P.emp ch (List.mem_append_left _ hc))

theorem patObl (h : chkObl rules X = true) :
    Oblivious.Pat (rs2p rules X) (rs3 rules X) X.l0 X.k X.kins X.cst (X.cst - 1) := by
  simp only [chkObl, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h0, hk, -, -, -⟩, hout⟩, hobl⟩ := h
  have hlt : X.l0 < (rs2p rules X).length := (List.getElem?_eq_some_iff.mp h0).1
  refine { h0 := h0, h0' := ?_, hk := hk, hsame := ?_, hout := ?_, hread := ?_ }
  · simp only [rs3]; rw [List.getElem?_set_self hlt]
  · intro l hl; simp only [rs3]; rw [List.getElem?_set_ne (Ne.symm hl)]
  · intro l r hl hr hkr
    have := of_allL hout l r hr
    simp only [Bool.or_eq_true, beq_iff_eq, hl, false_or, List.all_eq_true, bne_iff_ne, ne_eq] at this
    exact this X.k hkr rfl
  · intro l r hl hr hki
    have := of_allL hobl l r hr
    simp only [oblivR, Bool.or_eq_true, beq_iff_eq, hl, false_or, Bool.not_eq_true', decide_eq_false_iff_not,
      hki, not_true_eq_false] at this
    cases r with
    | comp ins o e =>
      match ins, this with
      | [x, k'], h =>
        simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq, Bool.not_eq_true'] at h
        obtain ⟨⟨hk', hx⟩, he⟩ := h
        subst hk'
        exact ⟨x, o, e, rfl, hx, eval_noV1 e he⟩
      | [], h => simp at h
      | [_], h => simp at h
      | _ :: _ :: _ :: _, h => simp at h
    | fork _ _ => simp at this
    | branch _ _ _ _ => simp at this
    | mux _ _ _ _ => simp at this
    | cm _ _ _ _ => simp at this
    | sink _ => simp at this

/-- **The pass, forward.** -/
theorem const_forward (h : check rules X = true) {σ0 t : Store Nat Nat} {n : Nat}
    (h0 : ∀ ch, X.na ≤ ch → σ0 ch = [])
    (hr : Run (step (graph rules)) σ0 n t) (ht : Terminal (step (graph rules)) t) :
    ∃ t' m, Run (step (graph (rs3 rules X))) σ0 m t' ∧ Terminal (step (graph (rs3 rules X))) t' ∧
      ∀ ch, ch ∉ changed X → t' ch = t ch := by
  have P := parts rules X h
  have he := emp0 P h0
  obtain ⟨t2, m2, r2, ht2, o2⟩ := forward2 (patTest rules X P.test)
    ⟨he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal])⟩
    hr ht
  have hinv := inv_rs2 P h0
  have r2p := swap_run (hC2 P) (hC2p P) hsame2 (agree P) hinv r2
  have ht2p := (swap_terminal (hC2 P) (hC2p P) hsame2 (agree P) (hinv m2 t2 r2)).mpr ht2
  obtain ⟨t3, m3, r3, ht3, o3⟩ := Oblivious.forward (patObl P.obl) r2p ht2p
  refine ⟨t3, m3, r3, ht3, fun ch hc => ?_⟩
  simp only [changed, List.mem_cons, List.not_mem_nil, or_false, not_or] at hc
  rw [o3 ch hc.2.2.2.2, o2 ch hc.1 hc.2.1 hc.2.2.1 hc.2.2.2.1]

/-- **The pass, backward.** -/
theorem const_backward (h : check rules X = true) {σ0 t' : Store Nat Nat} {n : Nat}
    (h0 : ∀ ch, X.na ≤ ch → σ0 ch = [])
    (hr : Run (step (graph (rs3 rules X))) σ0 n t') (ht : Terminal (step (graph (rs3 rules X))) t') :
    ∃ t m, Run (step (graph rules)) σ0 m t ∧ Terminal (step (graph rules)) t ∧
      ∀ ch, ch ∉ changed X → t ch = t' ch := by
  have P := parts rules X h
  have he := emp0 P h0
  have hinv := inv_rs2 P h0
  obtain ⟨t2, m2, r2p, ht2p, o2⟩ := Oblivious.backward (patObl P.obl) hr ht
  have r2 := swap_run_back (hC2 P) (hC2p P) hsame2 (agree P) hinv r2p
  have ht2 := (swap_terminal (hC2 P) (hC2p P) hsame2 (agree P) (hinv m2 t2 r2)).mp ht2p
  obtain ⟨t1, m1, r1, ht1, o1⟩ := backward2 (patTest rules X P.test)
    ⟨he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal]), he _ (by simp [internal])⟩
    r2 ht2
  refine ⟨t1, m1, r1, ht1, fun ch hc => ?_⟩
  simp only [changed, List.mem_cons, List.not_mem_nil, or_false, not_or] at hc
  rw [o1 ch hc.1 hc.2.1 hc.2.2.1 hc.2.2.2.1, o2 ch hc.2.2.2.2]

end Formal.Rewrite.ConstPass
