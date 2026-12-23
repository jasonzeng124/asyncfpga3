import Formal.Signoff.Ix
/-! Auditor's witnesses for Ix.lean (T272 helper f). -/
namespace AuditF.Ix
open Formal.Signoff.Ix

/-! ## chain_bound on a concrete 3-node table: arcs 0 -> 1 (5 ps), 1 -> 2 (7 ps), 0 -> 2 (20 ps); labels = the
shortest walk from 0; a real chain 0 @ 0, 1 @ 6, 2 @ 20. -/
def arc3 : Fin 3 → Fin 3 → Option ℤ
  | 0, 1 => some 5
  | 1, 2 => some 7
  | 0, 2 => some 20
  | _, _ => none
def L3 : Fin 3 → WithTop ℤ := fun v => ((![0, 5, 12] : Fin 3 → ℤ) v : WithTop ℤ)

theorem relaxed3 : Relaxed arc3 (fun _ => True) L3 := by
  intro p n w h _
  fin_cases p <;> fin_cases n <;> simp [arc3] at h <;> subst h <;> simp [L3] <;> norm_cast

theorem w_chain_bound : L3 2 ≤ L3 0 + ((20 - 0 : ℤ) : WithTop ℤ) := by
  have := chain_bound arc3 (fun _ => True) L3 relaxed3 (0, 0) [(1, 6), (2, 20)]
    ⟨⟨5, rfl, by norm_num⟩, trivial, ⟨7, rfl, by norm_num⟩, trivial, trivial⟩
  simpa [lastOf] using this

/-! ## Dropping `ok n` from Chain breaks chain_bound: the fallback graph (u = 0, x = 1 skipped, a = 2, w = 3).
The restricted labelling (relaxed only into ok nodes) puts w at 6000, x at top; the real chain 0 -> 1 -> 3 takes
0, 100, 200. A Chain WITHOUT the ok condition would conclude 6000 <= 200. -/
def arcF : Fin 4 → Fin 4 → Option ℤ
  | 0, 1 => some 100
  | 1, 3 => some 100
  | 0, 2 => some 3000
  | 2, 3 => some 3000
  | _, _ => none
def okF : Fin 4 → Prop := fun v => v ≠ 1
def LF : Fin 4 → WithTop ℤ := fun v => if v = 0 then (0 : ℤ) else if v = 1 then ⊤ else if v = 2 then (3000 : ℤ) else (6000 : ℤ)

theorem relaxedF : Relaxed arcF okF LF := by
  intro p n w h hok
  fin_cases p <;> fin_cases n <;> simp [arcF] at h <;> subst h <;> simp [LF, okF] at hok ⊢ <;> norm_cast

/-- the same Chain without the `ok` conjunct -/
def ChainNoOk {α : Type*} (arc : α → α → Option ℤ) : α × ℤ → List (α × ℤ) → Prop
  | _, [] => True
  | (a, ta), (n, tn) :: rest => (∃ w, arc a n = some w ∧ ta + w ≤ tn) ∧ ChainNoOk arc (n, tn) rest

theorem chain_bound_needs_ok :
    ChainNoOk arcF (0, 0) [(1, 100), (3, 200)] ∧
    ¬ (LF (lastOf ((0 : Fin 4), (0 : ℤ)) [(1, 100), (3, 200)]).1 ≤
        LF ((0 : Fin 4), (0 : ℤ)).1 + ((((lastOf ((0 : Fin 4), (0 : ℤ)) [(1, 100), (3, 200)]).2 - 0 : ℤ)) : WithTop ℤ)) := by
  refine ⟨⟨⟨100, rfl, by norm_num⟩, ⟨100, rfl, by norm_num⟩, trivial⟩, ?_⟩
  simp [lastOf, LF]
  norm_cast

