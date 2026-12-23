import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.ODE.ExistUnique
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.List.Nodup
import Mathlib.Data.Nat.Cast.Order.Field
import Mathlib.Data.Nat.Find
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Rat.Floor
import Mathlib.Data.Real.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Ring.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Algebra.Order.Ring.WithTop
import Mathlib.Tactic.Common
import Formal.Signoff.Walks

/-!
# A115 (research, 2026-12-23 08:52Z, follow-up to A114): the dip recursion as one theorem; the credit's D; an interior
# leader

Research's helper a114 implemented A114's one-pass dip recursion (research/tools/signoff_joindip.py). In corner_audit
the A'j sibling credit is a FLOOR at the join J: J's seed is max(reached input, floor), so the floor is one more input
of a join, not an added term. The helper gives the floor leaf D = 0 inside the recursion and adds the credit's own D at
the row; it asks whether that is the intended reading and whether the tighter one (the floor leaf carries the credit's
D inside the recursion) is admissible.

Plain-language statements (everything else in the file is proof). The die point t runs from FAST (t = 0) to SLOW
(t = 1); `ChordBound f D` (Walks.lean): between the corners f never falls more than D below its chord.
1. `DNet`: a later leg as corner_audit's walk makes it: leaves (any function of t: a launch at 0, the sibling credit's
   floor), arcs whose delay is affine in t, first arrivals (a minimum) and joins (a maximum), as binary nodes.
2. `dip`: A114's recursion, as signoff_joindip computes it on binary nodes: a leaf has the D it is given; an arc keeps
   its input's D; a first arrival takes max_i (D_i - s_i) with s_i the in-edge's slack over the two corners; a join takes
   the leader's D when one input is last at both corners (the smaller D if both are), otherwise
   max(D_1, D_2) + u v / (u + v) (u, v the two leads).
3. `dip_sound`: if every leaf keeps within its given D of its chord, the whole network keeps within `dip` of its chord.
   So the recursion is sound for any leaves, a floor among them, with nothing assumed of which input leads where.
4. `dip_nonexp`: raising every leaf's D by at most c raises the network's `dip` by at most c (the recursion's arithmetic
   is monotone and never amplifies).
5. `credit_readings`: the floor as a leaf with bound DF >= 0. (i) the TIGHT reading (the floor leaf carries DF inside the
   recursion) is a valid bound; (ii) the helper's reading (the floor leaf at 0, DF added at the row) is a valid bound too,
   and never below (i).
6. `interior_leader`: two inputs of a join, a affine and b a minimum of two affine paths; a is last at both corners, b is
   last at t = 1/2 (by 90 ps). So "the same input leads at both corners" does not mean it leads between them: a
   per-corner check of the leading input's path says nothing about the input that leads in between.
