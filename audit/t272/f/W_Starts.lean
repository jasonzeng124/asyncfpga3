import Formal.Signoff.Starts
/-! Auditor's witnesses for Starts.lean (T272 helper f). Every theorem below is proved (no sorry). -/
namespace AuditF.Starts
open Formal.Signoff.Starts

-- a concrete row: 3 pairs, margins / credits / true slacks
def m : Fin 3 → ℤ := ![-100, -50, -60]
def c : Fin 3 → ℤ := ![300, 0, 20]
def T : Fin 3 → ℤ := ![250, -40, -30]

-- (1) sound_bound applied to a concrete instance whose hypotheses hold (m + c <= T per pair)
theorem w_sound_bound : sound Finset.univ Finset.univ_nonempty m c ≤ Finset.univ.inf' Finset.univ_nonempty T :=
  sound_bound _ _ m c T (by intro i _; fin_cases i <;> decide)

-- the sound value of this row is -50 (pair 1), the post-hoc value (pair 0, least m) is +200
theorem w_sound_val : sound Finset.univ Finset.univ_nonempty m c = -50 := by
  unfold sound
  apply le_antisymm
  · exact Finset.inf'_le (fun i => m i + c i) (Finset.mem_univ 1)
  · apply Finset.le_inf'; intro i _; fin_cases i <;> decide

-- (2) posthoc_ge at i0 = 0
theorem w_posthoc_ge : sound Finset.univ Finset.univ_nonempty m c ≤ m 0 + c 0 :=
  posthoc_ge _ _ m c (Finset.mem_univ 0)

-- (4) prune_exact at i0 = 0 (credits >= 0): the filtered set is {0, 1, 2} here (all m < 200)
theorem w_prune_exact :
    sound Finset.univ Finset.univ_nonempty m c =
      (Finset.univ.filter (fun i => i = 0 ∨ m i < m 0 + c 0)).inf'
        ⟨0, Finset.mem_filter.2 ⟨Finset.mem_univ 0, Or.inl rfl⟩⟩ (fun i => m i + c i) :=
  prune_exact _ _ m c (by intro i _; fin_cases i <;> decide) (Finset.mem_univ 0)

-- (5) posthoc_exact_of_gap on an instance where the gap condition holds: m' = [0, 50, 60], c' = [40, 0, 0]
def m' : Fin 3 → ℤ := ![0, 50, 60]
def c' : Fin 3 → ℤ := ![40, 0, 0]
theorem w_exact_of_gap : sound Finset.univ Finset.univ_nonempty m' c' = 40 :=
  posthoc_exact_of_gap _ _ m' c' (by intro i _; fin_cases i <;> decide) (Finset.mem_univ 0)
    (by intro i _ h; fin_cases i <;> first | exact absurd rfl h | decide)

/-! Dropping `hc` (credits >= 0) breaks prune_exact: pair 1 has m = 5 (not below V = 0) but credit -10. -/
def mn : Fin 2 → ℤ := ![0, 5]
def cn : Fin 2 → ℤ := ![0, -10]
theorem prune_needs_hc :
    sound Finset.univ Finset.univ_nonempty mn cn ≠
      (Finset.univ.filter (fun i => i = 0 ∨ mn i < mn 0 + cn 0)).inf'
        ⟨0, Finset.mem_filter.2 ⟨Finset.mem_univ 0, Or.inl rfl⟩⟩ (fun i => mn i + cn i) := by
  rw [sound_two]
  have hf : (Finset.univ.filter (fun i : Fin 2 => i = 0 ∨ mn i < mn 0 + cn 0)) = {0} := by decide
  simp only [hf, Finset.inf'_singleton]
  decide

/-! Supplement (not in Starts.lean, claimed in FOR-RESEARCH A117: "it can sit above it by up to the whole credit of
the pair it was taken from"): with credits >= 0 and i0 the least-(a) pair, V - sound <= c i0. Proved here. -/
theorem posthoc_gap_le_credit {ι : Type*} (S : Finset ι) (h : S.Nonempty) (m c : ι → ℤ)
    (hc : ∀ i ∈ S, 0 ≤ c i) {i0 : ι} (hi0 : i0 ∈ S) (hleast : ∀ i ∈ S, m i0 ≤ m i) :
    (m i0 + c i0) - sound S h m c ≤ c i0 := by
  have : m i0 ≤ sound S h m c := by
    unfold sound
    apply Finset.le_inf'
    intro i hi
    have := hleast i hi; have := hc i hi; omega
  omega

end AuditF.Starts

#print axioms AuditF.Starts.w_sound_bound
#print axioms AuditF.Starts.w_prune_exact
#print axioms AuditF.Starts.w_exact_of_gap
#print axioms AuditF.Starts.prune_needs_hc
#print axioms AuditF.Starts.posthoc_gap_le_credit
