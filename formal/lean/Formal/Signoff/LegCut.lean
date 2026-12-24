import Formal.Signoff.MuxLeg

/-!
# A123 (research, 2026-12-24 01:5xZ, Q5): may leg k's request walks drop every path through another leg's anchor?

The cell is A121's (selline: one line per mux input, z_req = OR_k delta_k(j_k)). selline patch v4 adds
`tighten.leg_request_graph`: for the A'j row of leg k (corner_audit.rule_a_joined), every EARLIEST (request) walk runs
on the graph without the arcs into another leg's anchor input pins (<cell>.uleg<m>.uor, m != k). Research's claim:
while leg k's token is out, every other join holds 0, so no event of this token crosses another leg.

Plain-language statements (everything else is proof). Times are integers (ps). A walk label `L` is "relaxed" when no
arc of the graph it walked can lower it (`Formal.Signoff.Ix.Relaxed`): a shortest-walk table. A `Chain` is the list of
real events of one token, each waiting for the one before through an arc of at most the real step
(`Formal.Signoff.Ix.Chain`). A node RISES at t when it is low one tick before t and high at t.

1. `relaxed_cutArc`: a table relaxed on the graph with every arc INTO a cut pin removed (what leg_request_graph builds)
   is relaxed on the full graph for the walks that never enter a cut pin.
2. `chain_avoids`, `cut_walk_bound` (the answer to Q5, given its premise): if no cut pin RISES inside the token's
   window [A, B], every chain of rising events of the token inside that window avoids the cut pins, so the cut graph's
   shortest walk is still a lower bound on the token's request arrival: L(capture) <= L(launch) + (real arrival -
   launch). The premise is about rises only: a cut pin may FALL in the window (the previous token's drain).
3. `cut_needs_quiet` (negative control): with the premise broken (a mis-decoded select raises another, shorter leg in
   this token), the cut bound is FALSE: launch at 0, short leg's join at 100, capture at 150, cut label 1100.
4. The premise from the cell, in the pin-delay model (a cell's output at t is its function of each pin's value one
   arc delay earlier):
   - `mux_join_quiet` (bd_mux's joins, frozen INITs 32'h0000AE08 / 32'h0000EA80): a low join stays low while, at every
     instant, ctl_req's pin is low OR s's pin holds the other branch's value -- whatever the data request does. This is
     rule E (s settled there before ctl_req rises there) AND the select's hold at that join, which no rule times today
     (A123 calls it RULE_SH: s's next value reaches the join only after ctl_req's fall has reached it).
     (bdc_muxn's join is a bd_c2 behind a yosys decode: `MuxLeg.c2_join_stays_low`; that sel[m] stays low under the
     same condition is the untrusted ternary check of A121.)
   - `lut_forms`: the line elements' INITs as Boolean functions (LUT1 2'h2: buffer; FASTFALL / gated 4'h8: AND of the
     ripple and the tap; BD_SYMTRIM 4'hA: buffer of the ripple).
   - `leg_rises_by`: in a leg (join g 0, elements g 1 .. g n; each element the ripple input one delay earlier, ANDed
     for a tapped element with the join F_i earlier), if the join's only rise in [W, B] is at tau, every rise of
     element i in [W + M_i, B] happens by tau + M_i, with M_0 = 0 and M_(i+1) = M_i + e_i, or max(M_i + e_i, F_i) when
     tapped: ONE rise per element per join pulse, never later than the leg's full ripple time.
   - `leg_high_after`: element i can be high at u (u >= W + M_i) only if u >= tau + M_i, when the join is low on [W, tau).
   - `leg_quiet`: so if the leg's output was high at some u before the window opens (the previous token through this
     leg reached the OR: z_req cannot fall, and the next token cannot start, before that), NO node of the leg rises
     anywhere in [A, B] -- however long the leg, however short the handshake back to the next token.
   - `leg_quiet_unfired`: a leg whose join stayed low since W has no high node in [W + M_i, B] at all.

Together: under rule E and RULE_SH at every join (mux_join_quiet / the decode check) and the previous token's
completion (leg_quiet), no node of another leg rises during leg k's token, so leg_request_graph's cut is sound for leg
k's request walks (cut_walk_bound). The exhaustive SI search (formal/tools-A/muxleg/si_mux.py, check CUT, untrusted)
checks the same premise over every interleaving: CLEAN with rules E and F (ctl_req one wire to every join, as in
A121), and CLEAN with ctl_req forked to the joins through wires of unknown delay under RULE_SH and RULE_PW (ctl_req's
pulses reach every join); broken without rule E, with s changing while ctl_req is high, and without RULE_SH.

NOT shown here: the composition with the joins' trace across tokens in Lean (the hypotheses of leg_quiet about the
join, a single pulse per token, are stated, not derived from the environment); bdc_muxn's synthesized decode (untrusted
ternary check); trimmed lines (an entry stage fed by the side input bypasses the anchor: the cut then removes less,
which is conservative); NG-masked behaviour on silicon (runts, inertial filtering); any route.
-/

