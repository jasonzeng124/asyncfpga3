import Formal.Signoff.Corner
/-! Auditor's witnesses for Corner.lean (T272 helper f). -/
namespace AuditF.Corner
open Formal.Signoff

theorem tR_mono : Monotone tR := fun a b h => add_le_add (h .sa) (h .aR)
theorem tD_mono : Monotone tD := fun a b h => max_le_max (add_le_add (h .sa) (h .aD)) (h .sD)
theorem lo_le_hi : lo ≤ hi := by intro x; cases x <;> simp [lo, hi] <;> norm_num

/-- side_assignment_sound on A113's own 4-arc example, at an interior assignment -/
def mid : Arc → ℝ | .sa => 150 | .aR => 100 | .aD => 50 | .sD => 240
theorem w_side : tR lo - tD hi ≤ tR mid - tD mid :=
  side_assignment_sound tR tD tR_mono tD_mono lo hi mid
    (by intro x; cases x <;> simp [lo, mid] <;> norm_num) (by intro x; cases x <;> simp [hi, mid] <;> norm_num)

/-- dropping monotonicity breaks it: a "later" time that DEcreases with the arc delay -/
theorem side_needs_mono :
    ¬ ((fun δ : Arc → ℝ => -δ .sa) lo - tD hi ≤ (fun δ : Arc → ℝ => -δ .sa) hi - tD hi) := by
  simp [lo, hi, tD]; norm_num

/-- common_prefix_cancels on lists: prefix [sa], later own arcs [aR], earlier own arcs [aD] -/
theorem w_prefix : ([Arc.aR].map lo).sum - ([Arc.aD].map hi).sum ≤
    (([Arc.sa] ++ [Arc.aR]).map mid).sum - (([Arc.sa] ++ [Arc.aD]).map mid).sum :=
  common_prefix_cancels lo hi mid (by intro x; cases x <;> simp [lo, mid] <;> norm_num)
    (by intro x; cases x <;> simp [hi, mid] <;> norm_num) [Arc.sa] [Arc.aR] [Arc.aD]

/-- corners_cover_interior: 2 later paths, 2 earlier paths, margin >= 0 at both corners -/
def a : Fin 2 → ℝ := ![1700, 1690]
def b : Fin 2 → ℝ := ![1700, 1950]
def c : Fin 2 → ℝ := ![1600, 1650]
def d : Fin 2 → ℝ := ![1700, 1600]
theorem w_cover (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    Finset.univ.sup' Finset.univ_nonempty (fun j => c j + d j * t) ≤
      Finset.univ.inf' Finset.univ_nonempty (fun i => a i + b i * t) := by
  apply corners_cover_interior _ _ _ _ a b c d _ _ t h0 h1
  · apply Finset.sup'_le; intro j _; apply Finset.le_inf'; intro i _
    fin_cases i <;> fin_cases j <;> simp [a, b, c, d] <;> norm_num
  · apply Finset.sup'_le; intro j _; apply Finset.le_inf'; intro i _
    fin_cases i <;> fin_cases j <;> simp [a, b, c, d] <;> norm_num

/-- join_dip_bound at the A113 example, t = 1/2: the bound is -90 and the margin is -90 -/
theorem w_join_dip :
    min (max 1500 1700 - 1690) (max (1500 + 2100) (1700 + 1700) - (1690 + 1900)) - |(2100:ℝ) - 1700| / 4 ≤
      max (1500 + 2100 * (1/2:ℝ)) (1700 + 1700 * (1/2)) - (1690 + 1900 * (1/2)) :=
  join_dip_bound 1500 2100 1700 1700 1690 1900 (1/2) (by norm_num) (by norm_num)

#print axioms w_side
#print axioms side_needs_mono
#print axioms w_prefix
#print axioms w_cover
#print axioms w_join_dip
end AuditF.Corner
