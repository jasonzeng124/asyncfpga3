import Formal.Signoff.DivIx

/-!
# A119 (research, 2026-12-23 17:38Z, after audit T273 F2 graded A118): the divider's ack cut composed correctly
# (Q-DIV1c), its conditions in per-route terms (Q-DIV1d), the cut for Ix (D12), and an OR input that IS reached
# (Q-IX2b)

Plain-language statements (everything else is proof). Times are integers (ps). Cell model: the SDF IOPATH one of
`Formal.Signoff.DivIx` (a cell's output at t is its function of each pin's value d_pin earlier; one delay per arc).

Audit's D8 is right: A118's `settle_walk` calls an arc dead only if its SOURCE is constant, and the ack (the source of
the cut arc) rises inside the window, so `settle_walk` + `uhold_arc_dead` do not compose. What `uhold_arc_dead` gives
is that the SINK (uhold's O5) is constant. The repair below makes O5 a node whose constancy is SUPPLIED, as audit's
`w_masked_src` does, but with a window end per node instead of one window end for all nodes. The per-node end is
what makes rule H at u the condition: with one end E for every node, O5 itself must stay constant until E, i.e. the
ack's fall would have to reach O5 after u's latch has closed, which no rule checks; with an end per node, only the D
pins must stay constant until the close, and that is rule H's zeroing path (ack fall -> O5 -> tap chain -> D).

1. `settle_window`: in a topological network, nodes whose constancy is supplied ("fixed": sources, masked nodes)
   need no arc into them; every other node is constant over [D n, F n) if D is relaxed along its arcs
   (D m + d <= D n: a longest walk) and F along its arcs (F n <= F m + d: a shortest walk).
2. `settle_cut`: the same with uhold's O5 as the masked node, its constancy discharged by `uhold_arc_dead`. Needed:
   O5's label is at least joined's rise at O5 (D(O5) >= Tj + d0: the divider's own rule A walk), its window ends no
   later than the ack's fall at O5 (F(O5) <= Taf + d1: the start of rule H's zeroing path), and the race
   Ta + d1 <= Tjf + d0. NO arc into O5 (neither the ack's nor joined's) needs a label. `cut_instance` discharges every
   hypothesis on a 5-node network (joined, ack, O5, a tap, a D pin); `cut_window_sharp` shows the D pin's window ends
   exactly at its F (so the rule H number is the exact condition); `uniform_window_short` shows O5 itself is NOT
   constant up to the D pin's close, so the one-window form (`w_masked_src`) cannot certify this instance.
3. `latch_holds`: a transparent-high latch (Q follows D while G is 1, holds while G is 0). If D is constant from
   (the opening at G + dG - dD) to (the closing at G + dG - dD), Q is constant from the opening + dG until the next
   opening + dG.
4. `cut_q_label`: 2 and 3 composed. The label the cut walk gives u's Q (through u's enable, To + dG) is a settling
   time valid until u's next opening, provided rule A at u places the D pins' settling before the opening
   (D p <= To + dG - dD: no time borrowing at u) and rule H at u places their next change after the closing
   (F p >= Tc + dG - dD). This is what every row whose data walk from u's C node passes u's latch needs: A', A'm,
   A'j, E, and Ix's data leg u -> u's latch -> w's D.
Q-IX2b (audit D20: in `or_argmin_misses` the other OR input is not reached, so it is A116's premise-(d) case, not
mode C).
5. `or_reached_misses`: 6 nodes. The restricted walk reaches the OR through input a (400, a waiting chain) AND reaches
   input b (500) through a step that does not wait (b is OR-like: it rises with its other input, which comes through
   the skipped controller x). The waiting-arc walk reaches a (300) but not b. So argmin-only certifies 400, mode C
   fails closed at b, and the loose walk gives 150. `or_reached_trace`: a pin-delay trace of the handshake that
   selects b: u rises at 0, the OR rises at 150.
6. `or_modeC_sound`: if every input of the OR stays 0 until its own certified label, the OR stays 0 until the least
   label plus its arc. With the OR's truth table alone (no select fact needed for the bound).
NOT covered: which structures bdc emits (code read); that the conditions hold on a route (research's checks, listed
in FOR-RESEARCH A119); the race and NG on silicon; one delay per arc (rise and fall values not separated: take the
pessimistic one of the two, below); the latch's own setup / hold beyond its two pin delays.
-/

namespace Formal.Signoff.DivCut

open Formal.Signoff.DivIx