/-! ## stays_state on bd_c2 (16'h00E8; I0 a, I1 b, I2 q, I3 rst), every pin delay 1 ps: b high throughout, a rises
at 10, the output rises at 11. The theorem (with c2_waits' rise-needs-a, via needs_fn) gives: the output stays low
until 10 + d_a = 11. A non-trivial instance: the output does rise right after that. -/
def xa : Fin 4 → ℤ → Bool := fun j s =>
  if j = 0 then decide (10 ≤ s) else if j = 1 then true else if j = 2 then decide (11 ≤ s) else false
def outc : ℤ → Bool := fun t => decide (11 ≤ t)

theorem c2_follow : ∀ t, (0 : ℤ) ≤ t → outc t = lut 4 0x00E8 (fun j => xa j (t - (fun _ => (1 : ℤ)) j)) := by
  intro t _
  simp only [outc, xa, lut, idx]
  have e1 : (10 ≤ t - 1) ↔ 11 ≤ t := by omega
  have e2 : (11 ≤ t - 1) ↔ 12 ≤ t := by omega
  by_cases h1 : 11 ≤ t
  · by_cases h2 : 12 ≤ t
    · simp [h1, h2, e1, e2]; decide
    · simp [h1, h2, e1, e2]; decide
  · have h2 : ¬ 12 ≤ t := by omega
    simp [h1, h2, e1, e2]; decide

theorem w_stays_state : ∀ t, (0 : ℤ) - 1 ≤ t → t < 10 + 1 → outc t = false :=
  stays_state (lut 4 0x00E8) (fun _ => 1) xa outc (fx [(2, false), (3, false)]) 2 0 true false 0 10
    (fun v hv hf => needs_fn c2_waits.1 v hv hf) rfl le_rfl (fun s => by simp [xa, outc])
    (by intro j e hj he s
        fin_cases j <;> simp [fx] at he hj ⊢ <;> subst he <;> simp [xa])
    (by intro t h1 h2; simp [outc]; omega)
    (by intro s _ h2; simp [xa]; omega)
    c2_follow

-- and the conclusion is not vacuous: the output is low at 10 and high at 11
theorem w_stays_state_sharp : outc 10 = false ∧ outc 11 = true := by decide

/-! ## stays_comb on a LUT1 buffer (2'h2), delay 3: input rises at 5, output follows at 8. -/
theorem w_stays_comb : ∀ t, (0 : ℤ) ≤ t → t < 5 + 3 →
    (fun t => decide (8 ≤ t)) t = false :=
  stays_comb (k := 1) (lut 1 0x2) (fun _ => 3) (fun _ s => decide (5 ≤ s)) (fun t => decide (8 ≤ t)) (fx []) 0 true false 0 5
    (fun v hv hf => needs_fn delay_waits.1 v hv hf)
    (by intro j e he; simp [fx] at he)
    (by intro s _ h2; simp; omega)
    (by intro t _; simp only [lut, idx]; by_cases h : 8 ≤ t <;> simp [h, show (5 ≤ t - 3) ↔ 8 ≤ t by omega] <;> decide)

/-! ## ignored_pin on a 2-pin function that reads only pin 1 (K = 0 ignored). -/
theorem w_ignored_pin (x x' : Fin 2 → ℤ → Bool) (hs : ∀ j, j ≠ 0 → x j = x' j) (t : ℤ) :
    (fun v : Fin 2 → Bool => v 1) (fun j => x j (t - 1)) = (fun v : Fin 2 → Bool => v 1) (fun j => x' j (t - 1)) :=
  ignored_pin (fun v : Fin 2 → Bool => v 1) (fun _ => 1) x x' 0
    (by intro v e; simp) hs t

#print axioms AuditF.Ix.w_chain_bound
#print axioms AuditF.Ix.chain_bound_needs_ok
#print axioms AuditF.Ix.w_stays_state
#print axioms AuditF.Ix.w_stays_state_sharp
#print axioms AuditF.Ix.w_stays_comb
#print axioms AuditF.Ix.w_ignored_pin
end AuditF.Ix
