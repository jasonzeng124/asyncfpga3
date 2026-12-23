import Mathlib

/-!
# The corner sign-off's constraint set: what MIN / MAX by side, two corners and a CRPR credit imply (A113)

Research's corner sign-off (research/data/signoff/SIGNOFF_ASK.md, 2026-12-23) checks each race at the prjxray SLOW and
FAST corners with the must-be-later leg at the corner's MIN and the must-be-earlier leg at its MAX, and offers three
variants: (a) no CRPR, (b) a segment both legs share takes one value (credit sum MAX - MIN over it), (c) one value per
element type. Delays are real numbers (ps); a delay assignment is a function from arcs to delays.

Plain-language statements (everything else in the file is proof):
1. `side_assignment_sound`: if the later event's time L and the earlier event's time E are MONOTONE functions of the
   arc delays (sums, maxima for joins, minima for first-arrival: any max-plus / min-plus network), then for every
   assignment inside the box [lo, hi], L - E >= L(lo) - E(hi). Variant (a) is sound, joins included.
2. `common_prefix_cancels`: two paths with a common prefix c: for every assignment in the box, the later path minus the
   earlier path is >= (the later path's own arcs at MIN) - (the earlier path's own arcs at MAX). The CRPR credit is
   sound for that ONE pair of paths.
3. `critical_pair_credit_unsound`: a four-arc example where the credit taken from the critical pair only (the shortest
   later path and the longest earlier path share their first arc) gives margin +50 ps, yet an assignment inside the
   box has the earlier leg arrive 40 ps AFTER the later one. A sound (b) takes the minimum over every pair (equivalently
   over every node where two paths can diverge), not the credit of the two critical walks.
4. `corners_cover_interior`: if the margin is (minimum of finitely many affine functions of the die point t) minus
   (maximum of finitely many affine functions of t), i.e. the later leg is a shortest path and the earlier a longest
   path, each path's delay a lerp between its corner sums, then margin >= 0 at t = 0 and t = 1 implies margin >= 0 for
   every t in [0, 1]: the two corners cover every die between them.
5. `join_breaks_interior`: with a JOIN on the later side (its arrival is the maximum of two sums), the margin can be
   >= 0 at both corners and < 0 between them. Concrete legs with SLOW / FAST ratios 2.4, 2.0 and 2.12: +10 ps at both
   corners, -90 ps at t = 1/2. The same numbers, read with t as one element type's value between its MIN and MAX, refute
   the vertex argument of variant (c) when the later leg has a join.
NOT covered: whether any route's rows have the shapes of 3 or 5 (that is a property of the walks and the netlist), rise
versus fall (prjxray gives one band per arc), and anything about silicon.
-/

namespace Formal.Signoff

open Finset

/-! ## 1. MIN / MAX by side is sound for any monotone arrival functions -/

/-- Variant (a): with the later leg's time `L` and the earlier leg's time `E` monotone in the arc delays, the margin of
every assignment `δ` in the box `[lo, hi]` is at least `L lo - E hi`. -/
theorem side_assignment_sound {α : Type*} (L E : (α → ℝ) → ℝ) (hL : Monotone L) (hE : Monotone E)
    (lo hi δ : α → ℝ) (hlo : lo ≤ δ) (hhi : δ ≤ hi) :
    L lo - E hi ≤ L δ - E δ :=
  sub_le_sub (hL hlo) (hE hhi)

/-! ## 2. The credit of one shared prefix is sound for that pair -/

theorem common_prefix_cancels {α : Type*} (lo hi δ : α → ℝ) (hlo : ∀ x, lo x ≤ δ x) (hhi : ∀ x, δ x ≤ hi x)
    (c p q : List α) :
    (p.map lo).sum - (q.map hi).sum ≤ ((c ++ p).map δ).sum - ((c ++ q).map δ).sum := by
  simp only [List.map_append, List.sum_append]
  have h1 : (p.map lo).sum ≤ (p.map δ).sum := List.sum_le_sum (fun x _ => hlo x)
  have h2 : (q.map δ).sum ≤ (q.map hi).sum := List.sum_le_sum (fun x _ => hhi x)
  linarith

/-! ## 3. The credit of the CRITICAL pair is not sound

