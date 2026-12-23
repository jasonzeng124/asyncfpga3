import Formal.Signoff.Walks
/-! Auditor's witnesses for Walks.lean (T272 helper f). -/
namespace AuditF.Walks
open Formal.Signoff.Walks

/-- later pin: join of two arcs after X; earlier pin: first arrival of an arc and a 2-arc path -/
def Lnet : Net (Fin 3) := .join (.arc .root 0) (.arc .root 1)
def Enet : Net (Fin 3) := .first (.arc .root 2) (.arc (.arc .root 0) 2)
def lo : Fin 3 → ℝ := ![100, 150, 80]
def hi : Fin 3 → ℝ := ![200, 160, 90]
def δ : Fin 3 → ℝ := ![130, 155, 85]

theorem w_dominator : Lnet.eval lo 0 - Enet.eval hi 0 ≤ Lnet.eval δ 1234 - Enet.eval δ 1234 :=
  dominator_cancels Lnet Enet lo hi δ (by intro a; fin_cases a <;> simp [lo, δ] <;> norm_num)
    (by intro a; fin_cases a <;> simp [hi, δ] <;> norm_num) 1234

-- the two sides here: 60 <= 70 (not vacuous)
theorem w_dominator_vals : Lnet.eval lo 0 - Enet.eval hi 0 = 60 ∧ Lnet.eval δ 1234 - Enet.eval δ 1234 = 70 := by
  simp [Lnet, Enet, Net.eval, lo, hi, δ]; norm_num

/-- If the two legs see DIFFERENT transitions of X (x for the later pin, x' for the earlier), the bound fails: the
"same transition" condition (which the Lean model builds in by evaluating both nets at one x) is load-bearing. -/
theorem dominator_needs_same_x :
    ¬ (Lnet.eval lo 0 - Enet.eval hi 0 ≤ Lnet.eval δ 0 - Enet.eval δ 100) := by
  simp [Lnet, Enet, Net.eval, lo, hi, δ]; norm_num

/-- chord_join_cross on A113's crossing pair (u = v = 200): D = 100, attained at t = 1/2 -/
theorem w_cross :
    ChordBound (fun t => max ((fun t => 1700 + 1700 * t) t) ((fun t : ℝ => 1500 + 2100 * t) t)) 100 := by
  have h := chord_join_cross (chord_affine 1700 1700) (chord_affine 1500 2100) (by norm_num) (by norm_num)
  convert h using 1; norm_num

/-- chord_first on two affine in-edges with slacks: a non-trivial instance -/
theorem w_first : ChordBound (fun t => min (1690 + 1900 * t) (1700 + 1700 * t)) 0 := by
  have h := chord_first (chord_affine 1690 1900) (chord_affine 1700 1700)
  convert h using 1; norm_num

/-- margin_between_corners on the offpath example's legs with D_L = 90, D_E = 0: gives -80 at t = 1/2, exactly -/
theorem w_margin :
    min (laterPin 0 - dataE 0) (laterPin 1 - dataE 1) - 90 - 0 ≤ laterPin (1/2) - dataE (1/2) := by
  have e0 : laterPin 0 = 1690 := by simp only [laterPin, pathA, joinJ]; norm_num
  have e1 : laterPin 1 = 3590 := by simp only [laterPin, pathA, joinJ]; norm_num
  have hL : ChordBound laterPin 90 := by
    intro t h0 h1
    rw [e0, e1]
    simp only [laterPin, pathA, joinJ]
    apply le_min
    · nlinarith
    · rcases le_total t (1/2) with ht | ht
      · apply le_max_of_le_right; nlinarith
      · apply le_max_of_le_left; nlinarith
  have hE : ChordBound (fun t => -dataE t) 0 := by
    have := chord_affine (-1680) (-1900)
    convert this using 2 with t; simp [dataE]; ring
  exact margin_between_corners hL hE (1/2) (by norm_num) (by norm_num)

#print axioms w_dominator
#print axioms dominator_needs_same_x
#print axioms w_cross
#print axioms w_margin
#print axioms w_first
end AuditF.Walks