theorem const_mono (x : ℤ → Bool) (a b a' b' : ℤ) (h : Const x a b) (ha : a ≤ a') (hb : b' ≤ b) :
    Const x a' b' := by
  intro s s' h1 h2 h3 h4
  exact h s s' (by omega) (by omega) (by omega) (by omega)

/-! ## 1. Settling with a window per node; fixed nodes need no arc into them -/

/-- Node n reads only nodes before it (`htopo`). A fixed node (a source, or a node masked over its window) is
constant over [D n, F n) by hypothesis. Every other node is a function of its inputs d earlier (`hdep`, the pin-delay
model), and D, F are relaxed along its arcs: D m + d <= D n (a longest walk), F n <= F m + d (a shortest walk). Then
every node is constant over [D n, F n). No delay sign is needed. -/
theorem settle_window (N : ℕ) (ins : Fin N → List (Fin N × ℤ)) (fixed : Fin N → Prop)
    (x : Fin N → ℤ → Bool) (D F : Fin N → ℤ)
    (htopo : ∀ n p, p ∈ ins n → p.1.val < n.val)
    (hfix : ∀ n, fixed n → Const (x n) (D n) (F n))
    (hdep : ∀ n, ¬ fixed n → ∀ t t', (∀ p ∈ ins n, x p.1 (t - p.2) = x p.1 (t' - p.2)) → x n t = x n t')
    (hD : ∀ n p, ¬ fixed n → p ∈ ins n → D p.1 + p.2 ≤ D n)
    (hF : ∀ n p, ¬ fixed n → p ∈ ins n → F n ≤ F p.1 + p.2) :
    ∀ n, Const (x n) (D n) (F n) := by
  intro n
  induction' h : n.val using Nat.strong_induction_on with k ih generalizing n
  by_cases hs : fixed n
  · exact hfix n hs
  intro s s' h1 h2 h3 h4
  apply hdep n hs
  intro p hp
  have hlt := htopo n p hp
  have hc := ih p.1.val (by omega) p.1 rfl
  have hd := hD n p hs hp
  have hf := hF n p hs hp
  exact hc _ _ (by omega) (by omega) (by omega) (by omega)

/-! ## 2. The cut: uhold's O5 as the masked node -/

/-- Node m is uhold's O5: at t it is joined (t - d0) OR ack (t - d1) (`hfol`, the LUT6_2's O5 half with the tie-offs,
`uhold_o5_masked`). It is constant over [Tj + d0, Taf + d1) under the race (`uhold_arc_dead`), so it is a fixed node:
no arc into it needs a label. Its label must be at least joined's rise at O5 (`hDm`) and its window must end no later
than the ack's fall at O5 (`hFm`). Every other non-source node is relaxed as in `settle_window`. -/
theorem settle_cut (N : ℕ) (ins : Fin N → List (Fin N × ℤ)) (src : Fin N → Prop) (m : Fin N)
    (x : Fin N → ℤ → Bool) (D F : Fin N → ℤ) (joined ack : ℤ → Bool) (d0 d1 Tj Tjf Ta Taf : ℤ)
    (htopo : ∀ n p, p ∈ ins n → p.1.val < n.val)
    (hsrc : ∀ n, src n → Const (x n) (D n) (F n))
    (hdep : ∀ n, ¬ src n → n ≠ m → ∀ t t', (∀ p ∈ ins n, x p.1 (t - p.2) = x p.1 (t' - p.2)) → x n t = x n t')
    (hD : ∀ n p, ¬ src n → n ≠ m → p ∈ ins n → D p.1 + p.2 ≤ D n)
    (hF : ∀ n p, ¬ src n → n ≠ m → p ∈ ins n → F n ≤ F p.1 + p.2)
    (hfol : ∀ t, x m t = (joined (t - d0) || ack (t - d1)))
    (hj : ∀ s, Tj ≤ s → s < Tjf → joined s = true)
    (ha : ∀ s, Ta ≤ s → s < Taf → ack s = true)
    (hrace : Ta + d1 ≤ Tjf + d0) (hDm : Tj + d0 ≤ D m) (hFm : F m ≤ Taf + d1) :
    ∀ n, Const (x n) (D n) (F n) := by
  refine settle_window N ins (fun n => src n ∨ n = m) x D F htopo ?_ ?_ ?_ ?_
  · intro n hn
    rcases hn with hs | rfl
    · exact hsrc n hs
    · exact const_mono _ _ _ _ _ (uhold_arc_dead joined ack (x n) d0 d1 Tj Tjf Ta Taf hfol hj ha hrace) hDm hFm
  · intro n hn
    exact hdep n (fun h => hn (Or.inl h)) (fun h => hn (Or.inr h))
  · intro n p hn hp
    exact hD n p (fun h => hn (Or.inl h)) (fun h => hn (Or.inr h)) hp
  · intro n p hn hp
    exact hF n p (fun h => hn (Or.inl h)) (fun h => hn (Or.inr h)) hp