namespace Formal.Signoff.LegCut

open Formal.Signoff.Ix

/-! ## 1-2. The cut walk bounds every chain that avoids the cut pins -/

variable {α : Type*}

/-- n RISES at t: low one tick before t, high at t. -/
def Rises (x : α → ℤ → Bool) (n : α) (t : ℤ) : Prop := x n (t - 1) = false ∧ x n t = true

/-- One signal rises at t. -/
def Up (f : ℤ → Bool) (t : ℤ) : Prop := f (t - 1) = false ∧ f t = true

/-- The graph tighten.leg_request_graph walks: every arc INTO a cut pin removed. -/
def cutArc (arc : α → α → Option ℤ) (cut : α → Prop) [DecidablePred cut] : α → α → Option ℤ :=
  fun p n => if cut n then none else arc p n

/-- A table relaxed on the cut graph is relaxed on the full graph for walks that never enter a cut pin. -/
theorem relaxed_cutArc (arc : α → α → Option ℤ) (cut : α → Prop) [DecidablePred cut] (ok : α → Prop)
    (L : α → WithTop ℤ) (h : Relaxed (cutArc arc cut) ok L) : Relaxed arc (fun n => ok n ∧ ¬ cut n) L := by
  intro p n w hw hn
  exact h p n w (by simp [cutArc, hn.2, hw]) hn.1

/-- A chain of RISING events inside [A, B] avoids every pin that does not rise inside [A, B]. -/
theorem chain_avoids (arc : α → α → Option ℤ) (ok cut : α → Prop) (x : α → ℤ → Bool) (A B : ℤ)
    (hq : ∀ n, cut n → ∀ t, A ≤ t → t ≤ B → ¬ Rises x n t) :
    ∀ (s : α × ℤ) (c : List (α × ℤ)), Chain arc ok s c →
      (∀ p ∈ c, Rises x p.1 p.2 ∧ A ≤ p.2 ∧ p.2 ≤ B) → Chain arc (fun n => ok n ∧ ¬ cut n) s c
  | _, [], _, _ => trivial
  | (a, ta), (n, tn) :: rest, ⟨hw, hok, hrest⟩, hev => by
    refine ⟨hw, ⟨hok, ?_⟩, chain_avoids arc ok cut x A B hq (n, tn) rest hrest
      (fun p hp => hev p (List.mem_cons_of_mem _ hp))⟩
    intro hc
    obtain ⟨hr, h1, h2⟩ := hev (n, tn) (by simp)
    exact hq n hc tn h1 h2 hr

