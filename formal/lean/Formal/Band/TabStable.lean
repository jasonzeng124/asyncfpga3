import Formal.Band.TabTree
import Formal.Cells.SettleAll

/-!
# Formal.Band.TabStable -- a settling cone stays constant once its inputs are, from a checked table (shard A, 2026-11-29)

**Problem, plainly.** A steer's condition is computed by a combinational cone (a compare, its carry chain, the operand
latches opened by the launch). The steer race needs: from some time on, the condition's value no longer changes, for
every operand. B's `SettleAll.settle_all` states that with a valuation of the whole cone as a premise. Here nothing is
assumed about values: every listed gate's output is DETERMINED by its "stable" pins (whatever values they hold) and its
"known" pins (held at stated values, e.g. a latch's enable at 1); the other pins (a latch's feedback) do not matter
(`detB`, checked on the INIT for every assignment of the stable pins). If every stable root holds SOME value on its
window, every listed gate holds some value on its window. Delays: `pk kn kd` in a corner slice (`TabTree.Bd`).

**Proved.**
- `asgOfBits_enc`: an assignment read from the bits of a number covers every Bool assignment of a pin list.
- `stable_tree`: the generic statement (comb / root predicates, as `ForceTree.force_tree`).
- `tab_stable`: the same from a table whose side conditions are one Bool (`chkS`).

