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
# A113 follow-up (research, 2026-12-23 04:30Z): F1, a node that dominates both pins; F2, joins between the corners

Research's two questions after A113 (research/ONCALL/formal.md, "Follow-up to A113"):
- F1: rule C. Both legs leave one start s. If a node X lies on every path from s to both pins, may the margin be taken
  relative to X (shortest at MIN from X to the later pin, minus longest at MAX from X to the earlier pin), however X's
  transition was brought about?
- F2: a join on the later side (A'j rows). If the SAME input is last at both corners, is the join's output a lerp between
  its corner values, so that the corners cover the dies between them, as for a single path?

Delays are real numbers (ps). Plain-language statements (everything else in the file is proof):

F1.
1. `Net`: a pin's arrival as a network rooted at X: X's own transition (`root`), then arcs, first arrivals (a minimum:
   a shortest walk's choice) and joins (a maximum: an AND / C-element). A network whose only leaf is `root` is a pin
   that every path from the start reaches through X.
2. `dominator_cancels`: for two such networks (the later pin's and the earlier pin's), for every delay assignment inside
   the box [lo, hi] and EVERY time x at which X's one transition happens, the later pin's arrival minus the earlier
   pin's is at least (later network at lo from X) - (earlier network at hi from X). Nothing before X enters, so
   whatever path, storage or prefix brought X's transition is irrelevant, as long as both legs see the same transition
   of X. Joins and first arrivals after X are allowed.

F2. The die point t runs from the FAST corner (t = 0) to the SLOW corner (t = 1); every arc's delay is affine in t, so
a single path's arrival is affine in t. `ChordBound f D`: between the corners, f never falls more than D below the
chord (the lerp of its two corner values).
3. `chord_affine`, `chord_add`: a single path (or a sum of independent terms) is on its chord.
4. `join_lead_lerp`: two affine inputs, input 1 last at both corners: the join IS input 1 for every t in [0, 1], an exact
   lerp. That answers F2 as asked for single-path inputs.
5. `chord_join_lead`: the general form. If input 1 is last at both corners and input 1 itself keeps within D1 of its
   chord, the join keeps within D1 of ITS chord. Nothing is assumed about input 2. With shortest-walk (non-affine)
   inputs the join is not a lerp, but it is never below the lerp, which is what the sign-off needs.
6. `chord_join_cross`: inputs that cross (input 1 last at FAST by u, input 2 last at SLOW by v): the join keeps within
   max(D1, D2) + u v / (u + v) of its chord. For affine inputs this is research's `dip_x`; u v / (u + v) <= (u + v) / 4
   = |q1 - q2| / 4 (`cross_dip_le`).
7. `chord_first`: a first arrival (a shortest walk's minimum over its in-edges) keeps within max_i (D_i - s_i) of its
   chord, where s_i is in-edge i's slack: the smaller, over the two corners, of how much later than the node it arrives.
   So a join off the capture path matters only by the amount its dip exceeds its slack. `chord_first_fin`: the same for
   n in-edges, each slack taken over the node's own arrival.
8. `chord_weaken`: a function above another with the same corner values inherits its bound (a k-input join: the max of
   all inputs is above the max of the FAST leader and the SLOW leader, with the same corner values).
9. `chord_longest`: the earlier leg (a longest walk: maxima of affine sums) is never ABOVE its chord.
10. `margin_between_corners`: later leg within DL below its chord, earlier leg within DE above its chord: anywhere between
    the corners the margin is at least (the smaller corner margin) - DL - DE.
11. `offpath_join_breaks`: the capture path has NO join at either corner (it is the earliest in-edge at both), yet the
    margin is +10 at both corners and -80 at t = 1/2, because a crossing join on the other in-edge (dip 100, slack 10)
    becomes the earliest in between. So a crossing-aware dip summed over the joins on the capture path only is NOT
    sound; the recursion of 6-7 over the whole walk gives 90 here, which is tight (`offpath_bound_tight`).
NOT covered: which joins and in-edges the walks of a route have (a property of corner_audit's walks and the netlist),
rise versus fall (prjxray gives one band per arc), whether both legs of a row really see one transition of X (a property
of the walks: tighten.walk does not expand a storage node other than its start), and anything about silicon.
-/

namespace Formal.Signoff.Walks

/-! ## F1. Everything before a node that dominates both pins cancels -/

/-- A pin's arrival as a network rooted at one node X. -/
inductive Net (α : Type*) where
  | root : Net α
  | arc : Net α → α → Net α
  | first : Net α → Net α → Net α
  | join : Net α → Net α → Net α

namespace Net

variable {α : Type*}

/-- the pin's arrival when X transitions at `x` and arc `a` takes `δ a` -/
def eval (δ : α → ℝ) (x : ℝ) : Net α → ℝ
  | root => x
  | arc e a => e.eval δ x + δ a
  | first e₁ e₂ => min (e₁.eval δ x) (e₂.eval δ x)
  | join e₁ e₂ => max (e₁.eval δ x) (e₂.eval δ x)

/-- moving X's transition by `c` moves the pin by `c` -/
theorem eval_shift (δ : α → ℝ) (x c : ℝ) (e : Net α) : e.eval δ (x + c) = e.eval δ x + c := by
  induction e with
  | root => rfl
  | arc e a ih => simp only [eval, ih]; ring
  | first e₁ e₂ ih₁ ih₂ => simp only [eval, ih₁, ih₂, min_add_add_right]
  | join e₁ e₂ ih₁ ih₂ => simp only [eval, ih₁, ih₂, max_add_add_right]

/-- slower arcs never make a pin earlier -/
theorem eval_mono {δ δ' : α → ℝ} (h : ∀ a, δ a ≤ δ' a) (x : ℝ) (e : Net α) : e.eval δ x ≤ e.eval δ' x := by
  induction e with
  | root => exact le_rfl
  | arc e a ih => exact add_le_add ih (h a)
  | first e₁ e₂ ih₁ ih₂ => exact min_le_min ih₁ ih₂
  | join e₁ e₂ ih₁ ih₂ => exact max_le_max ih₁ ih₂

end Net

/-- F1: the X-relative margin. `L` is the later pin's network from X, `E` the earlier pin's; `x` is the time of X's one
transition, whatever brought it. -/
theorem dominator_cancels {α : Type*} (L E : Net α) (lo hi δ : α → ℝ) (hlo : ∀ a, lo a ≤ δ a)
    (hhi : ∀ a, δ a ≤ hi a) (x : ℝ) :
    L.eval lo 0 - E.eval hi 0 ≤ L.eval δ x - E.eval δ x := by
  have h1 : L.eval δ x = L.eval δ 0 + x := by simpa using Net.eval_shift δ 0 x L
  have h2 : E.eval δ x = E.eval δ 0 + x := by simpa using Net.eval_shift δ 0 x E
  rw [h1, h2]
  have := Net.eval_mono hlo 0 L
  have := Net.eval_mono hhi 0 E
  linarith

/-! ## F2. Joins between the corners -/

/-- between the corners (t = 0 FAST, t = 1 SLOW), `f` is never more than `D` below its chord -/
def ChordBound (f : ℝ → ℝ) (D : ℝ) : Prop :=
  ∀ t : ℝ, 0 ≤ t → t ≤ 1 → (1 - t) * f 0 + t * f 1 - D ≤ f t

theorem chord_affine (a b : ℝ) : ChordBound (fun t => a + b * t) 0 := by
  intro t _ _
  simp only [mul_zero, add_zero, mul_one, sub_zero]
  linarith

theorem chord_mono {f : ℝ → ℝ} {D D' : ℝ} (h : ChordBound f D) (hD : D ≤ D') : ChordBound f D' := by
  intro t h0 h1
  have := h t h0 h1
  linarith

theorem chord_add {f g : ℝ → ℝ} {D D' : ℝ} (hf : ChordBound f D) (hg : ChordBound g D') :
    ChordBound (fun t => f t + g t) (D + D') := by
  intro t h0 h1
  have := hf t h0 h1
  have := hg t h0 h1
  simp only
  linarith

/-- 4: single-path inputs, input 1 last at both corners: the join is input 1 everywhere between them -/
theorem join_lead_lerp (p1 q1 p2 q2 t : ℝ) (h0 : p2 ≤ p1) (h1 : p2 + q2 ≤ p1 + q1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    max (p1 + q1 * t) (p2 + q2 * t) = p1 + q1 * t := by
  apply max_eq_left
  nlinarith [mul_nonneg ht0 (sub_nonneg.mpr h1), mul_nonneg (sub_nonneg.mpr ht1) (sub_nonneg.mpr h0)]

/-- 5: the same leader at both corners: the join inherits the leader's bound; nothing is assumed about input 2 -/
theorem chord_join_lead {f₁ f₂ : ℝ → ℝ} {D₁ : ℝ} (h₁ : ChordBound f₁ D₁) (h0 : f₂ 0 ≤ f₁ 0) (h1 : f₂ 1 ≤ f₁ 1) :
    ChordBound (fun t => max (f₁ t) (f₂ t)) D₁ := by
  intro t ht0 ht1
  simp only [max_eq_left h0, max_eq_left h1]
  exact (h₁ t ht0 ht1).trans (le_max_left _ _)

/-- 6: crossing inputs: input 1 last at FAST by `u`, input 2 last at SLOW by `v` -/
theorem chord_join_cross {f₁ f₂ : ℝ → ℝ} {D₁ D₂ : ℝ} (h₁ : ChordBound f₁ D₁) (h₂ : ChordBound f₂ D₂)
    (h0 : f₂ 0 ≤ f₁ 0) (h1 : f₁ 1 ≤ f₂ 1) :
    ChordBound (fun t => max (f₁ t) (f₂ t))
      (max D₁ D₂ + (f₁ 0 - f₂ 0) * (f₂ 1 - f₁ 1) / ((f₁ 0 - f₂ 0) + (f₂ 1 - f₁ 1)) / 2) := by
  intro t ht0 ht1
  simp only [max_eq_left h0, max_eq_right h1]
  set u := f₁ 0 - f₂ 0 with hu_def
  set v := f₂ 1 - f₁ 1 with hv_def
  have hu : 0 ≤ u := by linarith
  have hv : 0 ≤ v := by linarith
  have e1 := h₁ t ht0 ht1
  have e2 := h₂ t ht0 ht1
  have hD1 : D₁ ≤ max D₁ D₂ := le_max_left _ _
  have hD2 : D₂ ≤ max D₁ D₂ := le_max_right _ _
  -- f₁ t ≥ chord - t v - D₁ and f₂ t ≥ chord - (1 - t) u - D₂, where chord = (1 - t) f₁ 0 + t f₂ 1
  rcases eq_or_lt_of_le (add_nonneg hu hv) with hz | hpos
  · have hu0 : u = 0 := by linarith
    have hv0 : v = 0 := by linarith
    rw [← hz, div_zero]
    have : f₁ 1 = f₂ 1 := by linarith
    calc (1 - t) * f₁ 0 + t * f₂ 1 - (max D₁ D₂ + 0) ≤ f₁ t := by rw [← this]; linarith
      _ ≤ max (f₁ t) (f₂ t) := le_max_left _ _
  · set k := u * v / (u + v) with hk_def
    have hk : k * (u + v) = u * v := by rw [hk_def]; field_simp
    by_cases hc : t * v ≤ k
    · calc (1 - t) * f₁ 0 + t * f₂ 1 - (max D₁ D₂ + k) ≤ f₁ t := by
            have : t * f₂ 1 = t * f₁ 1 + t * v := by rw [hv_def]; ring
            nlinarith
        _ ≤ max (f₁ t) (f₂ t) := le_max_left _ _
    · push_neg at hc
      have hkey : (1 - t) * u ≤ k := by
        -- t v (u + v) > u v forces t (u + v) > u (then v > 0), so u (u - t (u + v)) <= 0
        have h3 : u * v < t * v * (u + v) := by nlinarith
        have hvpos : 0 < v := by
          rcases eq_or_lt_of_le hv with h | h
          · rw [← h] at h3; simp at h3
          · exact h
        have h4 : u < t * (u + v) := by nlinarith
        nlinarith [mul_nonneg hu (le_of_lt (sub_pos.mpr h4))]
      calc (1 - t) * f₁ 0 + t * f₂ 1 - (max D₁ D₂ + k) ≤ f₂ t := by
            have : (1 - t) * f₁ 0 = (1 - t) * f₂ 0 + (1 - t) * u := by rw [hu_def]; ring
            nlinarith
        _ ≤ max (f₁ t) (f₂ t) := le_max_right _ _

/-- the crossing dip u v / (u + v) is at most a quarter of u + v (= |q1 - q2| for affine inputs): A113's bound -/
theorem cross_dip_le (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) : u * v / (u + v) ≤ (u + v) / 4 := by
  rcases eq_or_lt_of_le (add_nonneg hu hv) with hz | hpos
  · rw [← hz]; simp
  · rw [div_le_div_iff₀ hpos (by norm_num : (0:ℝ) < 4)]
    nlinarith [sq_nonneg (u - v)]

/-- 7: a first arrival over two in-edges; `s₁`, `s₂` are their slacks over the node at the two corners -/
theorem chord_first {f₁ f₂ : ℝ → ℝ} {D₁ D₂ : ℝ} (h₁ : ChordBound f₁ D₁) (h₂ : ChordBound f₂ D₂) :
    ChordBound (fun t => min (f₁ t) (f₂ t))
      (max (D₁ - min (f₁ 0 - min (f₁ 0) (f₂ 0)) (f₁ 1 - min (f₁ 1) (f₂ 1)))
           (D₂ - min (f₂ 0 - min (f₁ 0) (f₂ 0)) (f₂ 1 - min (f₁ 1) (f₂ 1)))) := by
  intro t ht0 ht1
  simp only
  set m0 := min (f₁ 0) (f₂ 0)
  set m1 := min (f₁ 1) (f₂ 1)
  set s₁ := min (f₁ 0 - m0) (f₁ 1 - m1)
  set s₂ := min (f₂ 0 - m0) (f₂ 1 - m1)
  have hs1a : s₁ ≤ f₁ 0 - m0 := min_le_left _ _
  have hs1b : s₁ ≤ f₁ 1 - m1 := min_le_right _ _
  have hs2a : s₂ ≤ f₂ 0 - m0 := min_le_left _ _
  have hs2b : s₂ ≤ f₂ 1 - m1 := min_le_right _ _
  have hM1 : D₁ - s₁ ≤ max (D₁ - s₁) (D₂ - s₂) := le_max_left _ _
  have hM2 : D₂ - s₂ ≤ max (D₁ - s₁) (D₂ - s₂) := le_max_right _ _
  have e1 := h₁ t ht0 ht1
  have e2 := h₂ t ht0 ht1
  apply le_min
  · nlinarith [mul_le_mul_of_nonneg_left hs1a (sub_nonneg.mpr ht1), mul_le_mul_of_nonneg_left hs1b ht0]
  · nlinarith [mul_le_mul_of_nonneg_left hs2a (sub_nonneg.mpr ht1), mul_le_mul_of_nonneg_left hs2b ht0]

/-- 7, n in-edges: each in-edge's slack is taken over the node's own arrival (iterating `chord_first` is weaker) -/
theorem chord_first_fin {ι : Type*} (S : Finset ι) (hS : S.Nonempty) (f : ι → ℝ → ℝ) (D : ι → ℝ)
    (h : ∀ i ∈ S, ChordBound (f i) (D i)) :
    ChordBound (fun t => S.inf' hS (fun i => f i t))
      (S.sup' hS (fun i => D i - min (f i 0 - S.inf' hS (fun j => f j 0)) (f i 1 - S.inf' hS (fun j => f j 1)))) := by
  intro t ht0 ht1
  apply Finset.le_inf'
  intro i hi
  set m0 := S.inf' hS (fun j => f j 0)
  set m1 := S.inf' hS (fun j => f j 1)
  set s := min (f i 0 - m0) (f i 1 - m1)
  have hsa : s ≤ f i 0 - m0 := min_le_left _ _
  have hsb : s ≤ f i 1 - m1 := min_le_right _ _
  have hD : D i - s ≤ S.sup' hS (fun i => D i - min (f i 0 - m0) (f i 1 - m1)) :=
    Finset.le_sup' (fun i => D i - min (f i 0 - m0) (f i 1 - m1)) hi
  have e := h i hi t ht0 ht1
  nlinarith [mul_le_mul_of_nonneg_left hsa (sub_nonneg.mpr ht1), mul_le_mul_of_nonneg_left hsb ht0]

/-- 8: above a bounded function, with the same corner values -/
theorem chord_weaken {f g : ℝ → ℝ} {D : ℝ} (hg : ChordBound g D) (hle : ∀ t, g t ≤ f t) (h0 : f 0 = g 0)
    (h1 : f 1 = g 1) : ChordBound f D := by
  intro t ht0 ht1
  rw [h0, h1]
  exact (hg t ht0 ht1).trans (hle t)

/-- 9: the earlier leg, a longest walk: the negated maximum of two legs never above their chords is never above its own -/
theorem chord_longest {f₁ f₂ : ℝ → ℝ} {D₁ D₂ : ℝ} (h₁ : ChordBound (fun t => -f₁ t) D₁)
    (h₂ : ChordBound (fun t => -f₂ t) D₂) : ChordBound (fun t => -max (f₁ t) (f₂ t)) (max D₁ D₂) := by
  have h := chord_first h₁ h₂
  have e : (fun t => min (-f₁ t) (-f₂ t)) = (fun t => -max (f₁ t) (f₂ t)) := by
    funext t; rw [min_neg_neg]
  rw [e] at h
  apply chord_mono h
  apply max_le_max
  · have : 0 ≤ min (-f₁ 0 - min (-f₁ 0) (-f₂ 0)) (-f₁ 1 - min (-f₁ 1) (-f₂ 1)) :=
      le_min (sub_nonneg.mpr (min_le_left _ _)) (sub_nonneg.mpr (min_le_left _ _))
    linarith
  · have : 0 ≤ min (-f₂ 0 - min (-f₁ 0) (-f₂ 0)) (-f₂ 1 - min (-f₁ 1) (-f₂ 1)) :=
      le_min (sub_nonneg.mpr (min_le_right _ _)) (sub_nonneg.mpr (min_le_right _ _))
    linarith

/-- 10: the margin anywhere between the corners -/
theorem margin_between_corners {L E : ℝ → ℝ} {DL DE : ℝ} (hL : ChordBound L DL) (hE : ChordBound (fun t => -E t) DE)
    (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    min (L 0 - E 0) (L 1 - E 1) - DL - DE ≤ L t - E t := by
  have e1 := hL t ht0 ht1
  have e2 := hE t ht0 ht1
  simp only at e2
  have hm0 : min (L 0 - E 0) (L 1 - E 1) ≤ L 0 - E 0 := min_le_left _ _
  have hm1 : min (L 0 - E 0) (L 1 - E 1) ≤ L 1 - E 1 := min_le_right _ _
  nlinarith [mul_le_mul_of_nonneg_left hm0 (sub_nonneg.mpr ht1), mul_le_mul_of_nonneg_left hm1 ht0]

/-! ### 11. A crossing join OFF the capture path

The later pin's shortest walk has two in-edges: the capture path A (no join; 1690 -> 3590 ps FAST -> SLOW, the earlier
in-edge at both corners) and a join J of A113's two inputs (1500 -> 3600 and 1700 -> 3400: 1700 at FAST, 3600 at SLOW, so
10 ps of slack at each corner, crossing dip 200 * 200 / 400 = 100). Data leg 1680 -> 3580. -/

def pathA (t : ℝ) : ℝ := 1690 + 1900 * t
def joinJ (t : ℝ) : ℝ := max (1500 + 2100 * t) (1700 + 1700 * t)
def laterPin (t : ℝ) : ℝ := min (pathA t) (joinJ t)
def dataE (t : ℝ) : ℝ := 1680 + 1900 * t

theorem offpath_join_breaks :
    pathA 0 < joinJ 0 ∧ pathA 1 < joinJ 1 ∧
    laterPin 0 - dataE 0 = 10 ∧ laterPin 1 - dataE 1 = 10 ∧ laterPin (1 / 2) - dataE (1 / 2) = -80 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp only [laterPin, pathA, joinJ, dataE] <;> norm_num

/-- the recursion of 6-7 gives exactly the dip: J's own bound 100 less its slack 10 -/
theorem offpath_bound_tight :
    min (laterPin 0 - dataE 0) (laterPin 1 - dataE 1) - (100 - min (joinJ 0 - laterPin 0) (joinJ 1 - laterPin 1))
      = laterPin (1 / 2) - dataE (1 / 2) ∧
    (1700 - 1500 : ℝ) * (3600 - 3400) / ((1700 - 1500) + (3600 - 3400)) = 100 := by
  refine ⟨?_, ?_⟩
  · simp only [laterPin, pathA, joinJ, dataE]; norm_num
  · norm_num

end Formal.Signoff.Walks
