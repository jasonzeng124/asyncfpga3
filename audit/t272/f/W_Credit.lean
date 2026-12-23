import Formal.Signoff.Credit
/-! Auditor's witnesses for Credit.lean (T272 helper f). -/
namespace AuditF.Credit
open Formal.Signoff.Walks Formal.Signoff.Credit

/-- leaves: 0 = 1500 + 2100 t, 1 = 1700 + 1700 t (A113's crossing pair), 2 = a floor leaf 1600 + 1900 t -/
noncomputable def g : Fin 3 → ℝ → ℝ := fun b t => if b = 0 then 1500 + 2100 * t else if b = 1 then 1700 + 1700 * t
  else 1600 + 1900 * t
theorem g_chord (b : Fin 3) : ChordBound (g b) 0 := by
  fin_cases b
  · have e : g 0 = fun t => 1500 + 2100 * t := by funext t; simp [g]
    simp only [Fin.zero_eta]; rw [e]; exact chord_affine _ _
  · have e : g 1 = fun t => 1700 + 1700 * t := by funext t; simp [g]
    simp only [Fin.mk_one]; rw [e]; exact chord_affine _ _
  · have e : g 2 = fun t => 1600 + 1900 * t := by funext t; simp [g]
    rw [show (⟨2, by norm_num⟩ : Fin 3) = 2 from rfl, e]; exact chord_affine _ _

/-- the network: an arc after the join of leaves 0 and 1 -/
def net : DNet (Fin 3) := .arc (.join (.leaf 0) (.leaf 1)) 10 5

theorem dip_net : dip g (fun _ => 0) net = 100 := by
  simp only [net, dip, joinD, DNet.eval, g]
  norm_num

/-- dip_sound on this instance, and the bound is attained at t = 1/2 (so it is not vacuous / not loose here) -/
theorem w_dip_sound : ChordBound (net.eval g) 100 := by
  have := dip_sound g (fun _ => 0) g_chord net
  rwa [dip_net] at this

theorem w_dip_tight :
    (1 - 1/2) * net.eval g 0 + (1/2) * net.eval g 1 - 100 = net.eval g (1/2) := by
  simp only [net, DNet.eval, g]; norm_num

/-- dip_nonexp: leaves' D raised by 7 -/
theorem w_dip_nonexp : dip g (fun _ => 7) net ≤ dip g (fun _ => 0) net + 7 :=
  dip_nonexp g (fun _ => 0) (fun _ => 7) 7 (by intro b; norm_num) net

/-- credit_readings with leaf 2 as the floor b₀ (DF = 0 is its own bound; take DF = 3 to exercise the update) inside a
join with leaf 0 -/
def net2 : DNet (Fin 3) := .join (.leaf 0) (.leaf 2)
theorem w_credit_readings :
    ChordBound (net2.eval g) (dip g (Function.update (fun _ => 0) 2 3) net2) ∧
    ChordBound (net2.eval g) (dip g (Function.update (fun _ => 0) 2 0) net2 + 3) ∧
    dip g (Function.update (fun _ => 0) 2 3) net2 ≤ dip g (Function.update (fun _ => 0) 2 0) net2 + 3 :=
  credit_readings g (fun _ => 0) 2 3 (by norm_num) (fun b _ => g_chord b) (chord_mono (g_chord 2) (by norm_num)) net2

/-- Dropping `hl` (leaf bounds) breaks dip_sound: a leaf that dips 50 below its chord, given D = 0. -/
noncomputable def gbad : Unit → ℝ → ℝ := fun _ t => if t = 1/2 then -50 else 0
theorem dip_sound_needs_hl : ¬ ChordBound ((DNet.leaf ()).eval gbad) (dip gbad (fun _ => 0) (.leaf ())) := by
  intro h
  have := h (1/2) (by norm_num) (by norm_num)
  simp [DNet.eval, dip, gbad] at this
  norm_num at this

#print axioms w_dip_sound
#print axioms w_dip_tight
#print axioms w_dip_nonexp
#print axioms w_credit_readings
#print axioms dip_sound_needs_hl
end AuditF.Credit