/-! ### An instance: every hypothesis discharged, the gain, and why the window must be per node

0 = joined (rises at -1000, falls at 500: rule A's launch is before u's C node), 1 = the ack (rises at 0 = the walk's
launch, falls at 5000), 2 = O5 (masked; its arcs from joined, 50, and the ack, 60, are in the graph but impose
nothing), 3 = a tap (30 after O5), 4 = a D pin of u's latch (20 after the tap). D: rule A's longest walk from joined
(-1000, ., -950, -920, -900). F: rule H's shortest walk from the ack's fall (., ., 5060, 5090, 5110). u's latch closes
at 5100, so rule H's margin is +10. The uncut walk would label the D pin 0 + 60 + 30 + 20 = 110 after the launch. -/
def cIns : Fin 5 → List (Fin 5 × ℤ)
  | 2 => [(0, 50), (1, 60)]
  | 3 => [(2, 30)]
  | 4 => [(3, 20)]
  | _ => []

def cJ : ℤ → Bool := fun s => decide (-1000 ≤ s ∧ s < 500)
def cA : ℤ → Bool := fun s => decide (0 ≤ s ∧ s < 5000)
def cO : ℤ → Bool := fun t => (cJ (t - 50) || cA (t - 60))
def cT : ℤ → Bool := fun t => cO (t - 30)
def cP : ℤ → Bool := fun t => cT (t - 20)

def cX : Fin 5 → ℤ → Bool
  | 0 => cJ
  | 1 => cA
  | 2 => cO
  | 3 => cT
  | 4 => cP

def cD : Fin 5 → ℤ
  | 0 => -1000
  | 1 => 0
  | 2 => -950
  | 3 => -920
  | 4 => -900

def cF : Fin 5 → ℤ
  | 0 => 500
  | 1 => 5000
  | 2 => 5060
  | 3 => 5090
  | 4 => 5110

abbrev cSrc : Fin 5 → Prop := fun n => n = 0 ∨ n = 1

theorem c_htopo : ∀ n p, p ∈ cIns n → p.1.val < n.val := by
  intro n p hp
  fin_cases n <;> simp [cIns] at hp ⊢ <;> rcases hp with rfl | rfl <;> decide

theorem c_hsrc : ∀ n, cSrc n → Const (cX n) (cD n) (cF n) := by
  intro n hn
  rcases hn with rfl | rfl
  · intro s s' h1 h2 h3 h4
    show cJ s = cJ s'
    have e1 : cD 0 = -1000 := rfl
    have e2 : cF 0 = 500 := rfl
    rw [e1] at h1 h3
    rw [e2] at h2 h4
    simp only [cJ]
    rw [decide_eq_true (show -1000 ≤ s ∧ s < 500 from ⟨h1, h2⟩),
      decide_eq_true (show -1000 ≤ s' ∧ s' < 500 from ⟨h3, h4⟩)]
  · intro s s' h1 h2 h3 h4
    show cA s = cA s'
    have e1 : cD 1 = 0 := rfl
    have e2 : cF 1 = 5000 := rfl
    rw [e1] at h1 h3
    rw [e2] at h2 h4
    simp only [cA]
    rw [decide_eq_true (show 0 ≤ s ∧ s < 5000 from ⟨h1, h2⟩),
      decide_eq_true (show 0 ≤ s' ∧ s' < 5000 from ⟨h3, h4⟩)]

