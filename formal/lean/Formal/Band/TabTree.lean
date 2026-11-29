import Formal.Cells.ForceTree
import Formal.Cells.StartBound
import Mathlib.Data.List.Nodup

/-!
# Formal.Band.TabTree -- B's forcing tree, driven by a table, at scatter 1/20 (shard A, 2026-11-29)

**Problem, plainly.** B's `ForceTree.force_tree` says when a node of the Spec gate model shows a fixed value over a
time window: every gate on the way is forced by some of its pins, whose sources hold their values long enough. To use
it on a decoded route, a generator has to list, per gate, the forcing pins and the windows, and Lean has to check the
side conditions. This file turns those side conditions into ONE Bool function over a table (`chk`), evaluated by the
kernel, for the delay parameters `p5`: no guard (`g = 1`), within-die scatter `kappa = 1/20`, at EVERY corner
`c` in `[0, 1]` (on the band-rewritten net, `Formal/Target/BandPin.lean`, `c` runs from tonight's measured operating
point to August's, so one result covers the whole movement).

**Proved.**
- `lo5_le`, `dmax_le_hi5`: per arc, the Nat bounds `floor(19 fmin / 20)` and `ceil(21 smax / 20)` contain every
  admissible delay at every corner (B's / C's `dmin`, `dmax`, `sumAdm_bounds` do the corner part).
- `tab_tree`: if `chk rows roots val Smax = true`, every listed gate satisfies the collapsed gate relation
  (`CGateOK`), `Smax <= t0`, the window ends `bE` shrink by at most each pin's minimum delay, and every root shows its
  value on `[t0 + ao, bE]`, then every listed gate's output shows its value on `[t0 + ao, bE]`.
- `tab_tree_num`: the same with numeric window ends `t0 + bo`, checked by `chkEnd`.

**Not covered:** which table a route has (the generator's job: `tools-A/race/lean_ramrace.py`); anything outside the
listed gates.
-/

namespace Formal.Band.TabTree
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Timing.SpecLoop Formal.Timing.Island
  Formal.Cells.ForceTree Formal.Cells.StartBound

/-- The band's parameters: no guard, scatter 1/20. -/
def p5 : DelayPar := ⟨1, 1 / 20⟩

theorem sane_p5 : Sane p5 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [p5] <;> norm_num

/-- A lower bound on every admissible delay of an arc at `p5`, any corner. -/
def lo5 (e : Arc) : Nat := 19 * e.fmin / 20

/-- An upper bound on every admissible delay of an arc at `p5`, any corner. -/
def hi5 (e : Arc) : Nat := (21 * e.smax + 19) / 20

theorem lo5_le (e : Arc) : lo5 e ≤ dmin p5 e := by
  unfold dmin lo5 p5
  dsimp only
  generalize hn : 19 * e.fmin / 20 = n
  have h0 : 20 * n ≤ 19 * e.fmin := by omega
  have h1 : (n : ℚ) ≤ (1 - 1 / 20) * (e.fmin : ℚ) / 1 := by
    have : ((20 * n : ℕ) : ℚ) ≤ ((19 * e.fmin : ℕ) : ℚ) := by exact_mod_cast h0
    push_cast at this
    linarith
  have h2 := Int.le_ceil ((1 - 1 / 20) * (e.fmin : ℚ) / 1)
  have h4 : (n : ℤ) ≤ ⌈(1 - 1 / 20) * (e.fmin : ℚ) / 1⌉ := by
    have : ((n : ℤ) : ℚ) ≤ ((⌈(1 - 1 / 20) * (e.fmin : ℚ) / 1⌉ : ℤ) : ℚ) := by push_cast; linarith
    exact_mod_cast this
  omega

theorem dmax_le_hi5 (e : Arc) : dmax p5 e ≤ hi5 e := by
  unfold dmax hi5 p5
  dsimp only
  generalize hn : (21 * e.smax + 19) / 20 = n
  have h0 : 21 * e.smax ≤ 20 * n := by omega
  have h1 : (1 + 1 / 20) * (e.smax : ℚ) * 1 ≤ ((n : ℤ) : ℚ) := by
    have : ((21 * e.smax : ℕ) : ℚ) ≤ ((20 * n : ℕ) : ℚ) := by exact_mod_cast h0
    push_cast at this ⊢
    linarith
  have := Int.ceil_le.mpr h1
  omega

theorem mOf_p5 : mOf p5 = 2 := by
  unfold mOf cScale p5
  dsimp only
  have : ⌈(1 + 1 / 20 : ℚ) * 1⌉ = 2 := by
    rw [Int.ceil_eq_iff]; norm_num
  rw [this]; rfl

theorem sumMin_ge (es : List Arc) : (es.map lo5).sum ≤ sumMin p5 es := by
  induction es with
  | nil => simp [sumMin]
  | cons e es ih =>
    simp only [sumMin, List.map_cons, List.sum_cons] at ih ⊢
    have := lo5_le e; omega

theorem sumMax_le (es : List Arc) : sumMax p5 es ≤ (es.map hi5).sum := by
  induction es with
  | nil => simp [sumMax]
  | cons e es ih =>
    simp only [sumMax, List.map_cons, List.sum_cons] at ih ⊢
    have := dmax_le_hi5 e; omega

/-- Every arc ordered, as a Bool. -/
def ordB (es : List Arc) : Bool := es.all fun e => decide (e.fmin ≤ e.smin) && decide (e.fmax ≤ e.smax)

theorem ordB_ok {es : List Arc} (h : ordB es = true) : ArcsOrd es := by
  intro e he
  simp only [ordB, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h e he

theorem sumAdm_tab {c : ℚ} (hc0 : 0 ≤ c) (hc1 : c ≤ 1) {es : List Arc} (ho : ordB es = true) {D : Nat}
    (h : SumAdm p5 c es D) : (es.map lo5).sum ≤ D ∧ D ≤ (es.map hi5).sum := by
  obtain ⟨h1, h2⟩ := sumAdm_bounds sane_p5 hc0 hc1 es D (ordB_ok ho) h
  exact ⟨le_trans (sumMin_ge es) h1, le_trans h2 (sumMax_le es)⟩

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
def Row.L (r : Row) (j : Nat) : Nat := ((pinArcs r.gate r.pcs j).map lo5).sum
def Row.U (r : Row) (j : Nat) : Nat := ((pinArcs r.gate r.pcs j).map hi5).sum

def isRow (rows : List Row) (u : Nat) : Bool := rows.any fun r => r.gate.out == u
def isRoot (roots : List Root) (u : Nat) : Bool := roots.any fun q => q.node == u
def rowOf (rows : List Row) (u : Nat) : Row := (rows.find? fun r => r.gate.out == u).getD default
def rootOf (roots : List Root) (u : Nat) : Root := (roots.find? fun q => q.node == u).getD default
def aoOf (rows : List Row) (roots : List Root) (u : Nat) : Nat :=
  if isRow rows u then (rowOf rows u).ao else (rootOf roots u).ao
def boOf (rows : List Row) (roots : List Root) (u : Nat) : Nat :=
  if isRow rows u then (rowOf rows u).bo else (rootOf roots u).bo

/-- The per-gate side conditions. -/
def rowOK (rows : List Row) (roots : List Root) (val : Nat → Bool) (Smax : Nat) (r : Row) : Bool :=
  pinsOK r.gate r.pcs &&
  ForcesP r.gate.k r.gate.init (r.ps.map fun j => (j, val (r.src j))) (val r.gate.out) &&
  (List.range r.gate.k).all (fun j => ordB (pinArcs r.gate r.pcs j)) &&
  decide (2 * cStartN' r.gate r.pcs ≤ Smax) &&
  r.ps.all fun j => decide (j < r.gate.k) &&
    (isRoot roots (r.src j) || (isRow rows (r.src j) && decide ((rowOf rows (r.src j)).rk < r.rk))) &&
    decide (aoOf rows roots (r.src j) + r.U j ≤ r.ao)

/-- The whole check: gate outputs distinct, no gate output is a root, every gate's side conditions. -/
def chk (rows : List Row) (roots : List Root) (val : Nat → Bool) (Smax : Nat) : Bool :=
  decide ((rows.map fun r => r.gate.out).Nodup) && rows.all (fun r => !isRoot roots r.gate.out) &&
  rows.all (rowOK rows roots val Smax)

/-- Numeric window ends: roots distinct, each forcing pin's source ends no earlier than the gate's end minus the pin's
minimum delay. -/
def chkEnd (rows : List Row) (roots : List Root) : Bool :=
  decide ((roots.map fun q => q.node).Nodup) &&
  rows.all fun r => r.ps.all fun j => decide (r.bo ≤ boOf rows roots (r.src j) + r.L j)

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
theorem tab_tree {c : ℚ} {x : Beh} (hc0 : 0 ≤ c) (hc1 : c ≤ 1) (rows : List Row) (roots : List Root)
    (val : Nat → Bool) (Smax t0 : Nat) (bE : Nat → Nat)
    (hchk : chk rows roots val Smax = true)
    (hcg : ∀ r ∈ rows, CGateOK p5 c r.gate (fun i => (r.pcs.getD i ⟨0, []⟩).src) (pinArcs r.gate r.pcs)
      (cStart p5 r.gate r.pcs) x)
    (hS : Smax ≤ t0)
    (hbE : ∀ r ∈ rows, ∀ j ∈ r.ps, bE r.gate.out ≤ bE (r.src j) + r.L j)
    (hroot : ∀ q ∈ roots, ∀ t, t0 + q.ao ≤ t → t ≤ bE q.node → x q.node t = val q.node) :
    ∀ r ∈ rows, ∀ t, t0 + r.ao ≤ t → t ≤ bE r.gate.out → x r.gate.out t = val r.gate.out := by
  simp only [chk, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, Bool.not_eq_true'] at hchk
  obtain ⟨⟨hnd, hnr⟩, hok⟩ := hchk
  have hrow : ∀ w, isRow rows w = true → rowOK rows roots val Smax (rowOf rows w) = true :=
    fun w hw => hok _ (rowOf_mem hw).1
  have key := force_tree (p := p5) (c := c) (x := x) (fun w => isRow rows w = true) (fun u => isRoot roots u = true)
    (fun w => (rowOf rows w).rk) (fun w => (rowOf rows w).gate) (fun w j => (rowOf rows w).src j)
    (fun w j => pinArcs (rowOf rows w).gate (rowOf rows w).pcs j)
    (fun w => cStart p5 (rowOf rows w).gate (rowOf rows w).pcs) val (fun w => (rowOf rows w).ps)
    (fun w j => (rowOf rows w).L j) (fun w j => (rowOf rows w).U j)
    (fun u => t0 + aoOf rows roots u) bE
    (fun w hw => ⟨(rowOf_mem hw).2, hcg _ (rowOf_mem hw).1⟩)
    (fun w hw j hj D hD => by
      have h := hrow w hw
      simp only [rowOK, Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
      exact sumAdm_tab hc0 hc1 (h.1.1.2 j hj) hD)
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
      have h1 := cStart_le_m sane_p5 (rowOf rows w).gate (rowOf rows w).pcs
      rw [mOf_p5] at h1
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
theorem tab_tree_num {c : ℚ} {x : Beh} (hc0 : 0 ≤ c) (hc1 : c ≤ 1) (rows : List Row) (roots : List Root)
    (val : Nat → Bool) (Smax t0 : Nat)
    (hchk : chk rows roots val Smax = true) (hend : chkEnd rows roots = true)
    (hcg : ∀ r ∈ rows, CGateOK p5 c r.gate (fun i => (r.pcs.getD i ⟨0, []⟩).src) (pinArcs r.gate r.pcs)
      (cStart p5 r.gate r.pcs) x)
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
  have := tab_tree hc0 hc1 rows roots val Smax t0 (fun u => t0 + boOf rows roots u) hchk hcg hS
    (fun r hr j hj => by have := hE r hr j hj; rw [hboR r hr]; omega)
    (fun q hq t h1 h2 => hroot q hq t h1 (by rw [hboQ q hq] at h2; exact h2))
  intro r hr t h1 h2
  exact this r hr t h1 (by rw [hboR r hr]; exact h2)

end Formal.Band.TabTree
