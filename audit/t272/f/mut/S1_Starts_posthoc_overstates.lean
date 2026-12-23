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

/-!
# A117 (research Q-SOS1a / Q-SOS1b, 2026-12-23 12:55Z): a check() row's credit, taken after the fact

A tighten.check() row (rule A: a cell's request against its data; rule B: a RAM's clock against its payload) ranges
over PAIRS i = (start s, late pin p): every start that reaches both legs, every late pin of the row. Each pair has an
(a) margin m i (its must-be-later leg at the corner's MIN minus its must-be-earlier leg at the corner's MAX) and a
CRPR credit c i >= 0 (the bridge arcs both of ITS legs cross, plus the in-net split past a bridge). Each pair's credited
margin m i + c i is a lower bound on that pair's true slack (A113 Q-S2's sound form; not re-proved here).

signoff_audit.b_value takes the row's (b) AFTER THE FACT: the pair i0 that check() returns (least m) and its credit,
V = m i0 + c i0. The sound value is the minimum over pairs of m i + c i.

Plain-language statements (everything else in the file is proof):
1. `sound_bound`: if every pair's credited margin is at most its true slack, then the minimum over pairs is at most
   the row's true slack (the least over pairs). The per-pair minimum is a valid sign-off value.
2. `posthoc_ge`: the after-the-fact value is never below the sound one, whatever pair it is taken from. So it can only
   err upward (optimistic).
3. `posthoc_overstates`: it does err. Two pairs with exact credits (true slack = m + c): pair 0 has the least (a)
   margin (-100 against -50) and credit 300, so V = +200; pair 1 has no credit and a true slack of -50.
4. `prune_exact`: with every credit >= 0, the sound value is the minimum over the after-the-fact pair i0 and the pairs
   whose (a) margin is below V = m i0 + c i0; no other pair can bind (any i0 in the row, not only the least).
   So the exact value costs one credit per contender, not one per pair.
5. `posthoc_exact_of_gap`: if every other pair's (a) margin is at least V, the after-the-fact value is exact.
6. `sizer_ships_negative` (Q-SOS1b): one request line of length L on both pairs' must-be-later legs. Pair 0:
   m = L - 400, credit 300; pair 1: m = L - 390, credit 0. Pair 0 has the least (a) margin at every L, the
   after-the-fact value is L - 100, the sound one L - 390. A sizer that shrinks L until the after-the-fact value is 0
   stops at L = 100 and ships a row whose sound value is -290: the gap is the whole credit minus the (a) lead (10 ps).
Not covered: whether each pair's credit is itself valid (A113 Q-S2, A114 F1, A115); which pairs tighten pairs (the
route); the in-net split's own soundness (signoff_netsplit).
-/

namespace Formal.Signoff.Starts

variable {ι : Type*}

/-- The sound (b) of a row: the least credited margin over its pairs. -/
noncomputable def sound (S : Finset ι) (h : S.Nonempty) (m c : ι → ℤ) : ℤ :=
  S.inf' h (fun i => m i + c i)

/-- 1. The per-pair minimum is a lower bound on the row's true slack. -/
theorem sound_bound (S : Finset ι) (h : S.Nonempty) (m c T : ι → ℤ)
    (hT : ∀ i ∈ S, m i + c i ≤ T i) : sound S h m c ≤ S.inf' h T := by
  unfold sound
  exact Finset.le_inf' h T (fun i hi => (Finset.inf'_le _ hi).trans (hT i hi))

