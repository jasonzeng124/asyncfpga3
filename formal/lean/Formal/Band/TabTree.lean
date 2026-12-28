import Formal.Cells.ForceTree
import Formal.Cells.StartBound
import Mathlib.Data.List.Nodup

/-!
# Formal.Band.TabTree -- B's forcing tree, driven by a table, at scatter 1/20 (shard A, 2026-11-29)

**Problem, plainly.** B's `ForceTree.force_tree` says when a node of the Spec gate model shows a fixed value over a
time window: every gate on the way is forced by some of its pins, whose sources hold their values long enough. To use
it on a decoded route, a generator has to list, per gate, the forcing pins and the windows, and Lean has to check the
side conditions. This file turns those side conditions into ONE Bool function over a table (`chk`), evaluated by the
kernel, for the delay parameters `pk kn kd`: no guard (`g = 1`), within-die scatter `kappa = kn / kd`, at every
corner `c` in a slice `[a / n, b / n]` of `[0, 1]` (on the band-rewritten net, `Formal/Target/BandPin.lean`, `c` runs
from tonight's measured operating point to August's; a table per slice covers the whole movement).

**Proved.**
- `lo_le_adm`, `adm_le_hi`, `sumAdm_slice`: per arc, the Nat bounds `floor((1 - kappa) lerp(fmin, smin, a / n))`
  and `ceil((1 + kappa) lerp(fmax, smax, b / n))` contain every admissible delay at every corner of the slice.
- `tab_tree`: if `chk B rows roots val Smax = true`, every listed gate satisfies the collapsed gate relation
  (`CGateOK`), `Smax <= t0`, the window ends `bE` shrink by at most each pin's minimum delay, and every root shows its
  value on `[t0 + ao, bE]`, then every listed gate's output shows its value on `[t0 + ao, bE]`.
- `tab_tree_num`: the same with numeric window ends `t0 + bo`, checked by `chkEnd`.