NOT covered: k-input nodes as one step (they are `chord_first_fin` / `chord_weaken` in Walks.lean, and the same
monotone arithmetic); the clamp at 0 in signoff_joindip's first arrival (it only raises D); which paths of a route's walk
are legitimate credit paths (a property of the circuit's handshakes, not of this arithmetic); anything about silicon.
-/

namespace Formal.Signoff.Credit

open Formal.Signoff.Walks

/-- a later leg: leaves, affine arcs, first arrivals, joins -/
inductive DNet (β : Type*) where
  | leaf : β → DNet β
  | arc : DNet β → ℝ → ℝ → DNet β
  | first : DNet β → DNet β → DNet β
  | join : DNet β → DNet β → DNet β

namespace DNet

variable {β : Type*}

/-- the leg's arrival at die point t; leaf `b` is the function `g b`, an arc adds `a + c t` -/
def eval (g : β → ℝ → ℝ) : DNet β → ℝ → ℝ
  | leaf b => g b
  | arc e a c => fun t => e.eval g t + (a + c * t)
  | first e₁ e₂ => fun t => min (e₁.eval g t) (e₂.eval g t)
  | join e₁ e₂ => fun t => max (e₁.eval g t) (e₂.eval g t)

end DNet

/-- a first arrival's D: max_i (D_i - s_i), s_i = min over the corners of (input i - the node) (`chord_first`) -/
def firstD (f₁ f₂ : ℝ → ℝ) (D₁ D₂ : ℝ) : ℝ :=
  max (D₁ - min (f₁ 0 - min (f₁ 0) (f₂ 0)) (f₁ 1 - min (f₁ 1) (f₂ 1)))
      (D₂ - min (f₂ 0 - min (f₁ 0) (f₂ 0)) (f₂ 1 - min (f₁ 1) (f₂ 1)))

/-- a join's D: the leader's D if one input is last at both corners, else the crossing bound (`chord_join_cross`) -/
noncomputable def joinD (f₁ f₂ : ℝ → ℝ) (D₁ D₂ : ℝ) : ℝ :=
  if f₂ 0 ≤ f₁ 0 ∧ f₂ 1 ≤ f₁ 1 then
    (if f₁ 0 ≤ f₂ 0 ∧ f₁ 1 ≤ f₂ 1 then min D₁ D₂ else D₁)
  else if f₁ 0 ≤ f₂ 0 ∧ f₁ 1 ≤ f₂ 1 then D₂
  else if f₂ 0 ≤ f₁ 0 then
    max D₁ D₂ + (f₁ 0 - f₂ 0) * (f₂ 1 - f₁ 1) / ((f₁ 0 - f₂ 0) + (f₂ 1 - f₁ 1))
  else
    max D₂ D₁ + (f₂ 0 - f₁ 0) * (f₁ 1 - f₂ 1) / ((f₂ 0 - f₁ 0) + (f₁ 1 - f₂ 1))

variable {β : Type*}

/-- A114's one-pass recursion; `Dl b` is leaf b's given D -/
noncomputable def dip (g : β → ℝ → ℝ) (Dl : β → ℝ) : DNet β → ℝ
  | .leaf b => Dl b
  | .arc e _ _ => dip g Dl e
  | .first e₁ e₂ => firstD (e₁.eval g) (e₂.eval g) (dip g Dl e₁) (dip g Dl e₂)
  | .join e₁ e₂ => joinD (e₁.eval g) (e₂.eval g) (dip g Dl e₁) (dip g Dl e₂)

theorem chord_min {f : ℝ → ℝ} {D₁ D₂ : ℝ} (h₁ : ChordBound f D₁) (h₂ : ChordBound f D₂) :
    ChordBound f (min D₁ D₂) := by
  rcases min_cases D₁ D₂ with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h]
  · exact h₁
  · exact h₂

theorem max_fun_comm (f₁ f₂ : ℝ → ℝ) : (fun t => max (f₁ t) (f₂ t)) = (fun t => max (f₂ t) (f₁ t)) := by
  funext t; exact max_comm _ _

/-- 3: the recursion is sound -/
theorem dip_sound (g : β → ℝ → ℝ) (Dl : β → ℝ) (hl : ∀ b, ChordBound (g b) (Dl b)) :
    ∀ e : DNet β, ChordBound (e.eval g) (dip g Dl e) := by
  intro e
  induction e with
  | leaf b => exact hl b
  | arc e a c ih =>
    have h := chord_add ih (chord_affine a c)
    simpa [DNet.eval, dip] using h
  | first e₁ e₂ ih₁ ih₂ =>
    exact chord_first ih₁ ih₂
  | join e₁ e₂ ih₁ ih₂ =>
    show ChordBound (fun t => max (e₁.eval g t) (e₂.eval g t))
      (joinD (e₁.eval g) (e₂.eval g) (dip g Dl e₁) (dip g Dl e₂))
    unfold joinD
    split_ifs with hA hB hC hD
    · exact chord_min (chord_join_lead ih₁ hA.1 hA.2)
        (by rw [max_fun_comm]; exact chord_join_lead ih₂ hB.1 hB.2)
    · exact chord_join_lead ih₁ hA.1 hA.2
    · rw [max_fun_comm]; exact chord_join_lead ih₂ hC.1 hC.2
    · have h1 : e₁.eval g 1 ≤ e₂.eval g 1 := by
        by_contra hn
        exact hA ⟨hD, le_of_lt (not_le.mp hn)⟩
      exact chord_join_cross ih₁ ih₂ hD h1
    · have h0 : e₁.eval g 0 ≤ e₂.eval g 0 := le_of_lt (not_le.mp hD)
      have h1 : e₂.eval g 1 ≤ e₁.eval g 1 := by
        by_contra hn
        exact hC ⟨h0, le_of_lt (not_le.mp hn)⟩
      rw [max_fun_comm]; exact chord_join_cross ih₂ ih₁ h0 h1