/-- 2. The after-the-fact value (any pair's credited margin) is never below the sound value. -/
theorem posthoc_ge (S : Finset ι) (h : S.Nonempty) (m c : ι → ℤ) {i0 : ι} (hi0 : i0 ∈ S) :
    sound S h m c ≤ m i0 + c i0 :=
  Finset.inf'_le (fun i => m i + c i) hi0

/-- On two pairs the sound value is the smaller credited margin. -/
theorem sound_two (m c : Fin 2 → ℤ) :
    sound Finset.univ Finset.univ_nonempty m c = min (m 0 + c 0) (m 1 + c 1) := by
  unfold sound
  apply le_antisymm
  · exact le_min (Finset.inf'_le _ (Finset.mem_univ 0)) (Finset.inf'_le _ (Finset.mem_univ 1))
  · apply Finset.le_inf'
    intro i _
    fin_cases i
    · exact min_le_left _ _
    · exact min_le_right _ _

/-- 3. The after-the-fact value can overstate the row: exact credits, the least-(a) pair carries the credit. -/
theorem posthoc_overstates :
    ∃ m c T : Fin 2 → ℤ, (∀ i, 0 ≤ c i) ∧ (∀ i, T i = m i + c i) ∧ (∀ i, m 0 ≤ m i) ∧
      m 0 + c 0 = 201 ∧ sound Finset.univ Finset.univ_nonempty m c = -50 ∧
      Finset.univ.inf' Finset.univ_nonempty T = -50 := by
  refine ⟨![-100, -50], ![300, 0], ![200, -50], ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i; fin_cases i <;> simp
  · intro i; fin_cases i <;> simp
  · intro i; fin_cases i <;> simp
  · simp
  · rw [sound_two]; simp
  · apply le_antisymm
    · exact Finset.inf'_le _ (Finset.mem_univ 1)
    · apply Finset.le_inf'
      intro i _
      fin_cases i <;> simp

/-- 4. Only the pairs whose (a) margin is below the after-the-fact value can bind (credits >= 0). -/
theorem prune_exact (S : Finset ι) (h : S.Nonempty) (m c : ι → ℤ) (hc : ∀ i ∈ S, 0 ≤ c i)
    {i0 : ι} (hi0 : i0 ∈ S) [DecidableEq ι] :
    sound S h m c =
      (S.filter (fun i => i = i0 ∨ m i < m i0 + c i0)).inf'
        ⟨i0, Finset.mem_filter.2 ⟨hi0, Or.inl rfl⟩⟩ (fun i => m i + c i) := by
  unfold sound
  apply le_antisymm
  · exact Finset.le_inf' _ _ (fun i hi => Finset.inf'_le _ (Finset.mem_filter.1 hi).1)
  · apply Finset.le_inf'
    intro i hi
    by_cases hf : i = i0 ∨ m i < m i0 + c i0
    · exact Finset.inf'_le _ (Finset.mem_filter.2 ⟨hi, hf⟩)
    · push_neg at hf
      have h0 := Finset.inf'_le (s := S.filter (fun i => i = i0 ∨ m i < m i0 + c i0))
        (fun i => m i + c i) (Finset.mem_filter.2 ⟨hi0, Or.inl rfl⟩)
      have := hc i hi
      omega

/-- 5. If every other pair's (a) margin is at least the after-the-fact value, that value is exact. -/
theorem posthoc_exact_of_gap (S : Finset ι) (h : S.Nonempty) (m c : ι → ℤ) (hc : ∀ i ∈ S, 0 ≤ c i)
    {i0 : ι} (hi0 : i0 ∈ S) (hgap : ∀ i ∈ S, i ≠ i0 → m i0 + c i0 ≤ m i) :
    sound S h m c = m i0 + c i0 := by
  apply le_antisymm (posthoc_ge S h m c hi0)
  unfold sound
  apply Finset.le_inf'
  intro i hi
  by_cases e : i = i0
  · subst e; exact le_rfl
  · have := hgap i hi e
    have := hc i hi
    omega

/-- 6. Q-SOS1b: a sizer that stops when the after-the-fact value reaches 0 ships a row whose sound value is -290. -/
theorem sizer_ships_negative :
    let m : ℤ → Fin 2 → ℤ := fun L => ![L - 400, L - 390]
    let c : Fin 2 → ℤ := ![300, 0]
    (∀ L, ∀ i, m L 0 ≤ m L i) ∧ (∀ L, m L 0 + c 0 = L - 100) ∧
      (∀ L, sound Finset.univ Finset.univ_nonempty (m L) c = L - 390) ∧
      m 100 0 + c 0 = 0 ∧ sound Finset.univ Finset.univ_nonempty (m 100) c = -290 := by
  intro m c
  have hs : ∀ L, sound Finset.univ Finset.univ_nonempty (m L) c = L - 390 := by
    intro L
    rw [sound_two]
    simp only [m, c, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
    omega
  refine ⟨?_, ?_, hs, ?_, ?_⟩
  · intro L i; fin_cases i <;> simp [m] <;> omega
  · intro L; simp only [m, c, Matrix.cons_val_zero]; omega
  · simp only [m, c, Matrix.cons_val_zero]; omega
  · rw [hs]; norm_num

end Formal.Signoff.Starts