**Not covered:** which table a route has (the generator's job: `tools-A/race/lean_ramrace.py`); anything outside the
listed gates.
-/

namespace Formal.Band.TabTree
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Timing.SpecLoop Formal.Timing.Island
  Formal.Cells.ForceTree Formal.Cells.StartBound

/-- A slice of the corner range and a scatter: `kappa = kn / kd`, corner `c` in `[a / n, b / n]`. -/
structure Bd where
  kn : Nat
  kd : Nat
  a : Nat
  b : Nat
  n : Nat
  deriving Repr

/-- The delay parameters: no guard, scatter `kn / kd`. -/
def pk (kn kd : Nat) : DelayPar := ⟨1, (kn : ℚ) / kd⟩

def Bd.OK (B : Bd) : Prop := 0 < B.kd ∧ B.kn ≤ B.kd ∧ 0 < B.n

/-- A lower bound on every admissible delay of an arc in the slice: `floor((1 - kappa) lerp(fmin, smin, a / n))`. -/
def Bd.lo (B : Bd) (e : Arc) : Nat := ((B.kd - B.kn) * (B.n * e.fmin + B.a * (e.smin - e.fmin))) / (B.kd * B.n)

/-- An upper bound on every admissible delay of an arc in the slice: `ceil((1 + kappa) lerp(fmax, smax, b / n))`. -/
def Bd.hi (B : Bd) (e : Arc) : Nat :=
  ((B.kd + B.kn) * (B.n * e.fmax + B.b * (e.smax - e.fmax)) + B.kd * B.n - 1) / (B.kd * B.n)

theorem sane_pk {kn kd : Nat} (h : 0 < kd) (hk : kn ≤ kd) : Sane (pk kn kd) := by
  have hkd : (0 : ℚ) < kd := by exact_mod_cast h
  refine ⟨by simp only [pk]; positivity, ?_, by simp only [pk]; norm_num⟩
  simp only [pk]; rw [div_le_one hkd]; exact_mod_cast hk

theorem lerp_ge {f s : Nat} (h : f ≤ s) {c : ℚ} (a n : Nat) (hn : 0 < n) (hc : (a : ℚ) / n ≤ c) :
    ((n * f + a * (s - f) : ℕ) : ℚ) ≤ n * lerp f s c := by
  unfold lerp
  have hn' : (0 : ℚ) < n := by exact_mod_cast hn
  have ha : (a : ℚ) ≤ c * n := by rwa [div_le_iff₀ hn'] at hc
  have hfs : (f : ℚ) ≤ s := by exact_mod_cast h
  push_cast [Nat.cast_sub h]
  nlinarith

theorem lerp_le {f s : Nat} (h : f ≤ s) {c : ℚ} (b n : Nat) (hn : 0 < n) (hc : c ≤ (b : ℚ) / n) :
    (n : ℚ) * lerp f s c ≤ ((n * f + b * (s - f) : ℕ) : ℚ) := by
  unfold lerp
  have hn' : (0 : ℚ) < n := by exact_mod_cast hn
  have hb : c * n ≤ (b : ℚ) := by rwa [le_div_iff₀ hn'] at hc
  have hfs : (f : ℚ) ≤ s := by exact_mod_cast h
  push_cast [Nat.cast_sub h]
  nlinarith

theorem lo_le_adm {B : Bd} (hB : B.OK) {c : ℚ} (hc : (B.a : ℚ) / B.n ≤ c) {e : Arc} (he : e.fmin ≤ e.smin)
    {d : Nat} (h : Adm (pk B.kn B.kd) c e d) : B.lo e ≤ d := by
  obtain ⟨hkd, hk, hn⟩ := hB
  obtain ⟨h1, -⟩ := h
  simp only [pk, div_one] at h1
  have hkd' : (0 : ℚ) < B.kd := by exact_mod_cast hkd
  have hn' : (0 : ℚ) < B.n := by exact_mod_cast hn
  have hkk : (B.kn : ℚ) ≤ B.kd := by exact_mod_cast hk
  have hX := lerp_ge he B.a B.n hn hc
  generalize hXd : B.n * e.fmin + B.a * (e.smin - e.fmin) = X at hX
  have hq : B.lo e * (B.kd * B.n) ≤ (B.kd - B.kn) * X := by
    unfold Bd.lo; rw [hXd]; exact Nat.div_mul_le_self _ _
  have hq' : (B.lo e : ℚ) * (B.kd * B.n) ≤ ((B.kd : ℚ) - B.kn) * X := by
    have := (by exact_mod_cast hq : ((B.lo e * (B.kd * B.n) : ℕ) : ℚ) ≤ (((B.kd - B.kn) * X : ℕ) : ℚ))
    push_cast [Nat.cast_sub hk] at this; linarith
  have e1 : (1 - (B.kn : ℚ) / B.kd) = ((B.kd : ℚ) - B.kn) / B.kd := by
    rw [sub_div, div_self (ne_of_gt hkd')]
  rw [e1, div_mul_eq_mul_div, div_le_iff₀ hkd'] at h1
  have hnn : (0 : ℚ) ≤ (B.kd : ℚ) - B.kn := by linarith
  have h2 : ((B.kd : ℚ) - B.kn) * X ≤ (d : ℚ) * (B.kd * B.n) := by
    calc ((B.kd : ℚ) - B.kn) * X ≤ ((B.kd : ℚ) - B.kn) * (B.n * lerp e.fmin e.smin c) :=
          mul_le_mul_of_nonneg_left hX hnn
      _ = B.n * (((B.kd : ℚ) - B.kn) * lerp e.fmin e.smin c) := by ring
      _ ≤ B.n * (d * B.kd) := mul_le_mul_of_nonneg_left h1 hn'.le
      _ = d * (B.kd * B.n) := by ring
  have hpos : (0 : ℚ) < B.kd * B.n := by positivity
  have := le_of_mul_le_mul_right (le_trans hq' h2) hpos
  exact_mod_cast this

theorem adm_le_hi {B : Bd} (hB : B.OK) {c : ℚ} (hc : c ≤ (B.b : ℚ) / B.n) {e : Arc} (he : e.fmax ≤ e.smax)
    {d : Nat} (h : Adm (pk B.kn B.kd) c e d) : d ≤ B.hi e := by
  obtain ⟨hkd, hk, hn⟩ := hB
  obtain ⟨-, h1⟩ := h
  simp only [pk, mul_one] at h1
  have hkd' : (0 : ℚ) < B.kd := by exact_mod_cast hkd
  have hn' : (0 : ℚ) < B.n := by exact_mod_cast hn
  have hX := lerp_le he B.b B.n hn hc
  generalize hXd : B.n * e.fmax + B.b * (e.smax - e.fmax) = X at hX
  have hK : 0 < B.kd * B.n := Nat.mul_pos hkd hn
  have hq : (B.kd + B.kn) * X ≤ B.hi e * (B.kd * B.n) := by
    unfold Bd.hi; rw [hXd]
    have h3 := Nat.div_add_mod ((B.kd + B.kn) * X + B.kd * B.n - 1) (B.kd * B.n)
    have h4 := Nat.mod_lt ((B.kd + B.kn) * X + B.kd * B.n - 1) hK
    rw [Nat.mul_comm (((B.kd + B.kn) * X + B.kd * B.n - 1) / (B.kd * B.n))]
    omega
  have hq' : ((B.kd : ℚ) + B.kn) * X ≤ (B.hi e : ℚ) * (B.kd * B.n) := by
    have := (by exact_mod_cast hq : (((B.kd + B.kn) * X : ℕ) : ℚ) ≤ ((B.hi e * (B.kd * B.n) : ℕ) : ℚ))
    push_cast at this; linarith
  have e1 : (1 + (B.kn : ℚ) / B.kd) = ((B.kd : ℚ) + B.kn) / B.kd := by
    rw [add_div, div_self (ne_of_gt hkd')]
  rw [e1, div_mul_eq_mul_div, le_div_iff₀ hkd'] at h1
  have hnn : (0 : ℚ) ≤ (B.kd : ℚ) + B.kn := by positivity
  have h2 : (d : ℚ) * (B.kd * B.n) ≤ ((B.kd : ℚ) + B.kn) * X := by
    calc (d : ℚ) * (B.kd * B.n) = B.n * (d * B.kd) := by ring
      _ ≤ B.n * (((B.kd : ℚ) + B.kn) * lerp e.fmax e.smax c) := mul_le_mul_of_nonneg_left h1 hn'.le
      _ = ((B.kd : ℚ) + B.kn) * (B.n * lerp e.fmax e.smax c) := by ring
      _ ≤ ((B.kd : ℚ) + B.kn) * X := mul_le_mul_of_nonneg_left hX hnn
  have hpos : (0 : ℚ) < B.kd * B.n := by positivity
  have := le_of_mul_le_mul_right (le_trans h2 hq') hpos
  exact_mod_cast this

theorem mOf_pk_le {kn kd : Nat} (h : 0 < kd) (hk : kn ≤ kd) : mOf (pk kn kd) ≤ 2 := by
  unfold mOf cScale pk
  dsimp only
  have hkd : (0 : ℚ) < kd := by exact_mod_cast h
  have h1 : (1 + (kn : ℚ) / kd) * 1 ≤ ((2 : ℤ) : ℚ) := by
    have : (kn : ℚ) / kd ≤ 1 := by rw [div_le_one hkd]; exact_mod_cast hk
    push_cast; linarith
  have := Int.ceil_le.mpr h1
  omega

/-- Every arc ordered, as a Bool. -/
def ordB (es : List Arc) : Bool := es.all fun e => decide (e.fmin ≤ e.smin) && decide (e.fmax ≤ e.smax)

theorem sumAdm_slice {B : Bd} (hB : B.OK) {c : ℚ} (hc0 : (B.a : ℚ) / B.n ≤ c) (hc1 : c ≤ (B.b : ℚ) / B.n) :
    ∀ (es : List Arc) (D : Nat), ordB es = true → SumAdm (pk B.kn B.kd) c es D →
      (es.map B.lo).sum ≤ D ∧ D ≤ (es.map B.hi).sum
  | [], D, _, h => by simp only [SumAdm] at h; simp [h]
  | e :: es, D, ho, ⟨d, hd, hle, hr⟩ => by
    simp only [ordB, List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at ho
    have h1 := lo_le_adm hB hc0 ho.1.1 hd
    have h2 := adm_le_hi hB hc1 ho.1.2 hd
    obtain ⟨r1, r2⟩ := sumAdm_slice hB hc0 hc1 es (D - d) (by simpa [ordB] using ho.2) hr
    simp only [List.map_cons, List.sum_cons]
    omega

/-! ## The table -/

/-- One gate of the tree: its record, its pins' copy chains (`collapse`), the pins that force it, its window
(`[t0 + ao, t0 + bo]` or `[t0 + ao, bE]`), its rank (sources have smaller ranks). -/
structure Row where
  gate : Gate
  pcs : List PinChain
  ps : List Nat
  ao : Nat
  bo : Nat
  rk : Nat
  deriving Inhabited

/-- A node held by a premise on `[t0 + ao, t0 + bo]` (or `[t0 + ao, bE]`). -/
structure Root where
  node : Nat
  ao : Nat
  bo : Nat
  deriving Inhabited

def Row.src (r : Row) (j : Nat) : Nat := (r.pcs.getD j ⟨0, []⟩).src
def Row.L (B : Bd) (r : Row) (j : Nat) : Nat := ((pinArcs r.gate r.pcs j).map B.lo).sum
def Row.U (B : Bd) (r : Row) (j : Nat) : Nat := ((pinArcs r.gate r.pcs j).map B.hi).sum

def isRow (rows : List Row) (u : Nat) : Bool := rows.any fun r => r.gate.out == u
def isRoot (roots : List Root) (u : Nat) : Bool := roots.any fun q => q.node == u
def rowOf (rows : List Row) (u : Nat) : Row := (rows.find? fun r => r.gate.out == u).getD default
def rootOf (roots : List Root) (u : Nat) : Root := (roots.find? fun q => q.node == u).getD default
def aoOf (rows : List Row) (roots : List Root) (u : Nat) : Nat :=
  if isRow rows u then (rowOf rows u).ao else (rootOf roots u).ao
def boOf (rows : List Row) (roots : List Root) (u : Nat) : Nat :=
  if isRow rows u then (rowOf rows u).bo else (rootOf roots u).bo

/-- The per-gate side conditions. -/
def rowOK (B : Bd) (rows : List Row) (roots : List Root) (val : Nat → Bool) (Smax : Nat) (r : Row) : Bool :=
  pinsOK r.gate r.pcs &&
  ForcesP r.gate.k r.gate.init (r.ps.map fun j => (j, val (r.src j))) (val r.gate.out) &&
  (List.range r.gate.k).all (fun j => ordB (pinArcs r.gate r.pcs j)) &&
  decide (2 * cStartN' r.gate r.pcs ≤ Smax) &&
  r.ps.all fun j => decide (j < r.gate.k) &&
    (isRoot roots (r.src j) || (isRow rows (r.src j) && decide ((rowOf rows (r.src j)).rk < r.rk))) &&
    decide (aoOf rows roots (r.src j) + r.U B j ≤ r.ao)

/-- The whole check: gate outputs distinct, no gate output is a root, every gate's side conditions. -/
def chk (B : Bd) (rows : List Row) (roots : List Root) (val : Nat → Bool) (Smax : Nat) : Bool :=
  decide ((rows.map fun r => r.gate.out).Nodup) && rows.all (fun r => !isRoot roots r.gate.out) &&
  rows.all (rowOK B rows roots val Smax)

/-- Numeric window ends: roots distinct, each forcing pin's source ends no earlier than the gate's end minus the pin's
minimum delay. -/
def chkEnd (B : Bd) (rows : List Row) (roots : List Root) : Bool :=
  decide ((roots.map fun q => q.node).Nodup) &&
  rows.all fun r => r.ps.all fun j => decide (r.bo ≤ boOf rows roots (r.src j) + r.L B j)

/-! ## Lookups -/

theorem rowOf_mem {rows : List Row} {u : Nat} (h : isRow rows u = true) :
    rowOf rows u ∈ rows ∧ (rowOf rows u).gate.out = u := by
  simp only [isRow, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨r, hr, hru⟩ := h
  cases hf : rows.find? (fun r => r.gate.out == u) with
  | none =>
    rw [List.find?_eq_none] at hf
    exact absurd (by simp [hru]) (hf r hr)
  | some r' =>
    have h1 := List.mem_of_find?_eq_some hf
    have h2 := List.find?_some hf
    simp only [beq_iff_eq] at h2
    simp only [rowOf, hf, Option.getD_some]
    exact ⟨h1, h2⟩

theorem rootOf_mem {roots : List Root} {u : Nat} (h : isRoot roots u = true) :
    rootOf roots u ∈ roots ∧ (rootOf roots u).node = u := by
  simp only [isRoot, List.any_eq_true, beq_iff_eq] at h
  obtain ⟨r, hr, hru⟩ := h
  cases hf : roots.find? (fun q => q.node == u) with
  | none =>
    rw [List.find?_eq_none] at hf
    exact absurd (by simp [hru]) (hf r hr)
  | some r' =>
    have h1 := List.mem_of_find?_eq_some hf
    have h2 := List.find?_some hf
    simp only [beq_iff_eq] at h2
    simp only [rootOf, hf, Option.getD_some]
    exact ⟨h1, h2⟩

theorem isRow_of_mem {rows : List Row} {r : Row} (h : r ∈ rows) : isRow rows r.gate.out = true := by
  simp only [isRow, List.any_eq_true, beq_iff_eq]; exact ⟨r, h, rfl⟩

theorem isRoot_of_mem {roots : List Root} {q : Root} (h : q ∈ roots) : isRoot roots q.node = true := by
  simp only [isRoot, List.any_eq_true, beq_iff_eq]; exact ⟨q, h, rfl⟩

theorem rowOf_eq {rows : List Row} (hn : (rows.map fun r => r.gate.out).Nodup) {r : Row} (h : r ∈ rows) :
    rowOf rows r.gate.out = r := by
  obtain ⟨h1, h2⟩ := rowOf_mem (isRow_of_mem h)
  exact List.inj_on_of_nodup_map hn h1 h h2

theorem rootOf_eq {roots : List Root} (hn : (roots.map fun q => q.node).Nodup) {q : Root} (h : q ∈ roots) :
    rootOf roots q.node = q := by
  obtain ⟨h1, h2⟩ := rootOf_mem (isRoot_of_mem h)
  exact List.inj_on_of_nodup_map hn h1 h h2

/-! ## The theorem -/

/-- **A forcing tree from a checked table.** -/
theorem tab_tree {B : Bd} (hB : B.OK) {c : ℚ} {x : Beh} (hc0 : (B.a : ℚ) / B.n ≤ c) (hc1 : c ≤ (B.b : ℚ) / B.n)
    (rows : List Row) (roots : List Root) (val : Nat → Bool) (Smax t0 : Nat) (bE : Nat → Nat)
    (hchk : chk B rows roots val Smax = true)
    (hcg : ∀ r ∈ rows, CGateOK (pk B.kn B.kd) c r.gate (fun i => (r.pcs.getD i ⟨0, []⟩).src) (pinArcs r.gate r.pcs)
      (cStart (pk B.kn B.kd) r.gate r.pcs) x)
    (hS : Smax ≤ t0)
    (hbE : ∀ r ∈ rows, ∀ j ∈ r.ps, bE r.gate.out ≤ bE (r.src j) + r.L B j)
    (hroot : ∀ q ∈ roots, ∀ t, t0 + q.ao ≤ t → t ≤ bE q.node → x q.node t = val q.node) :
    ∀ r ∈ rows, ∀ t, t0 + r.ao ≤ t → t ≤ bE r.gate.out → x r.gate.out t = val r.gate.out := by
  simp only [chk, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true'] at hchk
  obtain ⟨⟨hnd, hnr⟩, hok⟩ := hchk
  have hrow : ∀ w, isRow rows w = true → rowOK B rows roots val Smax (rowOf rows w) = true :=
    fun w hw => hok _ (rowOf_mem hw).1
  have key := force_tree (p := pk B.kn B.kd) (c := c) (x := x) (fun w => isRow rows w = true) (fun u => isRoot roots u = true)
    (fun w => (rowOf rows w).rk) (fun w => (rowOf rows w).gate) (fun w j => (rowOf rows w).src j)
    (fun w j => pinArcs (rowOf rows w).gate (rowOf rows w).pcs j)
    (fun w => cStart (pk B.kn B.kd) (rowOf rows w).gate (rowOf rows w).pcs) val (fun w => (rowOf rows w).ps)
    (fun w j => (rowOf rows w).L B j) (fun w j => (rowOf rows w).U B j)
    (fun u => t0 + aoOf rows roots u) bE
    (fun w hw => ⟨(rowOf_mem hw).2, hcg _ (rowOf_mem hw).1⟩)
    (fun w hw j hj D hD => by
      have h := hrow w hw
      simp only [rowOK, Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
      exact sumAdm_slice hB hc0 hc1 _ _ (h.1.1.2 j hj) hD)
    (fun w hw => by
      have h := hrow w hw
      simp only [rowOK, Bool.and_eq_true] at h
      have := h.1.1.1.2
      rw [(rowOf_mem hw).2] at this
      simpa [asgOf, Row.src] using this)
    (fun w hw j hj => by
      have h := hrow w hw
      simp only [rowOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, Bool.or_eq_true] at h
      obtain ⟨⟨h1, h2⟩, h3⟩ := h.2 j hj
      exact ⟨h1, h2.elim Or.inl fun h4 => Or.inr ⟨h4.1, h4.2⟩⟩)
    (fun w hw j hj => by
      have h := hrow w hw
      simp only [rowOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
      have ha := (h.2 j hj).2
      have hao : aoOf rows roots w = (rowOf rows w).ao := by simp [aoOf, hw]
      refine ⟨by rw [hao]; omega, ?_⟩
      have := hbE _ (rowOf_mem hw).1 j hj
      rw [(rowOf_mem hw).2] at this
      exact this)
    (fun w hw => by
      have h := hrow w hw
      simp only [rowOK, Bool.and_eq_true, decide_eq_true_eq] at h
      have h1 := cStart_le_m (sane_pk hB.1 hB.2.1) (rowOf rows w).gate (rowOf rows w).pcs
      have h2 := mOf_pk_le hB.1 hB.2.1
      have h3 := Nat.mul_le_mul_right (cStartN' (rowOf rows w).gate (rowOf rows w).pcs) h2
      have := h.1.2
      omega)
    (fun u hu t h1 h2 => by
      obtain ⟨hq, hqn⟩ := rootOf_mem hu
      have hnrw : isRow rows u = false := by
        cases e : isRow rows u
        · rfl
        · have := hnr _ (rowOf_mem e).1
          rw [(rowOf_mem e).2, hu] at this
          exact absurd this (by decide)
      have hao : aoOf rows roots u = (rootOf roots u).ao := by simp [aoOf, hnrw]
      have := hroot _ hq t (by rw [← hao]; exact h1) (by rw [hqn]; exact h2)
      rw [hqn] at this
      exact this)
  intro r hr t h1 h2
  have hw := isRow_of_mem hr
  have hao : aoOf rows roots r.gate.out = r.ao := by simp [aoOf, hw, rowOf_eq hnd hr]
  exact key _ hw t (by rw [hao]; exact h1) h2

/-- **Numeric window ends.** -/
theorem tab_tree_num {B : Bd} (hB : B.OK) {c : ℚ} {x : Beh} (hc0 : (B.a : ℚ) / B.n ≤ c)
    (hc1 : c ≤ (B.b : ℚ) / B.n) (rows : List Row) (roots : List Root) (val : Nat → Bool) (Smax t0 : Nat)
    (hchk : chk B rows roots val Smax = true) (hend : chkEnd B rows roots = true)
    (hcg : ∀ r ∈ rows, CGateOK (pk B.kn B.kd) c r.gate (fun i => (r.pcs.getD i ⟨0, []⟩).src) (pinArcs r.gate r.pcs)
      (cStart (pk B.kn B.kd) r.gate r.pcs) x)
    (hS : Smax ≤ t0)
    (hroot : ∀ q ∈ roots, ∀ t, t0 + q.ao ≤ t → t ≤ t0 + q.bo → x q.node t = val q.node) :
    ∀ r ∈ rows, ∀ t, t0 + r.ao ≤ t → t ≤ t0 + r.bo → x r.gate.out t = val r.gate.out := by
  have hc := hchk
  simp only [chk, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true'] at hc
  obtain ⟨⟨hnd, hnr⟩, -⟩ := hc
  simp only [chkEnd, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at hend
  obtain ⟨hnq, hE⟩ := hend
  have hboR : ∀ r ∈ rows, boOf rows roots r.gate.out = r.bo := fun r hr => by
    simp [boOf, isRow_of_mem hr, rowOf_eq hnd hr]
  have hboQ : ∀ q ∈ roots, boOf rows roots q.node = q.bo := fun q hq => by
    have hnrw : isRow rows q.node = false := by
      cases e : isRow rows q.node
      · rfl
      · have := hnr _ (rowOf_mem e).1
        rw [(rowOf_mem e).2, isRoot_of_mem hq] at this
        exact absurd this (by decide)
    simp [boOf, hnrw, rootOf_eq hnq hq]
  have := tab_tree hB hc0 hc1 rows roots val Smax t0 (fun u => t0 + boOf rows roots u) hchk hcg hS
    (fun r hr j hj => by have := hE r hr j hj; rw [hboR r hr]; omega)
    (fun q hq t h1 h2 => hroot q hq t h1 (by rw [hboQ q hq] at h2; exact h2))
  intro r hr t h1 h2
  exact this r hr t h1 (by rw [hboR r hr]; exact h2)

end Formal.Band.TabTree
