import Formal.Band.TabTree
import Formal.Cells.CtlChain

/-!
# Formal.Band.TabMem -- a forcing tree through C-elements, from a checked table (shard A, 2026-11-29)

**Problem, plainly.** A steer's request reaches it through the request line and the steer's own join, a C-element
(a LUT reading its own output). B's `ForceTree.force_tree` cannot go through a gate that reads itself; B's
`CtlChain.hold_mem` can: a C-element that holds `w` just before `s`, with pins that (together with its feedback at `w`)
force `w`, keeps `w` as long as those pins do. This file joins the two: a ranked forcing tree whose nodes may be
storage gates (one feedback pin), each of which must already hold its value just before its window (a PREMISE, e.g.
"the steer's join has returned to 0 before the launch", the four-phase protocol), and whose feedback pin's minimum
delay is at least 1 ps.

**Proved.**
- `force_tree_mem`: the generic statement.
- `tab_mem`: the same from a table (`MRow`, one Bool `chkM`), at `pk kn kd` in a corner slice.

**Not covered:** the premises themselves (each storage row's value before its window).
-/

namespace Formal.Band.TabMem
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Timing.SpecLoop Formal.Timing.Island
  Formal.Cells.ForceTree Formal.Cells.SpecFbChain Formal.Cells.CtlChain Formal.Band.TabTree Formal.Cells.StartBound

/-- The feedback entry of a storage gate's forcing assignment. -/
def fbAsg (fb : Option Nat) (v : Bool) : List (Nat × Bool) :=
  match fb with
  | some f => [(f, v)]
  | none => []

/-- **A forcing tree through storage gates.** -/
theorem force_tree_mem {p : DelayPar} {c : ℚ} {x : Beh}
    (comb root : Nat → Prop) (ρ : Nat → Nat) (gate : Nat → Gate) (src : Nat → Nat → Nat)
    (arcs : Nat → Nat → List Arc) (S : Nat → Nat) (val : Nat → Bool) (ps : Nat → List Nat) (fb : Nat → Option Nat)
    (L U : Nat → Nat → Nat) (a b : Nat → Nat)
    (hg : ∀ w, comb w → (gate w).out = w ∧ CGateOK p c (gate w) (src w) (arcs w) (S w) x)
    (hLU : ∀ w, comb w → ∀ j, j < (gate w).k → ∀ D, SumAdm p c (arcs w j) D → L w j ≤ D ∧ D ≤ U w j)
    (hF : ∀ w, comb w → ForcesP (gate w).k (gate w).init (asgOf src val w (ps w) ++ fbAsg (fb w) (val w)) (val w) = true)
    (hps : ∀ w, comb w → ∀ j ∈ ps w, j < (gate w).k ∧
      (root (src w j) ∨ (comb (src w j) ∧ ρ (src w j) < ρ w)))
    (hfb : ∀ w, comb w → ∀ f, fb w = some f → f < (gate w).k ∧ src w f = w ∧ 1 ≤ L w f)
    (hwin : ∀ w, comb w → ∀ j ∈ ps w, a (src w j) + U w j ≤ a w ∧ b w ≤ b (src w j) + L w j)
    (hS : ∀ w, comb w → S w ≤ a w)
    (hpre : ∀ w, comb w → ∀ f, fb w = some f → ∀ t, a w ≤ t + U w f → t < a w → x w t = val w)
    (hroot : ∀ r, root r → ∀ t, a r ≤ t → t ≤ b r → x r t = val r) :
    ∀ w, comb w → ∀ t, a w ≤ t → t ≤ b w → x w t = val w := by
  intro w
  induction hr : ρ w using Nat.strong_induction_on generalizing w with
  | _ n ih =>
    intro hw
    -- every forcing pin's source shows its value on its window
    have hsrc : ∀ j ∈ ps w, ∀ u, a (src w j) ≤ u → u ≤ b (src w j) → x (src w j) u = val (src w j) := by
      intro j hj u h1 h2
      obtain ⟨-, hsj⟩ := hps w hw j hj
      rcases hsj with hrt | ⟨hc, hlt⟩
      · exact hroot _ hrt _ h1 h2
      · exact ih _ (hr ▸ hlt) _ rfl hc _ h1 h2
    obtain ⟨hout, hgo⟩ := hg w hw
    cases hfw : fb w with
    | none =>
      intro t h1 h2
      obtain ⟨F, -, hFt⟩ := hgo
      obtain ⟨hrd, ho⟩ := hFt t (le_trans (hS w hw) h1)
      have hF' := hF w hw
      rw [hfw] at hF'
      simp only [fbAsg, List.append_nil] at hF'
      rw [hout] at ho; rw [ho]
      apply forcesP_sound hF'
      intro e he
      simp only [asgOf, List.mem_map] at he
      obtain ⟨j, hj, rfl⟩ := he
      obtain ⟨hjk, -⟩ := hps w hw j hj
      refine ⟨hjk, ?_⟩
      obtain ⟨r1, r2⟩ := hrd j hjk
      obtain ⟨b1, b2⟩ := hLU w hw j hjk _ r2
      obtain ⟨w1, w2⟩ := hwin w hw j hj
      exact hsrc j hj (F j t) (by omega) (by omega)
    | some f =>
      obtain ⟨hfk, hfs, hfl⟩ := hfb w hw f hfw
      have hF' := hF w hw
      rw [hfw] at hF'
      intro t h1 h2
      have := hold_mem (g := gate w) (src := src w) (arcs := arcs w) (S := S w) (x := x) hgo
        (lo := L w) (hi := U w) (fun i hi D hD => hLU w hw i hi D hD) (ps w)
        (fun j hj => (hps w hw j hj).1) hfk (by rw [hfs, hout]) hfl (fun j => val (src w j)) (val w)
        (fun _ => false) (fun _ => false)
        (fun v _ hP hv => by
          have hs := forcesP_sound hF' v
          apply hs
          intro e he
          rcases List.mem_append.mp he with he | he
          · simp only [asgOf, List.mem_map] at he
            obtain ⟨j, hj, rfl⟩ := he
            exact ⟨(hps w hw j hj).1, hP j hj⟩
          · simp only [fbAsg, List.mem_singleton] at he
            subst he; exact ⟨hfk, hv⟩)
        (fun i _ h => absurd h (by decide)) (s := a w) (E := b w) (hS w hw)
        (fun u h3 h4 => by rw [hout]; exact hpre w hw f hfw u h3 h4)
        (fun j hj u h3 h4 => by
          obtain ⟨w1, w2⟩ := hwin w hw j hj
          exact hsrc j hj u (by omega) (by omega)) t h1 h2
      rw [hout] at this; exact this

/-! ## The table -/

/-- One gate of a forcing table with storage: as `TabTree.Row`, plus the feedback pin of a storage gate. -/
structure MRow where
  gate : Gate
  pcs : List PinChain
  ps : List Nat
  fb : Option Nat
  ao : Nat
  bo : Nat
  rk : Nat
  deriving Inhabited

def MRow.src (r : MRow) (j : Nat) : Nat := (r.pcs.getD j ⟨0, []⟩).src
def MRow.L (B : Bd) (r : MRow) (j : Nat) : Nat := ((pinArcs r.gate r.pcs j).map B.lo).sum
def MRow.U (B : Bd) (r : MRow) (j : Nat) : Nat := ((pinArcs r.gate r.pcs j).map B.hi).sum

def isMRow (rows : List MRow) (u : Nat) : Bool := rows.any fun r => r.gate.out == u
def mRowOf (rows : List MRow) (u : Nat) : MRow := (rows.find? fun r => r.gate.out == u).getD default
def aoM (rows : List MRow) (roots : List Root) (u : Nat) : Nat :=
  if isMRow rows u then (mRowOf rows u).ao else (rootOf roots u).ao
def boM (rows : List MRow) (roots : List Root) (u : Nat) : Nat :=
  if isMRow rows u then (mRowOf rows u).bo else (rootOf roots u).bo

def mRowOK (B : Bd) (rows : List MRow) (roots : List Root) (val : Nat → Bool) (Smax : Nat) (r : MRow) : Bool :=
  pinsOK r.gate r.pcs &&
  ForcesP r.gate.k r.gate.init ((r.ps.map fun j => (j, val (r.src j))) ++ fbAsg r.fb (val r.gate.out)) (val r.gate.out) &&
  (List.range r.gate.k).all (fun j => ordB (pinArcs r.gate r.pcs j)) &&
  decide (2 * cStartN' r.gate r.pcs ≤ Smax) &&
  (match r.fb with
    | some f => decide (f < r.gate.k) && r.src f == r.gate.out && decide (1 ≤ r.L B f)
    | none => true) &&
  r.ps.all fun j => decide (j < r.gate.k) &&
    (isRoot roots (r.src j) || (isMRow rows (r.src j) && decide ((mRowOf rows (r.src j)).rk < r.rk))) &&
    decide (aoM rows roots (r.src j) + r.U B j ≤ r.ao) && decide (r.bo ≤ boM rows roots (r.src j) + r.L B j)

def chkM (B : Bd) (rows : List MRow) (roots : List Root) (val : Nat → Bool) (Smax : Nat) : Bool :=
  decide ((rows.map fun r => r.gate.out).Nodup) && decide ((roots.map fun q => q.node).Nodup) &&
  rows.all (fun r => !isRoot roots r.gate.out) && rows.all (mRowOK B rows roots val Smax)

theorem mRowOf_mem {rows : List MRow} {u : Nat} (h : isMRow rows u = true) :
    mRowOf rows u ∈ rows ∧ (mRowOf rows u).gate.out = u := by
  simp only [isMRow, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨r, hr, hru⟩ := h
  cases hf : rows.find? (fun r => r.gate.out == u) with
  | none => rw [List.find?_eq_none] at hf; exact absurd (by simp [hru]) (hf r hr)
  | some r' =>
    have h2 := List.find?_some hf
    simp only [beq_iff_eq] at h2
    simp only [mRowOf, hf, Option.getD_some]
    exact ⟨List.mem_of_find?_eq_some hf, h2⟩

theorem isMRow_of_mem {rows : List MRow} {r : MRow} (h : r ∈ rows) : isMRow rows r.gate.out = true := by
  simp only [isMRow, List.any_eq_true, beq_iff_eq]; exact ⟨r, h, rfl⟩

theorem mRowOf_eq {rows : List MRow} (hn : (rows.map fun r => r.gate.out).Nodup) {r : MRow} (h : r ∈ rows) :
    mRowOf rows r.gate.out = r := by
  obtain ⟨h1, h2⟩ := mRowOf_mem (isMRow_of_mem h)
  exact List.inj_on_of_nodup_map hn h1 h h2

/-- **A forcing table through storage gates, numeric windows `[t0 + ao, t0 + bo]`.** Each storage row must hold its
value on `[t0 + ao - Ufb, t0 + ao)` (premise `hpre`). -/
theorem tab_mem {B : Bd} (hB : B.OK) {c : ℚ} {x : Beh} (hc0 : (B.a : ℚ) / B.n ≤ c) (hc1 : c ≤ (B.b : ℚ) / B.n)
    (rows : List MRow) (roots : List Root) (val : Nat → Bool) (Smax t0 : Nat)
    (hchk : chkM B rows roots val Smax = true)
    (hcg : ∀ r ∈ rows, CGateOK (pk B.kn B.kd) c r.gate (fun i => (r.pcs.getD i ⟨0, []⟩).src) (pinArcs r.gate r.pcs)
      (cStart (pk B.kn B.kd) r.gate r.pcs) x)
    (hS : Smax ≤ t0)
    (hpre : ∀ r ∈ rows, ∀ f, r.fb = some f → ∀ t, t0 + r.ao ≤ t + r.U B f → t < t0 + r.ao →
      x r.gate.out t = val r.gate.out)
    (hroot : ∀ q ∈ roots, ∀ t, t0 + q.ao ≤ t → t ≤ t0 + q.bo → x q.node t = val q.node) :
    ∀ r ∈ rows, ∀ t, t0 + r.ao ≤ t → t ≤ t0 + r.bo → x r.gate.out t = val r.gate.out := by
  simp only [chkM, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true'] at hchk
  obtain ⟨⟨⟨hnd, hnq⟩, hnr⟩, hok⟩ := hchk
  have hrow : ∀ w, isMRow rows w = true → mRowOK B rows roots val Smax (mRowOf rows w) = true :=
    fun w hw => hok _ (mRowOf_mem hw).1
  have hnotrow : ∀ u, isRoot roots u = true → isMRow rows u = false := by
    intro u hu
    cases e : isMRow rows u
    · rfl
    · have := hnr _ (mRowOf_mem e).1
      rw [(mRowOf_mem e).2, hu] at this
      exact absurd this (by decide)
  have key := force_tree_mem (p := pk B.kn B.kd) (c := c) (x := x) (fun w => isMRow rows w = true)
    (fun u => isRoot roots u = true)
    (fun w => (mRowOf rows w).rk) (fun w => (mRowOf rows w).gate) (fun w j => (mRowOf rows w).src j)
    (fun w j => pinArcs (mRowOf rows w).gate (mRowOf rows w).pcs j)
    (fun w => cStart (pk B.kn B.kd) (mRowOf rows w).gate (mRowOf rows w).pcs) val (fun w => (mRowOf rows w).ps)
    (fun w => (mRowOf rows w).fb) (fun w j => (mRowOf rows w).L B j) (fun w j => (mRowOf rows w).U B j)
    (fun u => t0 + aoM rows roots u) (fun u => t0 + boM rows roots u)
    (fun w hw => ⟨(mRowOf_mem hw).2, hcg _ (mRowOf_mem hw).1⟩)
    (fun w hw j hj D hD => by
      have h := hrow w hw
      simp only [mRowOK, Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
      exact sumAdm_slice hB hc0 hc1 _ _ (h.1.1.1.2 j hj) hD)
    (fun w hw => by
      have h := hrow w hw
      simp only [mRowOK, Bool.and_eq_true] at h
      have := h.1.1.1.1.2
      rw [(mRowOf_mem hw).2] at this
      simpa [asgOf, MRow.src] using this)
    (fun w hw j hj => by
      have h := hrow w hw
      simp only [mRowOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, Bool.or_eq_true] at h
      obtain ⟨⟨⟨h1, h2⟩, -⟩, -⟩ := h.2 j hj
      exact ⟨h1, h2.elim Or.inl fun h4 => Or.inr ⟨h4.1, h4.2⟩⟩)
    (fun w hw f hf => by
      have h := hrow w hw
      simp only [mRowOK, Bool.and_eq_true] at h
      have h5 := h.1.2
      rw [hf] at h5
      simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h5
      obtain ⟨⟨h6, h7⟩, h8⟩ := h5
      exact ⟨h6, by rw [h7, (mRowOf_mem hw).2], h8⟩)
    (fun w hw j hj => by
      have h := hrow w hw
      simp only [mRowOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
      obtain ⟨⟨-, ha⟩, hb⟩ := h.2 j hj
      have hao : aoM rows roots w = (mRowOf rows w).ao := by simp [aoM, hw]
      have hbo : boM rows roots w = (mRowOf rows w).bo := by simp [boM, hw]
      exact ⟨by rw [hao]; omega, by rw [hbo]; omega⟩)
    (fun w hw => by
      have h := hrow w hw
      simp only [mRowOK, Bool.and_eq_true, decide_eq_true_eq] at h
      have h1 := cStart_le_m (sane_pk hB.1 hB.2.1) (mRowOf rows w).gate (mRowOf rows w).pcs
      have h2 := mOf_pk_le hB.1 hB.2.1
      have h3 := Nat.mul_le_mul_right (cStartN' (mRowOf rows w).gate (mRowOf rows w).pcs) h2
      have := h.1.1.2
      have hao : aoM rows roots w = (mRowOf rows w).ao := by simp [aoM, hw]
      rw [hao]; omega)
    (fun w hw f hf t h1 h2 => by
      obtain ⟨hm, ho⟩ := mRowOf_mem hw
      have hao : aoM rows roots w = (mRowOf rows w).ao := by simp [aoM, hw]
      have := hpre _ hm f hf t (by rw [hao] at h1; exact h1) (by rw [hao] at h2; exact h2)
      rw [ho] at this; exact this)
    (fun u hu t h1 h2 => by
      obtain ⟨hq, hqn⟩ := rootOf_mem hu
      have hao : aoM rows roots u = (rootOf roots u).ao := by simp [aoM, hnotrow u hu]
      have hbo : boM rows roots u = (rootOf roots u).bo := by simp [boM, hnotrow u hu]
      have := hroot _ hq t (by rw [hao] at h1; exact h1) (by rw [hbo] at h2; exact h2)
      rw [hqn] at this; exact this)
  intro r hr t h1 h2
  have hw := isMRow_of_mem hr
  have hao : aoM rows roots r.gate.out = r.ao := by simp [aoM, hw, mRowOf_eq hnd hr]
  have hbo : boM rows roots r.gate.out = r.bo := by simp [boM, hw, mRowOf_eq hnd hr]
  exact key _ hw t (by rw [hao]; exact h1) (by rw [hbo]; exact h2)

end Formal.Band.TabMem