theorem c_hdep : ∀ n, ¬ cSrc n → n ≠ 2 → ∀ t t',
    (∀ p ∈ cIns n, cX p.1 (t - p.2) = cX p.1 (t' - p.2)) → cX n t = cX n t' := by
  intro n hs hm t t' h
  fin_cases n
  · exact absurd (Or.inl rfl) hs
  · exact absurd (Or.inr rfl) hs
  · exact absurd rfl hm
  · exact h (2, 30) (by simp [cIns])
  · exact h (3, 20) (by simp [cIns])

theorem c_hD : ∀ n p, ¬ cSrc n → n ≠ 2 → p ∈ cIns n → cD p.1 + p.2 ≤ cD n := by
  intro n p hs hm hp
  fin_cases n
  · exact absurd (Or.inl rfl) hs
  · exact absurd (Or.inr rfl) hs
  · exact absurd rfl hm
  · simp [cIns] at hp; subst hp; decide
  · simp [cIns] at hp; subst hp; decide

theorem c_hF : ∀ n p, ¬ cSrc n → n ≠ 2 → p ∈ cIns n → cF n ≤ cF p.1 + p.2 := by
  intro n p hs hm hp
  fin_cases n
  · exact absurd (Or.inl rfl) hs
  · exact absurd (Or.inr rfl) hs
  · exact absurd rfl hm
  · simp [cIns] at hp; subst hp; decide
  · simp [cIns] at hp; subst hp; decide

theorem c_hj : ∀ s, -1000 ≤ s → s < 500 → cJ s = true := by
  intro s h1 h2
  simp only [cJ, decide_eq_true_eq]
  exact ⟨h1, h2⟩

theorem c_ha : ∀ s, 0 ≤ s → s < 5000 → cA s = true := by
  intro s h1 h2
  simp only [cA, decide_eq_true_eq]
  exact ⟨h1, h2⟩

theorem cut_instance : ∀ n, Const (cX n) (cD n) (cF n) :=
  settle_cut 5 cIns cSrc 2 cX cD cF cJ cA 50 60 (-1000) 500 0 5000 c_htopo c_hsrc c_hdep c_hD c_hF
    (fun _ => rfl) c_hj c_ha (by norm_num) (by decide) (by decide)

/-- The D pin is constant from rule A's -900 up to u's latch closing at 5100 (the launch at 0 changes nothing). -/
theorem cut_pin_holds : Const cP (-900) 5100 :=
  const_mono _ _ _ _ _ (cut_instance 4) (le_refl _) (by decide)

/-- The D pin's window ends exactly at F = 5110: it changes there (rule H's zeroing path). A close later than F,
i.e. rule H below 0, lets the D pin move while the latch is open. -/
theorem cut_window_sharp : cP 5109 = true ∧ cP 5110 = false := by
  decide

/-- O5 itself falls at 5060 (the ack's fall), before the close at 5100. So one window end for every node (audit's
`w_masked_src`, whose hE needs E <= Taf + d1 = 5060) cannot reach the close here; the per-node window does. -/
theorem uniform_window_short : ¬ Const cO (-950) 5100 := by
  intro h
  have := h 5059 5060 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  revert this
  decide

/-! ## 3. The latch, and the cut walk's label for u's Q -/

/-- A transparent-high latch in the pin-delay model: Q at t is D (t - dD) while G (t - dG) is 1, and holds its value
otherwise. G is 1 over [To, Tc) and 0 over [Tc, Tn) (Tn: the next opening). If D is constant over
[To + dG - dD, Tc + dG - dD), Q is constant over [To + dG, Tn + dG). -/
theorem latch_holds (G Dp Q : ℤ → Bool) (dG dD To Tc Tn : ℤ)
    (hq : ∀ t, Q t = if G (t - dG) = true then Dp (t - dD) else Q (t - 1))
    (hopen : ∀ s, To ≤ s → s < Tc → G s = true)
    (hshut : ∀ s, Tc ≤ s → s < Tn → G s = false)
    (hlt : To < Tc)
    (hD : Const Dp (To + dG - dD) (Tc + dG - dD)) :
    Const Q (To + dG) (Tn + dG) := by
  have h1 : ∀ t, To + dG ≤ t → t < Tc + dG → Q t = Dp (To + dG - dD) := by
    intro t ha hb
    have hg : G (t - dG) = true := hopen _ (by omega) (by omega)
    rw [hq t]
    simp only [hg, ↓reduceIte]
    exact hD _ _ (by omega) (by omega) (by omega) (by omega)
  have h2 : ∀ k : ℕ, ∀ t, t = Tc + dG + (k : ℤ) → t < Tn + dG → Q t = Dp (To + dG - dD) := by
    intro k
    induction k with
    | zero =>
      intro t ht hb
      push_cast at ht
      have hg : G (t - dG) = false := hshut _ (by omega) (by omega)
      rw [hq t]
      simp only [hg, Bool.false_eq_true, ↓reduceIte]
      exact h1 _ (by omega) (by omega)
    | succ k ih =>
      intro t ht hb
      push_cast at ht
      have hg : G (t - dG) = false := hshut _ (by omega) (by omega)
      rw [hq t]
      simp only [hg, Bool.false_eq_true, ↓reduceIte]
      exact ih (t - 1) (by omega) (by omega)
  have h3 : ∀ t, To + dG ≤ t → t < Tn + dG → Q t = Dp (To + dG - dD) := by
    intro t ha hb
    by_cases hc : t < Tc + dG
    · exact h1 t ha hc
    · obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ t - (Tc + dG) by omega)
      exact h2 k t (by omega) hb
  intro s s' ha hb hc hd
  rw [h3 s ha hb, h3 s' hc hd]

/-- `settle_cut` and `latch_holds` composed, for a D pin p of u's latch (one bit; every bit alike). The cut walk from
u's C node labels Q through the enable: To + dG (To: the enable's rise at G). That label is a valid settling time,
until the next opening reaches Q, provided rule A at u puts p's settling before the opening (`hA`: no time borrowing
at u) and rule H at u puts p's next change after the closing (`hH`). -/
theorem cut_q_label (N : ℕ) (ins : Fin N → List (Fin N × ℤ)) (src : Fin N → Prop) (m : Fin N)
    (x : Fin N → ℤ → Bool) (D F : Fin N → ℤ) (joined ack : ℤ → Bool) (d0 d1 Tj Tjf Ta Taf : ℤ)
    (htopo : ∀ n p, p ∈ ins n → p.1.val < n.val)
    (hsrc : ∀ n, src n → Const (x n) (D n) (F n))
    (hdep : ∀ n, ¬ src n → n ≠ m → ∀ t t', (∀ p ∈ ins n, x p.1 (t - p.2) = x p.1 (t' - p.2)) → x n t = x n t')
    (hD : ∀ n p, ¬ src n → n ≠ m → p ∈ ins n → D p.1 + p.2 ≤ D n)
    (hF : ∀ n p, ¬ src n → n ≠ m → p ∈ ins n → F n ≤ F p.1 + p.2)
    (hfol : ∀ t, x m t = (joined (t - d0) || ack (t - d1)))
    (hj : ∀ s, Tj ≤ s → s < Tjf → joined s = true)
    (ha : ∀ s, Ta ≤ s → s < Taf → ack s = true)
    (hrace : Ta + d1 ≤ Tjf + d0) (hDm : Tj + d0 ≤ D m) (hFm : F m ≤ Taf + d1)
    (p : Fin N) (G Q : ℤ → Bool) (dG dD To Tc Tn : ℤ)
    (hq : ∀ t, Q t = if G (t - dG) = true then x p (t - dD) else Q (t - 1))
    (hopen : ∀ s, To ≤ s → s < Tc → G s = true)
    (hshut : ∀ s, Tc ≤ s → s < Tn → G s = false)
    (hlt : To < Tc)
    (hA : D p ≤ To + dG - dD) (hH : Tc + dG - dD ≤ F p) :
    Const Q (To + dG) (Tn + dG) :=
  latch_holds G (x p) Q dG dD To Tc Tn hq hopen hshut hlt
    (const_mono _ _ _ _ _
      (settle_cut N ins src m x D F joined ack d0 d1 Tj Tjf Ta Taf htopo hsrc hdep hD hF hfol hj ha hrace hDm hFm p)
      hA hH)