/-- **Q5, given its premise.** L: the shortest-walk table of the cut graph (leg_request_graph), relaxed. The token's
real request events from the launch s: a chain of rises inside [A, B] (the launch itself need not be one). If no cut
pin (another leg's anchor input) rises inside [A, B], the cut table bounds the token's arrival at the chain's end. -/
theorem cut_walk_bound (arc : α → α → Option ℤ) (ok cut : α → Prop) [DecidablePred cut] (L : α → WithTop ℤ)
    (hL : Relaxed (cutArc arc cut) ok L) (x : α → ℤ → Bool) (A B : ℤ)
    (hq : ∀ n, cut n → ∀ t, A ≤ t → t ≤ B → ¬ Rises x n t)
    (s : α × ℤ) (c : List (α × ℤ)) (hc : Chain arc ok s c)
    (hev : ∀ p ∈ c, Rises x p.1 p.2 ∧ A ≤ p.2 ∧ p.2 ≤ B) :
    L (lastOf s c).1 ≤ L s.1 + (((lastOf s c).2 - s.2 : ℤ) : WithTop ℤ) :=
  chain_bound arc _ L (relaxed_cutArc arc cut ok L hL) s c (chain_avoids arc ok cut x A B hq s c hc hev)

/-! ## 3. Negative control: without the premise the cut bound is false -/

/-- Nodes: 0 the select's link (launch), 1 leg 0's join (long leg, 1000 ps to the capture), 2 leg 1's anchor pin
(short leg, 50 ps; cut for leg 0), 3 the capture behind the OR. -/
def negArc : Fin 4 → Fin 4 → Option ℤ
  | 0, 1 => some 100
  | 0, 2 => some 100
  | 1, 3 => some 1000
  | 2, 3 => some 50
  | _, _ => none

/-- The cut graph's table for leg 0: 0, 100, unreached, 1100. -/
def negL : Fin 4 → WithTop ℤ
  | 0 => (0 : ℤ)
  | 1 => (100 : ℤ)
  | 2 => ⊤
  | 3 => (1100 : ℤ)

/-- A mis-decoded select raises leg 1 in leg 0's token: the request reaches the capture at 150 through leg 1, and the
cut table (1100) is not a lower bound. The uncut walk (150) is. -/
theorem cut_needs_quiet :
    Relaxed (cutArc negArc (· = (2 : Fin 4))) (fun _ => True) negL ∧
    Chain negArc (fun _ => True) ((0 : Fin 4), (0 : ℤ)) [((2 : Fin 4), (100 : ℤ)), ((3 : Fin 4), (150 : ℤ))] ∧
    ¬ (negL (lastOf ((0 : Fin 4), (0 : ℤ)) [((2 : Fin 4), (100 : ℤ)), ((3 : Fin 4), (150 : ℤ))]).1 ≤
      negL 0 + ((((lastOf ((0 : Fin 4), (0 : ℤ)) [((2 : Fin 4), (100 : ℤ)), ((3 : Fin 4), (150 : ℤ))]).2 - 0 : ℤ))
        : WithTop ℤ)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro p n w hw _
    fin_cases p <;> fin_cases n <;> simp [cutArc, negArc] at hw <;> subst hw <;> simp [negL] <;>
      exact_mod_cast (by norm_num)
  · refine ⟨⟨100, rfl, by norm_num⟩, trivial, ⟨50, rfl, by norm_num⟩, trivial, trivial⟩
  · simp only [lastOf, negL]
    intro h
    have : ((1100 : ℤ) : WithTop ℤ) ≤ ((0 + 150 : ℤ) : WithTop ℤ) := by
      simpa [WithTop.coe_add] using h
    have := WithTop.coe_le_coe.mp this
    omega

/-! ## 4. The premise from the cell (pin-delay model) -/

/-- bd_mux's joins (I0 data request, I1 ctl_req, I2 s, I3 own state, I4 rst) with the state low and reset off: the
output is low when ctl_req is low OR s holds the other branch's value (uj0: s = 1; uj1: s = 0). -/
theorem mux_join_masked :
    (∀ v : Fin 5 → Bool, v 3 = false → v 4 = false → (v 1 = false ∨ v 2 = true) → lut 5 0x0000AE08 v = false) ∧
    (∀ v : Fin 5 → Bool, v 3 = false → v 4 = false → (v 1 = false ∨ v 2 = false) → lut 5 0x0000EA80 v = false) := by
  decide

/-- The join as a trace: a low join (low over its state pin's delay before T0) stays low until T while, at every
instant, ctl_req's pin is low or s's pin holds `other` (uj0: init 0xAE08, other = true; uj1: 0xEA80, other = false):
rule E and RULE_SH at this join. The data request may do anything. -/
theorem mux_join_quiet (init : ℕ) (other : Bool)
    (hinit : ∀ v : Fin 5 → Bool, v 3 = false → v 4 = false → (v 1 = false ∨ v 2 = other) → lut 5 init v = false)
    (d : Fin 5 → ℤ) (x : Fin 5 → ℤ → Bool) (out : ℤ → Bool) (T0 T : ℤ)
    (hdq : 1 ≤ d 3) (hxq : ∀ s, x 3 s = out s) (hrst : ∀ s, x 4 s = false)
    (hpre : ∀ t, T0 - d 3 ≤ t → t < T0 → out t = false)
    (hmask : ∀ t, T0 ≤ t → t < T → x 1 (t - d 1) = false ∨ x 2 (t - d 2) = other)
    (hfol : ∀ t, T0 ≤ t → out t = lut 5 init (fun j => x j (t - d j))) :
    ∀ t, T0 - d 3 ≤ t → t < T → out t = false := by
  have key : ∀ n : ℕ, ∀ t, T0 - d 3 ≤ t → t < T0 - d 3 + n → t < T → out t = false := by
    intro n
    induction n with
    | zero => intro t h1 h2 _; omega
    | succ n ih =>
      intro t h1 h2 h3
      by_cases ht : t < T0 - d 3 + n
      · exact ih t h1 ht h3
      by_cases h0 : t < T0
      · exact hpre t h1 h0
      push_neg at h0
      rw [hfol t h0]
      apply hinit
      · show x 3 (t - d 3) = false
        rw [hxq]; exact ih (t - d 3) (by omega) (by omega) (by omega)
      · exact hrst _
      · exact hmask t h0 h3
  intro t h1 h2
  exact key (t - (T0 - d 3) + 1).toNat t h1 (by omega) h2

/-- The line elements' INITs as Boolean functions. -/
theorem lut_forms :
    (∀ v : Fin 1 → Bool, lut 1 0x2 v = v 0) ∧ (∀ v : Fin 2 → Bool, lut 2 0x8 v = (v 0 && v 1)) ∧
    (∀ v : Fin 2 → Bool, lut 2 0xA v = v 0) := by
  decide

/-- **One rise per element per join pulse, by the full ripple time.** Leg: g 0 the join, g (i+1) the element after g i:
its ripple input e_i earlier, ANDed (when tapped) with the join F_i earlier. M_0 = 0, M_(i+1) = M_i + e_i, or
max(M_i + e_i, F_i) when tapped. If the join's rises in [W, B] are all at tau, every rise of element i in
[W + M_i, B] is by tau + M_i. -/
theorem leg_rises_by (n : ℕ) (g : ℕ → ℤ → Bool) (e F M : ℕ → ℤ) (tapped : ℕ → Bool) (W B τ : ℤ)
    (he : ∀ i < n, 0 ≤ e i) (hF : ∀ i < n, 0 ≤ F i)
    (hel : ∀ i < n, ∀ t, g (i + 1) t = (g i (t - e i) && (!tapped i || g 0 (t - F i))))
    (hM0 : M 0 = 0) (hMe : ∀ i < n, M i + e i ≤ M (i + 1)) (hMF : ∀ i < n, tapped i = true → F i ≤ M (i + 1))
    (hj : ∀ t, W ≤ t → t ≤ B → Up (g 0) t → t ≤ τ) :
    ∀ i ≤ n, ∀ t, W + M i ≤ t → t ≤ B → Up (g i) t → t ≤ τ + M i := by
  intro i
  induction i with
  | zero => intro _ t h1 h2 hu; rw [hM0] at h1 ⊢; simpa using hj t (by simpa using h1) h2 hu
  | succ i ih =>
    intro hi t h1 h2 hu
    have hin : i < n := by omega
    obtain ⟨hlo, hhi⟩ := hu
    rw [hel i hin] at hlo
    rw [hel i hin] at hhi
    simp only [Bool.and_eq_true] at hhi
    obtain ⟨hgi, htap⟩ := hhi
    have hMi := hMe i hin
    have hei := he i hin
    by_cases hprev : g i (t - e i - 1) = true
    · -- the ripple input was already high: the tap rose, so the element is tapped and the join rose at t - F i
      have e1 : t - 1 - e i = t - e i - 1 := by ring
      rw [e1, hprev, Bool.true_and] at hlo
      cases htp : tapped i with
      | false => rw [htp] at hlo; simp at hlo
      | true =>
        rw [htp] at hlo htap
        simp only [Bool.not_true, Bool.false_or] at hlo htap
        have hFi := hMF i hin htp
        have hFn := hF i hin
        have := hj (t - F i) (by omega) (by omega)
          ⟨by rw [show t - F i - 1 = t - 1 - F i by ring]; exact hlo, htap⟩
        omega
    · -- the ripple input rose at t - e i
      have hprev' : g i (t - e i - 1) = false := by simpa using hprev
      have := ih (by omega) (t - e i) (by omega) (by omega) ⟨hprev', hgi⟩
      omega

/-- Element i can be high at u (u ≥ W + M_i) only at or after tau + M_i, when the join is low on [W, tau). Here M
must be the exact recursion (no larger). -/
theorem leg_high_after (n : ℕ) (g : ℕ → ℤ → Bool) (e F M : ℕ → ℤ) (tapped : ℕ → Bool) (W τ : ℤ)
    (he : ∀ i < n, 0 ≤ e i)
    (hel : ∀ i < n, ∀ t, g (i + 1) t = (g i (t - e i) && (!tapped i || g 0 (t - F i))))
    (hM0 : M 0 = 0)
    (hMrec : ∀ i < n, M (i + 1) = if tapped i then max (M i + e i) (F i) else M i + e i)
    (hlow : ∀ t, W ≤ t → t < τ → g 0 t = false) :
    ∀ i ≤ n, ∀ u, W + M i ≤ u → g i u = true → τ + M i ≤ u := by
  intro i
  induction i with
  | zero =>
    intro _ u h1 hu
    rw [hM0] at h1 ⊢
    by_contra hlt
    have := hlow u (by simpa using h1) (by omega)
    simp_all
  | succ i ih =>
    intro hi u h1 hu
    have hin : i < n := by omega
    rw [hel i hin] at hu
    simp only [Bool.and_eq_true] at hu
    obtain ⟨hgi, htap⟩ := hu
    have hrec := hMrec i hin
    have hei := he i hin
    cases ht : tapped i with
    | false =>
      rw [ht] at hrec
      simp only [Bool.false_eq_true, if_false] at hrec
      have h2 := ih (by omega) (u - e i) (by omega) hgi
      omega
    | true =>
      rw [ht] at hrec htap
      simp only [if_true] at hrec
      simp only [Bool.not_true, Bool.false_or] at htap
      have hA : M i + e i ≤ M (i + 1) := by rw [hrec]; exact le_max_left _ _
      have hB : F i ≤ M (i + 1) := by rw [hrec]; exact le_max_right _ _
      have h2 := ih (by omega) (u - e i) (by omega) hgi
      have h3 : τ ≤ u - F i := by
        by_contra hlt
        push_neg at hlt
        have := hlow (u - F i) (by omega) hlt
        rw [htap] at this
        exact absurd this (by simp)
      rw [hrec]
      rcases le_total (M i + e i) (F i) with h | h
      · rw [max_eq_right h]; omega
      · rw [max_eq_left h]; omega

/-- M grows along the leg. -/
theorem M_mono (n : ℕ) (e M : ℕ → ℤ) (he : ∀ i < n, 0 ≤ e i) (hMe : ∀ i < n, M i + e i ≤ M (i + 1)) :
    ∀ j ≤ n, ∀ i ≤ j, M i ≤ M j := by
  intro j
  induction j with
  | zero =>
    intro _ i hi
    have : i = 0 := by omega
    subst this; exact le_refl _
  | succ j ih =>
    intro hj i hi
    rcases Nat.lt_or_ge i (j + 1) with h | h
    · have := ih (by omega) i (by omega)
      have := hMe j (by omega)
      have := he j (by omega)
      omega
    · have : i = j + 1 := by omega
      subst this; exact le_refl _

/-- **Another leg stays quiet in this token.** Leg m's join rose at tau (its last token) and has no other rise in
[W, B]; it was low on [W, tau); the leg's output was high at some u before the window [A, B] opens (that token reached
the OR). Then no node of leg m rises anywhere in [A, B]. Nothing here bounds the leg's length or the handshake. -/
theorem leg_quiet (n : ℕ) (g : ℕ → ℤ → Bool) (e F M : ℕ → ℤ) (tapped : ℕ → Bool) (W A B τ u : ℤ)
    (he : ∀ i < n, 0 ≤ e i) (hF : ∀ i < n, 0 ≤ F i)
    (hel : ∀ i < n, ∀ t, g (i + 1) t = (g i (t - e i) && (!tapped i || g 0 (t - F i))))
    (hM0 : M 0 = 0)
    (hMrec : ∀ i < n, M (i + 1) = if tapped i then max (M i + e i) (F i) else M i + e i)
    (hj : ∀ t, W ≤ t → t ≤ B → Up (g 0) t → t ≤ τ)
    (hlow : ∀ t, W ≤ t → t < τ → g 0 t = false)
    (hu : g n u = true) (hWu : W + M n ≤ u) (huA : u < A) :
    ∀ i ≤ n, ∀ t, A ≤ t → t ≤ B → ¬ Up (g i) t := by
  have hMe : ∀ i < n, M i + e i ≤ M (i + 1) := by
    intro i hi; rw [hMrec i hi]; split <;> simp
  have hMF : ∀ i < n, tapped i = true → F i ≤ M (i + 1) := by
    intro i hi ht; rw [hMrec i hi, ht]; simp
  have hmono : ∀ i ≤ n, M i ≤ M n := fun i hi => M_mono n e M he hMe n le_rfl i hi
  have hfull := leg_high_after n g e F M tapped W τ he hel hM0 hMrec hlow n le_rfl u hWu hu
  intro i hi t h1 h2 hup
  have hmi := hmono i hi
  have := leg_rises_by n g e F M tapped W B τ he hF hel hM0 hMe hMF hj i hi t (by omega) h2 hup
  omega

/-- A leg whose join stayed low on [W, B] has no high node in [W + M_i, B]. -/
theorem leg_quiet_unfired (n : ℕ) (g : ℕ → ℤ → Bool) (e F M : ℕ → ℤ) (tapped : ℕ → Bool) (W B : ℤ)
    (he : ∀ i < n, 0 ≤ e i)
    (hel : ∀ i < n, ∀ t, g (i + 1) t = (g i (t - e i) && (!tapped i || g 0 (t - F i))))
    (hM0 : M 0 = 0)
    (hMrec : ∀ i < n, M (i + 1) = if tapped i then max (M i + e i) (F i) else M i + e i)
    (hlow : ∀ t, W ≤ t → t ≤ B → g 0 t = false) :
    ∀ i ≤ n, ∀ u, W + M i ≤ u → u ≤ B → g i u = false := by
  intro i hi u h1 h2
  by_contra hne
  have hu : g i u = true := by simpa using hne
  have := leg_high_after n g e F M tapped W (B + 1) he hel hM0 hMrec
    (fun t ht1 ht2 => hlow t ht1 (by omega)) i hi u h1 hu
  have hMe : ∀ j < n, M j + e j ≤ M (j + 1) := by
    intro j hj; rw [hMrec j hj]; split <;> simp
  have hM : M 0 ≤ M i := M_mono n e M he hMe i hi 0 (Nat.zero_le _)
  rw [hM0] at hM
  omega

end Formal.Signoff.LegCut