**Not covered:** which value the cone settles to (any; the steer only needs it not to move); the table of a real route
(the generator's job).
-/

namespace Formal.Band.TabStable
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Timing.SpecLoop Formal.Timing.Island
  Formal.Band.TabTree Formal.Cells.StartBound

/-- The assignment of `ss` read from the bits of `m` (pin `ss[i]` gets bit `i`). -/
def asgOfBits : List Nat → Nat → List (Nat × Bool)
  | [], _ => []
  | j :: js, m => (j, m % 2 == 1) :: asgOfBits js (m / 2)

/-- The number whose bits are `s` on `ss`. -/
def enc (s : Nat → Bool) : List Nat → Nat
  | [] => 0
  | j :: js => (if s j then 1 else 0) + 2 * enc s js

theorem enc_lt (s : Nat → Bool) : ∀ ss : List Nat, enc s ss < 2 ^ ss.length
  | [] => by simp [enc]
  | j :: js => by
    have := enc_lt s js
    simp only [enc, List.length_cons, Nat.pow_succ]
    split <;> omega

theorem asgOfBits_enc (s : Nat → Bool) : ∀ ss : List Nat, asgOfBits ss (enc s ss) = ss.map fun j => (j, s j)
  | [] => rfl
  | j :: js => by
    simp only [asgOfBits, enc, List.map_cons, List.cons.injEq, Prod.mk.injEq, true_and]
    constructor
    · cases s j <;> simp <;> omega
    · have h : ((if s j = true then 1 else 0) + 2 * enc s js) / 2 = enc s js := by split <;> omega
      rw [h]; exact asgOfBits_enc s js

/-- Every pin `j < k` is assigned (by `ks` or `ss`): then the gate is forced by any assignment (`forcesP_all`). -/
def fullB (k : Nat) (ks : List (Nat × Bool)) (ss : List Nat) : Bool :=
  (List.range k).all fun j => ss.contains j || (ks.map Prod.fst).contains j

/-- Is the gate's output determined by the known pins `ks` and the stable pins `ss`, for every assignment of `ss`?
Rows that assign every pin need no enumeration. -/
def detB (k init : Nat) (ks : List (Nat × Bool)) (ss : List Nat) : Bool :=
  fullB k ks ss ||
  (List.range (2 ^ ss.length)).all fun m =>
    ForcesP k init (ks ++ asgOfBits ss m) true || ForcesP k init (ks ++ asgOfBits ss m) false

/-- Forcing survives more constraints. -/
theorem forcesP_mono {k init : Nat} {a1 a2 : List (Nat × Bool)} {q : Bool} (hs : ∀ e ∈ a1, e ∈ a2)
    (h : ForcesP k init a1 q = true) : ForcesP k init a2 q = true := by
  simp only [ForcesP, List.all_eq_true, List.mem_range, Bool.or_eq_true, Bool.not_eq_true'] at h ⊢
  intro a ha
  rcases h a ha with h1 | h1
  · left
    simp only [List.all_eq_false] at h1 ⊢
    obtain ⟨e, he, hf⟩ := h1
    exact ⟨e, hs e he, hf⟩
  · right; exact h1

theorem detB_sound {k init : Nat} {ks : List (Nat × Bool)} {ss : List Nat} (h : detB k init ks ss = true)
    (s : Nat → Bool) : ∃ b, ForcesP k init (ks ++ ss.map fun j => (j, s j)) b = true := by
  simp only [detB, Bool.or_eq_true] at h
  rcases h with hfull | h
  · -- every pin assigned: the full assignment `v` (ks first, then ss) is a sub-list of the constraints
    let v : Nat → Bool := fun j => match ks.lookup j with
      | some b => b
      | none => s j
    refine ⟨Nat.testBit init (addr k v), forcesP_mono ?_ (Formal.Cells.SettleAll.forcesP_all k init v)⟩
    intro e he
    simp only [List.mem_map, List.mem_range] at he
    obtain ⟨j, hj, rfl⟩ := he
    simp only [fullB, List.all_eq_true, List.mem_range, Bool.or_eq_true, List.contains_iff_mem] at hfull
    cases hl : ks.lookup j with
    | some b =>
      apply List.mem_append_left
      simp only [v, hl]
      obtain ⟨l1, l2, hl12, -⟩ := List.lookup_eq_some_iff.mp hl
      rw [hl12]; simp
    | none =>
      apply List.mem_append_right
      have hss : j ∈ ss := by
        rcases hfull j hj with h1 | h1
        · exact h1
        · exfalso
          simp only [List.mem_map] at h1
          obtain ⟨e, he, hej⟩ := h1
          have := List.lookup_eq_none_iff.mp hl e he
          simp [hej] at this
      simp only [v, hl, List.mem_map]
      exact ⟨j, hss, rfl⟩
  · simp only [List.all_eq_true, List.mem_range, Bool.or_eq_true] at h
    rcases h _ (enc_lt s ss) with h1 | h1
    · exact ⟨true, by rw [← asgOfBits_enc]; exact h1⟩
    · exact ⟨false, by rw [← asgOfBits_enc]; exact h1⟩

/-- **A stability tree.** Every non-root node is determined by its known pins (sources holding stated values) and its
stable pins (sources that are roots or lower-rank nodes); every stable root holds some value on its window. Then every
node holds some value on its window. -/
theorem stable_tree {p : DelayPar} {c : ℚ} {x : Beh}
    (comb sroot : Nat → Prop) (ρ : Nat → Nat) (gate : Nat → Gate) (src : Nat → Nat → Nat)
    (arcs : Nat → Nat → List Arc) (S : Nat → Nat) (ss : Nat → List Nat) (ks : Nat → List (Nat × Bool))
    (L U : Nat → Nat → Nat) (a : Nat → Nat) (E : Nat)
    (hg : ∀ w, comb w → (gate w).out = w ∧ CGateOK p c (gate w) (src w) (arcs w) (S w) x)
    (hLU : ∀ w, comb w → ∀ j, j < (gate w).k → ∀ D, SumAdm p c (arcs w j) D → L w j ≤ D ∧ D ≤ U w j)
    (hdet : ∀ w, comb w → ∀ s : Nat → Bool,
      ∃ b, ForcesP (gate w).k (gate w).init (ks w ++ (ss w).map fun j => (j, s j)) b = true)
    (hss : ∀ w, comb w → ∀ j ∈ ss w, j < (gate w).k ∧
      (sroot (src w j) ∨ (comb (src w j) ∧ ρ (src w j) < ρ w)) ∧ a (src w j) + U w j ≤ a w)
    (hks : ∀ w, comb w → ∀ e ∈ ks w, e.1 < (gate w).k ∧
      (∀ t, a (src w e.1) ≤ t → t ≤ E → x (src w e.1) t = e.2) ∧ a (src w e.1) + U w e.1 ≤ a w)
    (hS : ∀ w, comb w → S w ≤ a w)
    (hroot : ∀ r, sroot r → ∃ v, ∀ t, a r ≤ t → t ≤ E → x r t = v) :
    ∀ w, comb w → ∃ v, ∀ t, a w ≤ t → t ≤ E → x w t = v := by
  intro w
  induction hr : ρ w using Nat.strong_induction_on generalizing w with
  | _ n ih =>
    intro hw
    -- every stable pin's source holds some value on its window
    have hsrc : ∀ j ∈ ss w, ∃ v, ∀ t, a (src w j) ≤ t → t ≤ E → x (src w j) t = v := by
      intro j hj
      obtain ⟨-, hj2, -⟩ := hss w hw j hj
      rcases hj2 with hrt | ⟨hc, hlt⟩
      · exact hroot _ hrt
      · exact ih _ (hr ▸ hlt) _ rfl hc
    choose! sv hsv using hsrc
    obtain ⟨b, hb⟩ := hdet w hw sv
    refine ⟨b, fun t h1 h2 => ?_⟩
    obtain ⟨hout, F, -, hFt⟩ := hg w hw
    obtain ⟨hrd, ho⟩ := hFt t (le_trans (hS w hw) h1)
    rw [← hout, ho]
    apply forcesP_sound hb
    intro e he
    rcases List.mem_append.mp he with he | he
    · obtain ⟨hk, hkv, hka⟩ := hks w hw e he
      refine ⟨hk, ?_⟩
      obtain ⟨r1, r2⟩ := hrd e.1 hk
      obtain ⟨b1, b2⟩ := hLU w hw e.1 hk _ r2
      exact hkv (F e.1 t) (by omega) (by omega)
    · simp only [List.mem_map] at he
      obtain ⟨j, hj, rfl⟩ := he
      obtain ⟨hk, -, hja⟩ := hss w hw j hj
      refine ⟨hk, ?_⟩
      obtain ⟨r1, r2⟩ := hrd j hk
      obtain ⟨b1, b2⟩ := hLU w hw j hk _ r2
      exact hsv j hj (F j t) (by omega) (by omega)

/-! ## The table -/

/-- One gate of a stability table: its pins' copy chains, its stable pins, its known pins with their values, its
window start offset, its rank. -/
structure SRow where
  gate : Gate
  pcs : List PinChain
  ss : List Nat
  ks : List (Nat × Bool)
  ao : Nat
  rk : Nat
  deriving Inhabited

/-- A node holding a stated value on `[t0 + ao, E]` (a known root), or some value (a stable root: `val = none`). -/
structure KRoot where
  node : Nat
  val : Option Bool
  ao : Nat
  deriving Inhabited

def SRow.src (r : SRow) (j : Nat) : Nat := (r.pcs.getD j ⟨0, []⟩).src
def SRow.U (B : Bd) (r : SRow) (j : Nat) : Nat := ((pinArcs r.gate r.pcs j).map B.hi).sum

def isSRow (rows : List SRow) (u : Nat) : Bool := rows.any fun r => r.gate.out == u
def sRowOf (rows : List SRow) (u : Nat) : SRow := (rows.find? fun r => r.gate.out == u).getD default
def isKRoot (roots : List KRoot) (u : Nat) : Bool := roots.any fun q => q.node == u
def kRootOf (roots : List KRoot) (u : Nat) : KRoot := (roots.find? fun q => q.node == u).getD default
def aoS (rows : List SRow) (roots : List KRoot) (u : Nat) : Nat :=
  if isSRow rows u then (sRowOf rows u).ao else (kRootOf roots u).ao

/-- The per-gate side conditions. A known pin's source must be a known root with that value. -/
def sRowOK (B : Bd) (rows : List SRow) (roots : List KRoot) (Smax : Nat) (r : SRow) : Bool :=
  pinsOK r.gate r.pcs && detB r.gate.k r.gate.init r.ks r.ss &&
  (List.range r.gate.k).all (fun j => ordB (pinArcs r.gate r.pcs j)) &&
  decide (2 * cStartN' r.gate r.pcs ≤ Smax) &&
  r.ss.all (fun j => decide (j < r.gate.k) &&
    ((isKRoot roots (r.src j) && (kRootOf roots (r.src j)).val == none) ||
      (isSRow rows (r.src j) && decide ((sRowOf rows (r.src j)).rk < r.rk))) &&
    decide (aoS rows roots (r.src j) + r.U B j ≤ r.ao)) &&
  r.ks.all (fun e => decide (e.1 < r.gate.k) &&
    ((!isSRow rows (r.src e.1) && isKRoot roots (r.src e.1) && (kRootOf roots (r.src e.1)).val == some e.2) ||
     (isSRow rows (r.src e.1) && (sRowOf rows (r.src e.1)).gate.k == 0 &&
      (sRowOf rows (r.src e.1)).gate.init.testBit 0 == e.2)) &&
    decide (aoS rows roots (r.src e.1) + r.U B e.1 ≤ r.ao))

def chkS (B : Bd) (rows : List SRow) (roots : List KRoot) (Smax : Nat) : Bool :=
  decide ((rows.map fun r => r.gate.out).Nodup) && rows.all (fun r => !isKRoot roots r.gate.out) &&
  rows.all (sRowOK B rows roots Smax)

theorem sRowOf_mem {rows : List SRow} {u : Nat} (h : isSRow rows u = true) :
    sRowOf rows u ∈ rows ∧ (sRowOf rows u).gate.out = u := by
  simp only [isSRow, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨r, hr, hru⟩ := h
  cases hf : rows.find? (fun r => r.gate.out == u) with
  | none => rw [List.find?_eq_none] at hf; exact absurd (by simp [hru]) (hf r hr)
  | some r' =>
    have h2 := List.find?_some hf
    simp only [beq_iff_eq] at h2
    simp only [sRowOf, hf, Option.getD_some]
    exact ⟨List.mem_of_find?_eq_some hf, h2⟩

theorem kRootOf_mem {roots : List KRoot} {u : Nat} (h : isKRoot roots u = true) :
    kRootOf roots u ∈ roots ∧ (kRootOf roots u).node = u := by
  simp only [isKRoot, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨r, hr, hru⟩ := h
  cases hf : roots.find? (fun q => q.node == u) with
  | none => rw [List.find?_eq_none] at hf; exact absurd (by simp [hru]) (hf r hr)
  | some r' =>
    have h2 := List.find?_some hf
    simp only [beq_iff_eq] at h2
    simp only [kRootOf, hf, Option.getD_some]
    exact ⟨List.mem_of_find?_eq_some hf, h2⟩

theorem isSRow_of_mem {rows : List SRow} {r : SRow} (h : r ∈ rows) : isSRow rows r.gate.out = true := by
  simp only [isSRow, List.any_eq_true, beq_iff_eq]; exact ⟨r, h, rfl⟩

theorem sRowOf_eq {rows : List SRow} (hn : (rows.map fun r => r.gate.out).Nodup) {r : SRow} (h : r ∈ rows) :
    sRowOf rows r.gate.out = r := by
  obtain ⟨h1, h2⟩ := sRowOf_mem (isSRow_of_mem h)
  exact List.inj_on_of_nodup_map hn h1 h h2

/-- **A stability tree from a checked table.** Known roots hold their stated values and stable roots some value on
`[t0 + ao, E]`; then every listed gate's output holds some value on `[t0 + ao, E]`. -/
theorem tab_stable {B : Bd} (hB : B.OK) {c : ℚ} {x : Beh} (hc0 : (B.a : ℚ) / B.n ≤ c)
    (hc1 : c ≤ (B.b : ℚ) / B.n) (rows : List SRow) (roots : List KRoot) (Smax t0 E : Nat)
    (hchk : chkS B rows roots Smax = true)
    (hcg : ∀ r ∈ rows, CGateOK (pk B.kn B.kd) c r.gate (fun i => (r.pcs.getD i ⟨0, []⟩).src) (pinArcs r.gate r.pcs)
      (cStart (pk B.kn B.kd) r.gate r.pcs) x)
    (hS : Smax ≤ t0)
    (hroot : ∀ q ∈ roots, ∀ t, t0 + q.ao ≤ t → t ≤ E → ∀ b, q.val = some b → x q.node t = b)
    (hsroot : ∀ q ∈ roots, q.val = none → ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v) :
    ∀ r ∈ rows, ∃ v, ∀ t, t0 + r.ao ≤ t → t ≤ E → x r.gate.out t = v := by
  simp only [chkS, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true'] at hchk
  obtain ⟨⟨hnd, hnr⟩, hok⟩ := hchk
  have hrow : ∀ w, isSRow rows w = true → sRowOK B rows roots Smax (sRowOf rows w) = true :=
    fun w hw => hok _ (sRowOf_mem hw).1
  have hnotrow : ∀ u, isKRoot roots u = true → isSRow rows u = false := by
    intro u hu
    cases e : isSRow rows u
    · rfl
    · have := hnr _ (sRowOf_mem e).1
      rw [(sRowOf_mem e).2, hu] at this
      exact absurd this (by decide)
  have key := stable_tree (p := pk B.kn B.kd) (c := c) (x := x) (fun w => isSRow rows w = true)
    (fun u => isKRoot roots u = true ∧ (kRootOf roots u).val = none)
    (fun w => (sRowOf rows w).rk) (fun w => (sRowOf rows w).gate) (fun w j => (sRowOf rows w).src j)
    (fun w j => pinArcs (sRowOf rows w).gate (sRowOf rows w).pcs j)
    (fun w => cStart (pk B.kn B.kd) (sRowOf rows w).gate (sRowOf rows w).pcs)
    (fun w => (sRowOf rows w).ss) (fun w => (sRowOf rows w).ks)
    (fun w j => ((pinArcs (sRowOf rows w).gate (sRowOf rows w).pcs j).map B.lo).sum) (fun w j => (sRowOf rows w).U B j)
    (fun u => t0 + aoS rows roots u) E
    (fun w hw => ⟨(sRowOf_mem hw).2, hcg _ (sRowOf_mem hw).1⟩)
    (fun w hw j hj D hD => by
      have h := hrow w hw
      simp only [sRowOK, Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
      exact sumAdm_slice hB hc0 hc1 _ _ (h.1.1.1.2 j hj) hD)
    (fun w hw s => by
      have h := hrow w hw
      simp only [sRowOK, Bool.and_eq_true] at h
      exact detB_sound h.1.1.1.1.2 s)
    (fun w hw j hj => by
      have h := hrow w hw
      simp only [sRowOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, Bool.or_eq_true, beq_iff_eq] at h
      obtain ⟨⟨h1, h2⟩, h3⟩ := h.1.2 j hj
      have hao : aoS rows roots w = (sRowOf rows w).ao := by simp [aoS, hw]
      refine ⟨h1, ?_, by rw [hao]; omega⟩
      rcases h2 with ⟨hk, hv⟩ | ⟨hs, hlt⟩
      · exact Or.inl ⟨hk, hv⟩
      · exact Or.inr ⟨hs, hlt⟩)
    (fun w hw e he => by
      have h := hrow w hw
      simp only [sRowOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, Bool.not_eq_true', beq_iff_eq,
        Bool.or_eq_true] at h
      obtain ⟨⟨h1, h2⟩, h5⟩ := h.2 e he
      have hao : aoS rows roots w = (sRowOf rows w).ao := by simp [aoS, hw]
      refine ⟨h1, fun t ht1 ht2 => ?_, by rw [hao]; omega⟩
      rcases h2 with ⟨⟨h2, h3⟩, h4⟩ | ⟨⟨h2, h3⟩, h4⟩
      · obtain ⟨hq, hqn⟩ := kRootOf_mem h3
        have haoq : aoS rows roots ((sRowOf rows w).src e.1) = (kRootOf roots ((sRowOf rows w).src e.1)).ao := by
          simp [aoS, h2]
        have := hroot _ hq t (by rw [haoq] at ht1; exact ht1) ht2 e.2 h4
        rw [hqn] at this; exact this
      · -- a constant gate (k = 0) of the table: its output is its INIT bit 0 from its start on
        obtain ⟨hm, ho⟩ := sRowOf_mem h2
        obtain ⟨F, -, hFt⟩ := hcg _ hm
        have hc := hrow _ h2
        simp only [sRowOK, Bool.and_eq_true, decide_eq_true_eq] at hc
        have hst := hc.1.1.2
        have h6 := cStart_le_m (sane_pk hB.1 hB.2.1) (sRowOf rows ((sRowOf rows w).src e.1)).gate
          (sRowOf rows ((sRowOf rows w).src e.1)).pcs
        have h7 := mOf_pk_le hB.1 hB.2.1
        have h8 := Nat.mul_le_mul_right (cStartN' (sRowOf rows ((sRowOf rows w).src e.1)).gate
          (sRowOf rows ((sRowOf rows w).src e.1)).pcs) h7
        obtain ⟨-, hout⟩ := hFt t (by omega)
        rw [ho] at hout
        rw [hout, h3]
        simpa [addr] using h4)
    (fun w hw => by
      have h := hrow w hw
      simp only [sRowOK, Bool.and_eq_true, decide_eq_true_eq] at h
      have h1 := cStart_le_m (sane_pk hB.1 hB.2.1) (sRowOf rows w).gate (sRowOf rows w).pcs
      have h2 := mOf_pk_le hB.1 hB.2.1
      have h3 := Nat.mul_le_mul_right (cStartN' (sRowOf rows w).gate (sRowOf rows w).pcs) h2
      have := h.1.1.2
      omega)
    (fun u ⟨hu, hv⟩ => by
      obtain ⟨hq, hqn⟩ := kRootOf_mem hu
      have haoq : aoS rows roots u = (kRootOf roots u).ao := by simp [aoS, hnotrow u hu]
      obtain ⟨v, hv'⟩ := hsroot _ hq hv
      exact ⟨v, fun t h1 h2 => by rw [← hqn]; exact hv' t (by rw [haoq] at h1; exact h1) h2⟩)
  intro r hr
  have hw := isSRow_of_mem hr
  have hao : aoS rows roots r.gate.out = r.ao := by simp [aoS, hw, sRowOf_eq hnd hr]
  obtain ⟨v, hv⟩ := key _ hw
  exact ⟨v, fun t h1 h2 => hv t (by rw [hao]; exact h1) h2⟩

end Formal.Band.TabStable