/-- A non-vacuity instance of `cut_q_label` on `cut_instance`'s network: u's latch reads the D pin (node 4) with
dG = dD = 0, opens at 0 (the walk's launch) and closes at 5000; rule A's -900 <= 0 and rule H's 5000 <= 5110. Q is 0
before the opening and 1 from it on (the D pin's settled value), and satisfies the latch's recurrence at every t. -/
def lG : ℤ → Bool := fun s => decide (0 ≤ s ∧ s < 5000)
def lQ : ℤ → Bool := fun t => decide (0 ≤ t)

theorem lQ_rec : ∀ t, lQ t = if lG (t - 0) = true then cX 4 (t - 0) else lQ (t - 1) := by
  intro t
  show lQ t = if lG (t - 0) = true then cP (t - 0) else lQ (t - 1)
  simp only [lQ, lG, cP, cT, cO, cJ, cA, sub_zero]
  by_cases h1 : 0 ≤ t <;> by_cases h2 : t < 5000 <;> simp [h1, h2] <;> omega

theorem cut_q_instance : Const lQ (0 + 0) (100000 + 0) :=
  cut_q_label 5 cIns cSrc 2 cX cD cF cJ cA 50 60 (-1000) 500 0 5000 c_htopo c_hsrc c_hdep c_hD c_hF
    (fun _ => rfl) c_hj c_ha (by norm_num) (by decide) (by decide)
    4 lG lQ 0 0 0 5000 100000 lQ_rec
    (by intro s h1 h2; simp only [lG, decide_eq_true_eq]; exact ⟨h1, h2⟩)
    (by intro s h1 h2; simp only [lG, decide_eq_false_iff_not, not_and, not_lt]; intro _; exact h1)
    (by norm_num) (by decide) (by decide)

/-! ## 4. Q-IX2b: an OR whose other input IS reached by the restricted walk -/

/-- u = 0; a = 1, the join of the OR's input A (waits for u); x = 2, a controller in the skip set; b = 3, input B's
cell, OR-like (it rises with either of its inputs y and x); o = 4, the mux OR; y = 5, a node on b's walked chain.
Arcs: u -> a 300, a -> o 100, u -> x 50, x -> b 50, b -> o 50, u -> y 200, y -> b 300. -/
def orArc2 : Fin 6 → Fin 6 → Option ℕ
  | 0, 1 => some 300
  | 1, 4 => some 100
  | 0, 2 => some 50
  | 2, 3 => some 50
  | 3, 4 => some 50
  | 0, 5 => some 200
  | 5, 3 => some 300
  | _, _ => none

/-- The same arcs, keeping only the steps whose truth table (or protocol fact) makes the output WAIT for that input:
y -> b is dropped (b is OR-like, its rise waits for neither y nor x). a -> o and b -> o wait under their own selection
(`mux_or_selected`). -/
def waitArc2 : Fin 6 → Fin 6 → Option ℕ
  | 0, 1 => some 300
  | 1, 4 => some 100
  | 0, 2 => some 50
  | 2, 3 => some 50
  | 3, 4 => some 50
  | 0, 5 => some 200
  | _, _ => none

/-- With x skipped: the restricted walk reaches o at 400 through a, and reaches b (at 500). a has a waiting chain
(300); b has none. Unrestricted, o is reached at 150. So argmin-only certifies a's chain and reports 400, mode C
(every reached input certified) fails closed at b, mode B (no other input reached) fails closed too, and the loose
walk gives 150. -/
theorem or_reached_misses :
    bf 6 orArc2 (fun v => v ≠ 2) 0 5 4 = some 400 ∧
    bf 6 orArc2 (fun v => v ≠ 2) 0 5 3 = some 500 ∧
    bf 6 waitArc2 (fun v => v ≠ 2) 0 5 1 = some 300 ∧
    bf 6 waitArc2 (fun v => v ≠ 2) 0 5 3 = none ∧
    bf 6 orArc2 (fun _ => true) 0 5 4 = some 150 := by
  decide

/-- The handshake that selects B, in the pin-delay model: u rises at 0; x follows it (50); y follows it (200); b is
the OR of x (50) and y (300); the A join never rises (s selects B, `mux_joins_exclusive`); o is the OR of a (100) and
b (50). o rises at 150, below the 400 that a's certified chain gives. -/
def tU : ℤ → Bool := fun t => decide (0 ≤ t)
def tXc : ℤ → Bool := fun t => tU (t - 50)
def tY : ℤ → Bool := fun t => tU (t - 200)
def tB : ℤ → Bool := fun t => (tXc (t - 50) || tY (t - 300))
def tA : ℤ → Bool := fun _ => false
def tO : ℤ → Bool := fun t => (tA (t - 100) || tB (t - 50))

theorem or_reached_trace : tO 149 = false ∧ tO 150 = true ∧ tU (-1) = false ∧ tU 0 = true := by
  decide

/-- Mode C's bound at an OR: if input a stays 0 before La and input b before Lb (each from its own certified waiting
chain, or never for an input premise (d) excludes), the OR stays 0 before min (La + da) (Lb + db). -/
theorem or_modeC_sound (a b o : ℤ → Bool) (da db La Lb : ℤ)
    (hfol : ∀ t, o t = (a (t - da) || b (t - db)))
    (ha : ∀ s, s < La → a s = false) (hb : ∀ s, s < Lb → b s = false) :
    ∀ t, t < min (La + da) (Lb + db) → o t = false := by
  intro t ht
  rw [hfol t, ha _ (by omega), hb _ (by omega)]
  rfl

end Formal.Signoff.DivCut