Arcs: `sa` (launch -> a), `aR` (a -> the later event R), `aD` (a -> the earlier event D), `sD` (launch -> D by another
route). Boxes (ps): sa [100, 200], aR [100, 100], aD [50, 50], sD [240, 240].
Later leg: R = sa + aR (one path). Earlier leg: D = max (sa + aD) sD (two paths, D waits for the later of them is the
pessimistic reading for a longest walk; a first-arrival reading only makes D earlier, see the remark below).
The critical pair: shortest later path {sa, aR} (200 at MIN), longest earlier path {sa, aD} (250 at MAX, against 240
for sD). They share `sa`, credit MAX - MIN = 100, so variant (a) gives 200 - 250 = -50 and the critical-pair credit
+50. The assignment below (sa at its MIN) puts D at 240 and R at 200. -/

inductive Arc | sa | aR | aD | sD
  deriving DecidableEq

def lo : Arc → ℝ
  | .sa => 100 | .aR => 100 | .aD => 50 | .sD => 240
def hi : Arc → ℝ
  | .sa => 200 | .aR => 100 | .aD => 50 | .sD => 240

/-- the later event's time: one path -/
def tR (δ : Arc → ℝ) : ℝ := δ .sa + δ .aR
/-- the earlier event's time as a longest walk sees it: the later of its two paths -/
def tD (δ : Arc → ℝ) : ℝ := max (δ .sa + δ .aD) (δ .sD)

/-- variant (a): later at MIN, earlier at MAX -/
def marginA : ℝ := tR lo - tD hi
/-- the critical pair's shared prefix {sa} credited MAX - MIN -/
def creditCritical : ℝ := hi .sa - lo .sa
def marginB_critical : ℝ := marginA + creditCritical

theorem critical_pair_credit_unsound :
    marginA = -50 ∧ marginB_critical = 50 ∧
    ∃ δ : Arc → ℝ, (∀ x, lo x ≤ δ x ∧ δ x ≤ hi x) ∧ tR δ - tD δ = -40 := by
  refine ⟨?_, ?_, lo, fun x => ⟨le_refl _, ?_⟩, ?_⟩
  · simp only [marginA, tR, tD, lo, hi]; norm_num
  · simp only [marginB_critical, marginA, creditCritical, tR, tD, lo, hi]; norm_num
  · cases x <;> simp only [lo, hi] <;> norm_num
  · simp only [tR, tD, lo]; norm_num

/-- the pair that does not share `sa` gives the true bound: R's path at MIN against `sD` at MAX -/
theorem disjoint_pair_bound : tR lo - hi .sD = -40 := by
  simp only [tR, lo, hi]; norm_num

/-! ## 4. Two corners cover every die between them, for shortest-against-longest margins -/

theorem corners_cover_interior {ι κ : Type*} (P : Finset ι) (Q : Finset κ) (hP : P.Nonempty) (hQ : Q.Nonempty)
    (a b : ι → ℝ) (c d : κ → ℝ)
    (h0 : Q.sup' hQ (fun j => c j + d j * 0) ≤ P.inf' hP (fun i => a i + b i * 0))
    (h1 : Q.sup' hQ (fun j => c j + d j * 1) ≤ P.inf' hP (fun i => a i + b i * 1))
    (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    Q.sup' hQ (fun j => c j + d j * t) ≤ P.inf' hP (fun i => a i + b i * t) := by
  apply Finset.sup'_le
  intro j hj
  apply Finset.le_inf'
  intro i hi
  have e0 := (Finset.le_sup' (fun j => c j + d j * 0) hj).trans (h0.trans (Finset.inf'_le _ hi))
  have e1 := (Finset.le_sup' (fun j => c j + d j * 1) hj).trans (h1.trans (Finset.inf'_le _ hi))
  simp only [mul_zero, add_zero, mul_one] at e0 e1
  nlinarith [mul_nonneg ht0 (sub_nonneg.mpr e1), mul_nonneg (sub_nonneg.mpr ht1) (sub_nonneg.mpr e0)]

/-! ## 5. A join on the later side breaks it

Two inputs of a join on the request side, 1500 -> 3600 ps and 1700 -> 3400 ps from FAST to SLOW (ratios 2.4 and 2.0),
against a data leg 1690 -> 3590 ps (2.12). The request is the later of the two inputs. -/

def joinIn1 (t : ℝ) : ℝ := 1500 + 2100 * t
def joinIn2 (t : ℝ) : ℝ := 1700 + 1700 * t
def dataLeg (t : ℝ) : ℝ := 1690 + 1900 * t
def joinMargin (t : ℝ) : ℝ := max (joinIn1 t) (joinIn2 t) - dataLeg t

theorem join_breaks_interior :
    joinMargin 0 = 10 ∧ joinMargin 1 = 10 ∧ joinMargin (1 / 2) = -90 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [joinMargin, joinIn1, joinIn2, dataLeg] <;> norm_num

end Formal.Signoff