/-- 4: raising the leaves' D by at most c raises the recursion's D by at most c -/
theorem dip_nonexp (g : β → ℝ → ℝ) (Dl Dl' : β → ℝ) (c : ℝ) (hD : ∀ b, Dl' b ≤ Dl b + c) :
    ∀ e : DNet β, dip g Dl' e ≤ dip g Dl e + c := by
  intro e
  induction e with
  | leaf b => exact hD b
  | arc e _ _ ih => exact ih
  | first e₁ e₂ ih₁ ih₂ =>
    simp only [dip, firstD]
    apply max_le
    · have := le_max_left (dip g Dl e₁ - min (e₁.eval g 0 - min (e₁.eval g 0) (e₂.eval g 0))
          (e₁.eval g 1 - min (e₁.eval g 1) (e₂.eval g 1)))
        (dip g Dl e₂ - min (e₂.eval g 0 - min (e₁.eval g 0) (e₂.eval g 0))
          (e₂.eval g 1 - min (e₁.eval g 1) (e₂.eval g 1)))
      linarith
    · have := le_max_right (dip g Dl e₁ - min (e₁.eval g 0 - min (e₁.eval g 0) (e₂.eval g 0))
          (e₁.eval g 1 - min (e₁.eval g 1) (e₂.eval g 1)))
        (dip g Dl e₂ - min (e₂.eval g 0 - min (e₁.eval g 0) (e₂.eval g 0))
          (e₂.eval g 1 - min (e₁.eval g 1) (e₂.eval g 1)))
      linarith
  | join e₁ e₂ ih₁ ih₂ =>
    simp only [dip, joinD]
    split_ifs
    · rw [← min_add_add_right]; exact min_le_min ih₁ ih₂
    · exact ih₁
    · exact ih₂
    · have := le_max_left (dip g Dl e₁) (dip g Dl e₂)
      have := le_max_right (dip g Dl e₁) (dip g Dl e₂)
      have : max (dip g Dl' e₁) (dip g Dl' e₂) ≤ max (dip g Dl e₁) (dip g Dl e₂) + c :=
        max_le (by linarith) (by linarith)
      linarith
    · have := le_max_left (dip g Dl e₂) (dip g Dl e₁)
      have := le_max_right (dip g Dl e₂) (dip g Dl e₁)
      have : max (dip g Dl' e₂) (dip g Dl' e₁) ≤ max (dip g Dl e₂) (dip g Dl e₁) + c :=
        max_le (by linarith) (by linarith)
      linarith

/-- 5: the sibling credit's floor `b₀`, with its own bound `DF >= 0`, as a leaf: the tight reading (DF inside) and the
helper's reading (0 inside, DF added at the row) are both valid, and the helper's is never the smaller -/
theorem credit_readings [DecidableEq β] (g : β → ℝ → ℝ) (Dl : β → ℝ) (b₀ : β) (DF : ℝ) (hDF : 0 ≤ DF)
    (hl : ∀ b, b ≠ b₀ → ChordBound (g b) (Dl b)) (hF : ChordBound (g b₀) DF) (e : DNet β) :
    ChordBound (e.eval g) (dip g (Function.update Dl b₀ DF) e) ∧
    ChordBound (e.eval g) (dip g (Function.update Dl b₀ 0) e + DF) ∧
    dip g (Function.update Dl b₀ DF) e ≤ dip g (Function.update Dl b₀ 0) e + DF := by
  have hle : dip g (Function.update Dl b₀ DF) e ≤ dip g (Function.update Dl b₀ 0) e + DF := by
    apply dip_nonexp
    intro b
    by_cases hb : b = b₀
    · subst hb; simp
    · simp [Function.update_of_ne hb]; linarith
  have htight : ChordBound (e.eval g) (dip g (Function.update Dl b₀ DF) e) := by
    apply dip_sound
    intro b
    by_cases hb : b = b₀
    · subst hb; simpa using hF
    · simpa [Function.update_of_ne hb] using hl b hb
  exact ⟨htight, chord_mono htight hle, hle⟩

/-! ## 6. The same leader at both corners, another one between -/

/-- input a: one path, affine -/
def inA (t : ℝ) : ℝ := 100 + 100 * t
/-- input b: the first arrival of two paths -/
def inB (t : ℝ) : ℝ := min (90 + 300 * t) (290 - 100 * t)

theorem interior_leader :
    inB 0 ≤ inA 0 ∧ inB 1 ≤ inA 1 ∧ max (inA (1 / 2)) (inB (1 / 2)) = inB (1 / 2) ∧
    inB (1 / 2) - inA (1 / 2) = 91 := by
  unfold inA inB
  norm_num

end Formal.Signoff.Credit
