import Formal.Signoff.DivIx
/-! T273 helper f2: auditor's witnesses / counterexamples for formal A118 (Formal.Signoff.DivIx at 700651f058).
Own file; nothing here is formal's. -/
namespace AuditF.W
open Formal.Signoff.DivIx

/-! ## A. INIT decoding cross-checks (independent Boolean formulas over all 32 addresses) -/
-- uhold O5 (32'hEEEEEEEE) with I2..I4 tied 0 is exactly joined OR ack
theorem w_uhold_o5_is_or : ∀ m < 2 ^ 5, m.testBit 2 = false → m.testBit 3 = false → m.testBit 4 = false →
    (0xEEEEEEEE : ℕ).testBit m = (m.testBit 0 || m.testBit 1) := by decide
-- ... but NOT with I2..I4 free (bit m = 0b00100 = 4 ... is 0? no: E = 1110 so address 4 (I2=1 only) gives bit 4 of E..=0)
theorem w_uhold_o5_needs_ties : ¬ (∀ m < 2 ^ 5, (0xEEEEEEEE : ℕ).testBit m = (m.testBit 0 || m.testBit 1 || m.testBit 2)) := by decide
-- non-vacuity of uhold_o5_masked: both ack values occur among the addresses it quantifies over
theorem w_masked_nonvacuous : (1 < 2 ^ 5 ∧ (1:ℕ).testBit 0 = true ∧ (1:ℕ).testBit 1 = false ∧ (1:ℕ).testBit 2 = false ∧
    (1:ℕ).testBit 3 = false ∧ (1:ℕ).testBit 4 = false) ∧
    (3 < 2 ^ 5 ∧ (3:ℕ).testBit 0 = true ∧ (3:ℕ).testBit 1 = true ∧ (3:ℕ).testBit 2 = false ∧
    (3:ℕ).testBit 3 = false ∧ (3:ℕ).testBit 4 = false) := by decide
-- arbiter ustate O5 (R0, 32'hACACACAC) is the mux q ? r1 : r2 (I3 rst, I4 A0 ignored)
theorem w_r0_is_mux : ∀ m < 2 ^ 5, (0xACACACAC : ℕ).testBit m = (if m.testBit 2 then m.testBit 0 else m.testBit 1) := by decide
-- arbiter ustate O6 (q, 32'hFFF0FFB2): rst sets; A0 holds; else C(r1, ~r2) with hold
theorem w_q_next : ∀ m < 2 ^ 5, (0xFFF0FFB2 : ℕ).testBit m =
    (m.testBit 3 || (if m.testBit 4 then m.testBit 2 else
      (if m.testBit 0 && !m.testBit 1 then true else if !m.testBit 0 && m.testBit 1 then false else m.testBit 2))) := by decide
-- bd_mux joins (rst = I4 = 0): uj0 rises (state 0 -> 1) exactly when x_req & ctl_req & !s
theorem w_uj0_rise : ∀ m < 2 ^ 5, m.testBit 3 = false → m.testBit 4 = false →
    (0x0000AE08 : ℕ).testBit m = (m.testBit 0 && m.testBit 1 && !m.testBit 2) := by decide
theorem w_uj1_rise : ∀ m < 2 ^ 5, m.testBit 3 = false → m.testBit 4 = false →
    (0x0000EA80 : ℕ).testBit m = (m.testBit 0 && m.testBit 1 && m.testBit 2) := by decide
-- the join is NOT exclusive once it is up: uj0 stays 1 with s = 1 while x_req is 1 (so s must be held: rule H)
theorem w_uj0_holds_across_s : (0x0000AE08 : ℕ).testBit 0b01101 = true := by decide
-- rst (I4) = 1 forces both joins to 0 (so the mux_joins_exclusive rst=0 hypothesis is not restrictive)
theorem w_uj_rst : ∀ m < 2 ^ 5, m.testBit 4 = true → (0x0000AE08 : ℕ).testBit m = false ∧ (0x0000EA80 : ℕ).testBit m = false := by decide

/-! ## B. non-vacuity of the Q-IX2 truth-table facts (the side condition admits both output values) -/
theorem w_r0_rise_nonvacuous :
    (∃ m < 2 ^ 5, ¬ (m.testBit 0 = true ∧ m.testBit 2 = true) ∧ (0xACACACAC : ℕ).testBit m = true) ∧
    (∃ m < 2 ^ 5, ¬ (m.testBit 0 = true ∧ m.testBit 2 = true) ∧ (0xACACACAC : ℕ).testBit m = false) ∧
    (∃ m < 2 ^ 5, ¬ (m.testBit 1 = true ∧ m.testBit 2 = false) ∧ (0xACACACAC : ℕ).testBit m = true) ∧
    (∃ m < 2 ^ 5, ¬ (m.testBit 1 = true ∧ m.testBit 2 = false) ∧ (0xACACACAC : ℕ).testBit m = false) := by decide
theorem w_r0_fall_nonvacuous :
    (∃ m < 2 ^ 5, m.testBit 2 = false ∧ (0xACACACAC : ℕ).testBit m = false) ∧
    (∃ m < 2 ^ 5, m.testBit 2 = false ∧ (0xACACACAC : ℕ).testBit m = true) ∧
    (∃ m < 2 ^ 5, m.testBit 2 = true ∧ (0xACACACAC : ℕ).testBit m = false) ∧
    (∃ m < 2 ^ 5, m.testBit 2 = true ∧ (0xACACACAC : ℕ).testBit m = true) := by decide
-- without q held, R0's FALL waits for neither request either (q can move the mux)
theorem w_r0_fall_needs_q : ¬ (∀ m < 2 ^ 5, (0xACACACAC : ℕ).testBit m = false → m.testBit 1 = false) ∧
    ¬ (∀ m < 2 ^ 5, (0xACACACAC : ℕ).testBit m = false → m.testBit 0 = false) := by decide
theorem w_q_held_nonvacuous : ∃ m < 2 ^ 5, m.testBit 3 = false ∧ m.testBit 4 = true ∧ m.testBit 2 = true := by decide
theorem w_q_moves_without_A0 : ∃ m < 2 ^ 5, m.testBit 3 = false ∧ m.testBit 4 = false ∧
    (0xFFF0FFB2 : ℕ).testBit m ≠ m.testBit 2 := by decide
theorem w_joins_nonvacuous : (∃ m < 32, m.testBit 3 = false ∧ m.testBit 4 = false ∧ (0x0000AE08 : ℕ).testBit m = true) ∧
    (∃ m < 32, m.testBit 3 = false ∧ m.testBit 4 = false ∧ (0x0000EA80 : ℕ).testBit m = true) := by decide
-- the OR: without "the other join low" its rise waits for neither join
theorem w_or_needs_side : ¬ (∀ m < 4, (0xE : ℕ).testBit m = true → m.testBit 0 = true) := by decide

/-! ## C. o5_holds / uhold_arc_dead: a witness meeting every hypothesis, the window sharp, and hrace not droppable -/
def jW : ℤ → Bool := fun s => decide (0 ≤ s ∧ s < 500)
def aW : ℤ → Bool := fun s => decide (400 ≤ s ∧ s < 5000)
def oW : ℤ → Bool := fun t => (jW (t - 50) || aW (t - 60))
theorem w_o5_holds : ∀ t, (0:ℤ) + 50 ≤ t → t < 5000 + 60 → oW t = true :=
  o5_holds jW aW oW 50 60 0 500 400 5000 (fun _ => rfl)
    (by intro s h1 h2; simp only [jW, decide_eq_true_eq]; exact ⟨h1, h2⟩)
    (by intro s h1 h2; simp only [aW, decide_eq_true_eq]; exact ⟨h1, h2⟩) (by norm_num)
theorem w_arc_dead : Const oW 50 5060 :=
  uhold_arc_dead jW aW oW 50 60 0 500 400 5000 (fun _ => rfl)
    (by intro s h1 h2; simp only [jW, decide_eq_true_eq]; exact ⟨h1, h2⟩)
    (by intro s h1 h2; simp only [aW, decide_eq_true_eq]; exact ⟨h1, h2⟩) (by norm_num)
-- in the witness the ack really rises inside the window, joined really falls inside it, both branches are used,
-- and the window's end is sharp (O5 is 0 at Taf + d1)
theorem w_o5_witness_meaningful : aW 399 = false ∧ aW 400 = true ∧ (50:ℤ) ≤ 400 + 60 ∧ jW 499 = true ∧ jW 500 = false ∧
    oW 540 = true ∧ oW 3000 = true ∧ oW 5060 = false ∧ oW 49 = false := by decide
-- hrace cannot be dropped: the statement of o5_holds without it is false (ack at the pin at 600, joined gone at 500)
theorem w_o5_needs_race : ¬ (∀ (joined ack o5 : ℤ → Bool) (d0 d1 Tj Tjf Ta Taf : ℤ),
    (∀ t, o5 t = (joined (t - d0) || ack (t - d1))) → (∀ s, Tj ≤ s → s < Tjf → joined s = true) →
    (∀ s, Ta ≤ s → s < Taf → ack s = true) → ∀ t, Tj + d0 ≤ t → t < Taf + d1 → o5 t = true) := by
  intro h
  have := h jW (fun s => decide (600 ≤ s ∧ s < 5000)) (fun t => (jW (t - 50) || decide (600 ≤ t - 60 ∧ t - 60 < 5000)))
    50 60 0 500 600 5000 (fun _ => rfl)
    (by intro s h1 h2; simp only [jW, decide_eq_true_eq]; exact ⟨h1, h2⟩)
    (by intro s h1 h2; simp only [decide_eq_true_eq]; exact ⟨h1, h2⟩) 560 (by norm_num) (by norm_num)
  revert this; decide

/-! ## D. race_of_shared_pin: FOR-RESEARCH's measured worst case satisfies it; hskew not droppable -/
-- worst case of the quoted ranges: d1 = 70 (max), d6 = 61, L = 2190, d0 = 64 (mins): 70 <= 2315
theorem w_race_measured (Ta Tjf : ℤ) (hloop : Ta + 61 + 2190 ≤ Tjf) : Ta + 70 ≤ Tjf + 64 :=
  race_of_shared_pin Ta Tjf 64 70 61 2190 hloop (by norm_num)
theorem w_race_needs_skew : ¬ (∀ Ta Tjf d0 d1 d6 L : ℤ, Ta + d6 + L ≤ Tjf → Ta + d1 ≤ Tjf + d0) := by
  intro h; have := h 0 0 0 1 0 0 (by norm_num); omega

/-! ## E. settle_walk: (1) a dead arc never lowers a label below (its source's transition + delay); (2) so the
uhold ack -> O5 arc, whose source (the ack = the launch) rises inside the window, cannot be dropped through `hdead`;
(3) the cut IS derivable, by making O5 a source whose constancy uhold_arc_dead gives, under two extra conditions -/
theorem w_const_blocks (x : ℤ → Bool) (A E T : ℤ) (hT : T < E) (hchg : x (T - 1) ≠ x T) (hc : Const x A E) :
    T ≤ A := by
  by_contra h
  exact hchg (hc _ _ (by omega) (by omega) (by omega) hT)

/-- Under ALL of settle_walk's hypotheses: if an in-arc (a, d) of node o has a source that changes at Ta inside the
window (Ta < E), then D o >= Ta + d, whether the arc is declared live or dead. -/
theorem w_dead_arc_no_gain (N : ℕ) (ins : Fin N → List (Fin N × ℤ)) (src : Fin N → Prop)
    (live : Fin N → Fin N × ℤ → Prop) (x : Fin N → ℤ → Bool) (D : Fin N → ℤ) (E : ℤ)
    (htopo : ∀ n p, p ∈ ins n → p.1.val < n.val) (hdnn : ∀ n p, p ∈ ins n → 0 ≤ p.2)
    (hsrc : ∀ n, src n → Const (x n) (D n) E)
    (hdep : ∀ n, ¬ src n → ∀ t t', (∀ p ∈ ins n, x p.1 (t - p.2) = x p.1 (t' - p.2)) → x n t = x n t')
    (hlive : ∀ n p, p ∈ ins n → live n p → D p.1 + p.2 ≤ D n)
    (hdead : ∀ n p, p ∈ ins n → ¬ live n p → Const (x p.1) (D n - p.2) E)
    (o a : Fin N) (d Ta : ℤ) (harc : (a, d) ∈ ins o) (hTa : Ta < E) (hchg : x a (Ta - 1) ≠ x a Ta) :
    Ta + d ≤ D o := by
  by_cases hl : live o (a, d)
  · have h1 := hlive o (a, d) harc hl
    have h2 := w_const_blocks (x a) (D a) E Ta hTa hchg
      (settle_walk N ins src live x D E htopo hdnn hsrc hdep hlive hdead a)
    simp only at h1; omega
  · have h2 := w_const_blocks (x a) (D o - d) E Ta hTa hchg (hdead o (a, d) harc hl)
    omega

theorem w_const_mono (x : ℤ → Bool) (a b a' b' : ℤ) (h : Const x a b) (ha : a ≤ a') (hb : b' ≤ b) :
    Const x a' b' := by
  intro s s' h1 h2 h3 h4; exact h s s' (by omega) (by omega) (by omega) (by omega)

/-- The correct composition: O5 discharged as a SOURCE (no in-arcs in the walk graph) by uhold_arc_dead, needing
Tj + d0 <= D(O5) and the window end E <= Taf + d1 (the ack's fall has not reached O5 before the window closes). -/
theorem w_masked_src (joined ack o5 : ℤ → Bool) (d0 d1 Tj Tjf Ta Taf DO E : ℤ)
    (hfol : ∀ t, o5 t = (joined (t - d0) || ack (t - d1)))
    (hj : ∀ s, Tj ≤ s → s < Tjf → joined s = true) (ha : ∀ s, Ta ≤ s → s < Taf → ack s = true)
    (hrace : Ta + d1 ≤ Tjf + d0) (hD : Tj + d0 ≤ DO) (hE : E ≤ Taf + d1) : Const o5 DO E :=
  w_const_mono o5 _ _ _ _ (uhold_arc_dead joined ack o5 d0 d1 Tj Tjf Ta Taf hfol hj ha hrace) hD hE

-- a concrete settle_walk instance with the cut taken that way: 0 = ack (launch, rises at 0), 1 = O5 (source, label
-- 50 < 0 + d1 = 60), 2 = a tap reading O5 30 ps later; window [., 5000). All hypotheses discharged; tap settled at 80.
def cIns : Fin 3 → List (Fin 3 × ℤ)
  | 2 => [(1, 30)]
  | _ => []
def cJ : ℤ → Bool := fun s => decide (-1000 ≤ s ∧ s < 500)
def cA : ℤ → Bool := fun s => decide (0 ≤ s ∧ s < 5000)
def cO : ℤ → Bool := fun t => (cJ (t - 50) || cA (t - 60))
def cX : Fin 3 → ℤ → Bool
  | 0 => cA
  | 1 => cO
  | 2 => fun t => cO (t - 30)
def cD : Fin 3 → ℤ
  | 0 => 0
  | 1 => 50
  | 2 => 80
theorem w_settle_cut_instance : Const (cX 2) 80 5000 := by
  have := settle_walk 3 cIns (fun n => n = 0 ∨ n = 1) (fun _ _ => True) cX cD 5000
    (by intro n p hp; fin_cases n <;> simp [cIns] at hp ⊢; subst hp; decide)
    (by intro n p hp; fin_cases n <;> simp [cIns] at hp ⊢; subst hp; decide)
    (by
      intro n hn
      rcases hn with rfl | rfl
      · intro s s' h1 h2 h3 h4
        show cA s = cA s'
        have e1 : cD 0 = 0 := rfl
        rw [e1] at h1 h3
        simp only [cA]
        rw [decide_eq_true (show 0 ≤ s ∧ s < 5000 from ⟨h1, h2⟩), decide_eq_true (show 0 ≤ s' ∧ s' < 5000 from ⟨h3, h4⟩)]
      · exact w_masked_src cJ cA cO 50 60 (-1000) 500 0 5000 50 5000 (fun _ => rfl)
          (by intro s h1 h2; simp only [cJ, decide_eq_true_eq]; exact ⟨h1, h2⟩)
          (by intro s h1 h2; simp only [cA, decide_eq_true_eq]; exact ⟨h1, h2⟩) (by norm_num) (by norm_num) (by norm_num))
    (by
      intro n hn t t' h
      fin_cases n
      · exact absurd (Or.inl rfl) hn
      · exact absurd (Or.inr rfl) hn
      · simp only [cIns] at h; exact h (1, 30) (List.mem_singleton_self _))
    (by intro n p hp _; fin_cases n <;> simp [cIns] at hp ⊢; subst hp; decide)
    (by intro n p hp hl; exact absurd trivial hl)
    2
  simpa [cD] using this
-- with the ack arc kept (live) instead, settle_walk would need D(O5) >= 0 + 60, tap >= 90: the cut saves 10 ps here.
-- Counter-check of (2) on this same instance: O5 is NOT constant on [50 - 60 .. ) as an input reading the ack would need:
theorem w_ack_not_const : ¬ Const cA (50 - 60) 5000 := by
  intro h; have := h (-1) 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num); revert this; decide


/-- Nor can the ack arc simply be removed from O5's inputs: settle_walk's hdep (global in t, t') then demands O5 be a
function of joined alone, false for the uhold OR (here joined = 0 at both times and the ack differs). -/
theorem w_cannot_drop_from_ins : ¬ (∀ t t' : ℤ, jW (t - 50) = jW (t' - 50) → oW t = oW t') := by
  intro h; have := h 5100 1000 (by decide); revert this; decide
/-- Corollary of w_dead_arc_no_gain for the uhold node: with the ack's rise at Ta inside the window, settle_walk's
hypotheses force D(O5) >= Ta + d1 (the uncut label) whether the ack arc is live or dead; via joined's arc and hrace
the same bound follows from joined's fall at Tjf. -/
theorem w_uhold_label_no_gain (N : ℕ) (ins : Fin N → List (Fin N × ℤ)) (src : Fin N → Prop)
    (live : Fin N → Fin N × ℤ → Prop) (x : Fin N → ℤ → Bool) (D : Fin N → ℤ) (E : ℤ)
    (htopo : ∀ n p, p ∈ ins n → p.1.val < n.val) (hdnn : ∀ n p, p ∈ ins n → 0 ≤ p.2)
    (hsrc : ∀ n, src n → Const (x n) (D n) E)
    (hdep : ∀ n, ¬ src n → ∀ t t', (∀ p ∈ ins n, x p.1 (t - p.2) = x p.1 (t' - p.2)) → x n t = x n t')
    (hlive : ∀ n p, p ∈ ins n → live n p → D p.1 + p.2 ≤ D n)
    (hdead : ∀ n p, p ∈ ins n → ¬ live n p → Const (x p.1) (D n - p.2) E)
    (o j a : Fin N) (d0 d1 Ta Tjf : ℤ) (hj : (j, d0) ∈ ins o) (hTj : Tjf < E)
    (hchg : x j (Tjf - 1) ≠ x j Tjf) (hrace : Ta + d1 ≤ Tjf + d0) : Ta + d1 ≤ D o := by
  have := w_dead_arc_no_gain N ins src live x D E htopo hdnn hsrc hdep hlive hdead o j d0 Tjf hj hTj hchg
  omega

/-! ## F. settle_walk's hdead is needed (without it the conclusion fails) -/
-- 0 = launch (rises at 0), 1 = a buffer reading 0 with delay 60, arc declared not live, label 0
theorem w_settle_needs_hdead :
    let x : Fin 2 → ℤ → Bool := fun n => if n = 0 then cA else fun t => cA (t - 60)
    (∀ n : Fin 2, n ≠ 0 → ∀ t t', x 0 (t - 60) = x 0 (t' - 60) → x n t = x n t') ∧ ¬ Const (x 1) 0 5000 := by
  intro x
  refine ⟨?_, ?_⟩
  · intro n hn t t' h; fin_cases n
    · exact absurd rfl hn
    · simpa [x] using h
  · intro h; have := h 59 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num); revert this; simp [x, cA]

/-! ## G. or_argmin_misses: the other OR input (node 3 = b) is NOT reached by the restricted walk, so "certify every
reached input" (mode C) certifies only a here, the same as argmin-only and mode B; the 150 ps path exists only through
the skipped node, i.e. it is excluded (or not) by A116's premise (d), not by mode C. -/
theorem w_or_b_unreached : bf 5 orArc (fun v => v ≠ 2) 0 4 3 = none ∧ bf 5 orArc (fun v => v ≠ 2) 0 4 1 = some 300 ∧
    bf 5 orArc (fun _ => true) 0 4 3 = some 100 := by decide

/-! ## H. stays_comb_side: a witness (OR, other input held low, entered input rises at 100, pins 10 ps) -/
def sX : Fin 2 → ℤ → Bool
  | 0 => fun s => decide (100 ≤ s)
  | 1 => fun _ => false
theorem w_stays_side : ∀ t, (0:ℤ) ≤ t → t < 100 + 10 →
    (fun t => (sX 0 (t - 10) || sX 1 (t - 10))) t = false :=
  stays_comb_side (k := 2) (fun v => v 0 || v 1) (fun _ => 10) sX (fun t => (sX 0 (t - 10) || sX 1 (t - 10)))
    (fun v => v 1 = false) 0 true false 0 100
    (by decide)
    (by intro t _ _; rfl)
    (by intro s _ h2; simp only [sX]; simpa using h2)
    (by intro t _; rfl)
theorem w_stays_side_sharp : (fun t => (sX 0 (t - 10) || sX 1 (t - 10))) 110 = true := by decide

end AuditF.W
