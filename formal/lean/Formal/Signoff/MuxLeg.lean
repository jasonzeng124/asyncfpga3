import Formal.Signoff.Ix
import Formal.Core.Lut

/-!
# A121 (research, 2026-12-23 22:50Z): bd_mux / bdc_muxn with ONE matched delay PER INPUT (helper selline, patch v2)

The cell (research/data/selline/CELL.md; patch selline_v2.patch md5 3174b1ca): the joins, acknowledges and the data mux
are unchanged; each join j_k feeds its own LUT1 anchor and line (leg k), and z_req = OR over k of the legs. Until now one
line followed the OR: z_req = delta(OR_k j_k).

Plain-language statements (everything else is proof). Times are integers (ps). Cell model: the SDF IOPATH one of
`Formal.Signoff.Ix` (a cell's output at t is its function of each pin's value d_pin earlier; one delay per arc).
Kleene facts use Core's LUT (`Formal.Core.Lut.keval`: X unless every INIT entry consistent with the pins agrees).

1. `datamux_masked_s0` / `_s1` / `datamux_odd_masked`: bd_datamux's frozen INITs (LUT6_2 64'hFFAA5500E4E4E4E4, LUT3
   8'hE4) output the selected bit when s and that ONE bit are known and every other pin is X: the other input's bits
   (and the selected input's other bit) are masked, in any order and with any glitches on them. This is the exact
   "masked-input glitch freedom" Q1 needs, in Core's Kleene LUT model (H_PRIM). On silicon it is a two-pin change on
   one LUT6_2 (the other input's bit i and bit i+1: one masked by s, one not read by that output at all), so the vendor
   statement about single-input changes does not cover it (NG-masked, an assumption on silicon). The one-line cell
   used the very same LUTs under the very same condition (an input without a token may move while another input's
   token is out), so the assumption is not new. `datamux_select_X`: with s unknown and the two data bits different,
   the output is X: every leg must cover the select's path (the patch keeps the select's link for every leg).
2. `leg_window`, `leg_bundling` (Q1): in the pin-delay model, for N inputs, z_data = in_k_data at every instant from
   z_req's rise to z_ack's fall, given s held at k from ctl_req's rise to ctl_ack's fall (= z_ack's fall), in_k_data
   held from in_k_req's rise to in_k_ack's fall (which follows z_ack's fall), z_req's rise at least Delta after the
   later of ctl_req's and in_k_req's rises, and Delta at least the data-mux pin delays of s and of in_k. NO hypothesis
   mentions another input's data or another leg's delay.
3. `other_inputs_masked` (Q4): two behaviours that agree on s and on input k's data (anything else may differ: other
   inputs' data, their requests, the other legs' lengths) have the same z_data at every instant whose data-mux select
   sample is k. So no path from input j's link (j != k) changes z_data inside leg k's window except through s or
   in_k_data, which their own channels hold.
   `other_ack_stays_low`: in_j_ack = C(j_j, z_ack) (bd_c2) cannot RISE while j_j stays low at its pin; it can FALL
   (the previous token's return to zero) late, inside leg k's window: "constant 0 from j_k's rise" is not a causal
   fact, "cannot rise" is. Neither matters to z_data (in_j_ack drives only input j's link).
4. Q2 components (the composition is the untrusted SI search, formal/tools-A/muxleg/si_mux.py):
   `mux_join_low_s` / `mux_join_low_ctl` (bd_mux uj0 / uj1, 32'h0000AE08 / 32'h0000EA80) and `c2_join_low` (bdc_muxn's
   bd_c2 join on its decode): a join stays low while its select pin holds the OTHER value, or while ctl_req's pin
   stays low, whatever its data request does; `chain_needs_input`, `leg_needs_join`: a leg's output can be high at t
   only if its join was high one ripple-path delay earlier (LUT1 2'h2, FASTFALL / gated 4'h8, BD_SYMTRIM 4'hA elements,
   `ripple_facts`); `or_follows_single`: while every other OR input is low, z_req equals the one input (each change
   of z_req is that input's change: no glitch); `uzor_kleene`: the OR (4'hE) with one input X and the other 0 is X
   and with both 0 is 0.
5. `drain_any_leg` (Q3): rule F's row for leg k (t_flush + guard <= t_exit + t_back, t_back the shortest walk from
   leg k's tail back to its own tap source) bounds the drain before EVERY later rise of that tap source, however many
   tokens went through other legs in between: the later rise is the end of a chain of waiting events that starts at
   leg k's own tail fall, and `Formal.Signoff.Ix.chain_bound` puts any such chain at or above the shortest walk.

NOT shown here: the one-hot composition itself in Lean (only the components; the composition is an untrusted
exhaustive speed-independent search); bdc_muxn's yosys-synthesized data mux, decode and request OR (an untrusted
ternary check of the synthesized netlists, formal/tools-A/muxleg/tern.py; its soundness argument is Core's
`Formal.Core.XSim.sound` at the stationary row, not a Lean run); NG-masked on silicon; any route.
-/

namespace Formal.Signoff.MuxLeg

open Formal.Core Formal.Core.K3
open Formal.Signoff.Ix

/-! ## 1. bd_datamux masks the unselected input (Kleene, frozen INITs) -/

/-- s = 0 (input x / input 0): O5 (bit i) is a_i and O6 (bit i+1, I5 tied 1) is a_j, with every other pin X
(I0 s, I1 a_i, I2 b_i, I3 a_j, I4 b_j). -/
theorem datamux_masked_s0 (ai aj : Bool) :
    Init.datamux_pair.o5.keval (kvec [zero, ofBool ai, X, X, X] 5) = ofBool ai ∧
    Init.datamux_pair.o6.keval (kvec [zero, X, X, ofBool aj, X, one] 6) = ofBool aj := by
  revert ai aj; decide

/-- s = 1 (input y / input 1): O5 is b_i and O6 is b_j, every other pin X. -/
theorem datamux_masked_s1 (bi bj : Bool) :
    Init.datamux_pair.o5.keval (kvec [one, X, ofBool bi, X, X] 5) = ofBool bi ∧
    Init.datamux_pair.o6.keval (kvec [one, X, X, X, ofBool bj, one] 6) = ofBool bj := by
  revert bi bj; decide

/-- The odd bit (LUT3 8'hE4: I0 s, I1 a, I2 b). -/
theorem datamux_odd_masked (a b : Bool) :
    Init.datamux_odd.keval (kvec [zero, ofBool a, X] 3) = ofBool a ∧
    Init.datamux_odd.keval (kvec [one, X, ofBool b] 3) = ofBool b := by
  revert a b; decide

/-- With s unknown and the two inputs' bits different, the output is unknown: the select's path is a race every leg
must cover. -/
theorem datamux_select_X :
    Init.datamux_pair.o5.keval (kvec [X, zero, one, X, X] 5) = X ∧
    Init.datamux_pair.o6.keval (kvec [X, X, X, one, zero, one] 6) = X ∧
    Init.datamux_odd.keval (kvec [X, zero, one] 3) = X := by
  decide

/-! ## 2. Q1: per-input bundling (pin-delay model, N inputs, one LUT level per data bit) -/

/-- One data-mux output bit: `z t = F (s (t - ds)) (fun m => x m (t - dx m))`, F the mux (`F k v = v k`). While the
select's samples are k and input k's samples are D, the output is D. Nothing about any other input. -/
theorem leg_window {N : ℕ} (F : Fin N → (Fin N → Bool) → Bool) (hF : ∀ k v, F k v = v k)
    (s : ℤ → Fin N) (x : Fin N → ℤ → Bool) (z : ℤ → Bool) (ds : ℤ) (dx : Fin N → ℤ)
    (hz : ∀ t, z t = F (s (t - ds)) (fun m => x m (t - dx m)))
    (k : Fin N) (D : Bool) (Tc Ec Tk Ek : ℤ)
    (hs : ∀ τ, Tc ≤ τ → τ ≤ Ec → s τ = k) (hx : ∀ τ, Tk ≤ τ → τ ≤ Ek → x k τ = D)
    (t : ℤ) (h1 : Tc + ds ≤ t) (h2 : Tk + dx k ≤ t) (h3 : t ≤ Ec + ds) (h4 : t ≤ Ek + dx k) :
    z t = D := by
  rw [hz, hs (t - ds) (by omega) (by omega), hF]
  exact hx _ (by omega) (by omega)

/-- **Q1.** Leg k's token: ctl_req rises at Tc (s = k held until Ec, the control channel's contract, Ec ≥ Taf because
ctl_ack is z_ack), in_k_req rises at Tk (in_k_data = D held until Ek, input k's contract, Ek ≥ Taf because
in_k_ack = C(j_k, z_ack) falls only after z_ack falls), z_req rises at Tz no earlier than Delta after both (j_k's rise
waits for in_k_req and ctl_req: `Formal.Signoff.Ix.mux_join_waits`; then the anchor, leg k and the OR), and z_ack falls
at Taf. If Delta covers the data mux's pin delays of s and of in_k, z_data = D on [Tz, Taf]. -/
theorem leg_bundling {N : ℕ} (F : Fin N → (Fin N → Bool) → Bool) (hF : ∀ k v, F k v = v k)
    (s : ℤ → Fin N) (x : Fin N → ℤ → Bool) (z : ℤ → Bool) (ds : ℤ) (dx : Fin N → ℤ)
    (hz : ∀ t, z t = F (s (t - ds)) (fun m => x m (t - dx m)))
    (k : Fin N) (D : Bool) (Tc Tk Tz Taf Ec Ek Δ : ℤ)
    (hs : ∀ τ, Tc ≤ τ → τ ≤ Ec → s τ = k) (hx : ∀ τ, Tk ≤ τ → τ ≤ Ek → x k τ = D)
    (hEc : Taf ≤ Ec) (hEk : Taf ≤ Ek)
    (hTc : Tc + Δ ≤ Tz) (hTk : Tk + Δ ≤ Tz)
    (hds : ds ≤ Δ) (hdx : dx k ≤ Δ) (h0s : 0 ≤ ds) (h0x : 0 ≤ dx k) :
    ∀ t, Tz ≤ t → t ≤ Taf → z t = D := by
  intro t h1 h2
  exact leg_window F hF s x z ds dx hz k D Tc Ec Tk Ek hs hx t (by omega) (by omega) (by omega) (by omega)

/-! ## 3. Q4: what may size leg k -/

/-- **Non-interference.** Two behaviours with the same select and the same input-k data have the same z_data at
every instant whose select sample is k, whatever the other inputs' data do. -/
theorem other_inputs_masked {N : ℕ} (F : Fin N → (Fin N → Bool) → Bool) (hF : ∀ k v, F k v = v k)
    (s : ℤ → Fin N) (x x' : Fin N → ℤ → Bool) (z z' : ℤ → Bool) (ds : ℤ) (dx : Fin N → ℤ)
    (hz : ∀ t, z t = F (s (t - ds)) (fun m => x m (t - dx m)))
    (hz' : ∀ t, z' t = F (s (t - ds)) (fun m => x' m (t - dx m)))
    (k : Fin N) (hk : ∀ τ, x k τ = x' k τ) (t : ℤ) (hst : s (t - ds) = k) : z t = z' t := by
  rw [hz, hz', hst, hF, hF, hk]

/-- bd_c2 (I0 a, I1 b, I2 q, I3 rst; the acknowledge in_j_ack = C(j_j, z_ack)): if j_j's pin stays low from T0 - d_a
to T and in_j_ack is low over its state pin's delay before T0, in_j_ack stays low until T + d_a, whatever z_ack does.
It may FALL at any time (the previous token's return to zero): only its rise is excluded. -/
theorem other_ack_stays_low (d : Fin 4 → ℤ) (x : Fin 4 → ℤ → Bool) (out : ℤ → Bool) (T0 T : ℤ)
    (hdq : 1 ≤ d 2) (hxq : ∀ s, x 2 s = out s) (hrst : ∀ s, x 3 s = false)
    (hpre : ∀ t, T0 - d 2 ≤ t → t < T0 → out t = false)
    (hj : ∀ s, T0 - d 0 ≤ s → s < T → x 0 s = false)
    (hfol : ∀ t, T0 ≤ t → out t = lut 4 0x00E8 (fun j => x j (t - d j))) :
    ∀ t, T0 - d 2 ≤ t → t < T + d 0 → out t = false := by
  refine stays_state (lut 4 0x00E8) d x out (fx [(2, false), (3, false)]) 2 0 true false T0 T ?_ (by decide) hdq hxq
    ?_ hpre hj hfol
  · intro v hv hf
    exact needs_fn c2_waits.1 v hv hf
  · intro j e hj2 he s
    fin_cases j <;> simp_all [fx]

/-! ## 4. Q2 components -/

/-- bd_mux's joins (I0 data request, I1 ctl_req, I2 s, I3 the join's own state, I4 rst): a low join stays low while
its select pin holds the OTHER branch's value (uj0 on s = 1, uj1 on s = 0): the data request and ctl_req may do
anything. -/
theorem mux_join_low_s :
    Needs 5 0x0000AE08 (fx [(3, false), (4, false)]) 2 false false ∧
    Needs 5 0x0000EA80 (fx [(3, false), (4, false)]) 2 true false := by
  decide

/-- ... and while ctl_req's pin stays low, whatever s and the data request do. -/
theorem mux_join_low_ctl :
    Needs 5 0x0000AE08 (fx [(3, false), (4, false)]) 1 true false ∧
    Needs 5 0x0000EA80 (fx [(3, false), (4, false)]) 1 true false := by
  decide

/-- The join as a trace (bd_mux uj0; uj1 with s's value flipped): stays low while s's pin holds 1. -/
theorem mux_join_stays_low (d : Fin 5 → ℤ) (x : Fin 5 → ℤ → Bool) (out : ℤ → Bool) (T0 T : ℤ)
    (hdq : 1 ≤ d 3) (hxq : ∀ s, x 3 s = out s) (hrst : ∀ s, x 4 s = false)
    (hpre : ∀ t, T0 - d 3 ≤ t → t < T0 → out t = false)
    (hs : ∀ s, T0 - d 2 ≤ s → s < T → x 2 s = true)
    (hfol : ∀ t, T0 ≤ t → out t = lut 5 0x0000AE08 (fun j => x j (t - d j))) :
    ∀ t, T0 - d 3 ≤ t → t < T + d 2 → out t = false := by
  refine stays_state (lut 5 0x0000AE08) d x out (fx [(3, false), (4, false)]) 3 2 false false T0 T ?_ (by decide)
    hdq hxq ?_ hpre hs hfol
  · intro v hv hf
    exact needs_fn mux_join_low_s.1 v hv hf
  · intro j e hj3 he s
    fin_cases j <;> simp_all [fx]

/-- bdc_muxn's join, a bd_c2 on (in_k_req, sel[k]): stays low while sel[k]'s pin stays low. (That sel[k] stays low
while ctl_req is low or s holds another index is the synthesized decode's ternary check, untrusted.) -/
theorem c2_join_stays_low (d : Fin 4 → ℤ) (x : Fin 4 → ℤ → Bool) (out : ℤ → Bool) (T0 T : ℤ)
    (hdq : 1 ≤ d 2) (hxq : ∀ s, x 2 s = out s) (hrst : ∀ s, x 3 s = false)
    (hpre : ∀ t, T0 - d 2 ≤ t → t < T0 → out t = false)
    (hsel : ∀ s, T0 - d 1 ≤ s → s < T → x 1 s = false)
    (hfol : ∀ t, T0 ≤ t → out t = lut 4 0x00E8 (fun j => x j (t - d j))) :
    ∀ t, T0 - d 2 ≤ t → t < T + d 1 → out t = false := by
  refine stays_state (lut 4 0x00E8) d x out (fx [(2, false), (3, false)]) 2 1 true false T0 T ?_ (by decide) hdq hxq
    ?_ hpre hsel hfol
  · intro v hv hf
    exact needs_fn c2_waits.2.1 v hv hf
  · intro j e hj2 he s
    fin_cases j <;> simp_all [fx]

/-- A line's elements, as truth tables: an output of 1 needs the ripple input (I0) at 1. LUT1 2'h2 (the anchor and
element 0), 4'h8 (FASTFALL / bd_delay_gated: I0 the element before, I1 the tap), 4'hA (BD_SYMTRIM: O = I0). -/
theorem ripple_facts :
    (∀ v : Fin 1 → Bool, lut 1 0x2 v = true → v 0 = true) ∧
    (∀ v : Fin 2 → Bool, lut 2 0x8 v = true → v 0 = true) ∧
    (∀ v : Fin 2 → Bool, lut 2 0xA v = true → v 0 = true) := by
  refine ⟨fun v h => needs_fn (k := 1) (init := 0x2) (fix := fx []) (b := false) (by decide) v (by simp [fx]) h,
    fun v h => needs_fn (k := 2) (init := 0x8) (fix := fx []) (b := false) (by decide) v (by simp [fx]) h,
    fun v h => needs_fn (k := 2) (init := 0xA) (fix := fx []) (b := false) (by decide) v (by simp [fx]) h⟩

/-- A chain g 0 (the anchor's input, j_k) -> g 1 -> ... -> g n (the leg's output at the OR pin): if every element's
output at t needs its ripple input at t - e i, the leg's output at t needs g 0 at t minus the whole ripple path. -/
theorem chain_needs_input (n : ℕ) (g : ℕ → ℤ → Bool) (e : ℕ → ℤ)
    (hstep : ∀ i < n, ∀ t, g (i + 1) t = true → g i (t - e i) = true) :
    ∀ t, g n t = true → g 0 (t - ∑ i ∈ Finset.range n, e i) = true := by
  induction n with
  | zero => intro t h; simpa using h
  | succ n ih =>
    intro t h
    have h1 := hstep n (by omega) t h
    have h2 := ih (fun i hi => hstep i (by omega)) _ h1
    rw [Finset.sum_range_succ]
    have : t - e n - ∑ i ∈ Finset.range n, e i = t - (∑ i ∈ Finset.range n, e i + e n) := by ring
    rwa [this] at h2

/-- The same with each element in the pin-delay model (output = its LUT of the pins' values d earlier, the ripple
pin I0 with delay e i): instances of `ripple_facts`. -/
theorem leg_needs_join (n : ℕ) (g : ℕ → ℤ → Bool) (e : ℕ → ℤ) (side : ℕ → ℤ → Bool) (f : ℕ → ℤ)
    (kind : ℕ → Fin 3)
    (hel : ∀ i < n, ∀ t, g (i + 1) t =
      match kind i with
      | 0 => lut 1 0x2 (fun _ => g i (t - e i))
      | 1 => lut 2 0x8 (fun p => if p = 0 then g i (t - e i) else side i (t - f i))
      | 2 => lut 2 0xA (fun p => if p = 0 then g i (t - e i) else side i (t - f i))) :
    ∀ t, g n t = true → g 0 (t - ∑ i ∈ Finset.range n, e i) = true := by
  apply chain_needs_input
  intro i hi t h
  rw [hel i hi t] at h
  match hk : kind i with
  | 0 => rw [hk] at h; simpa using ripple_facts.1 _ h
  | 1 => rw [hk] at h; simpa using ripple_facts.2.1 _ h
  | 2 => rw [hk] at h; simpa using ripple_facts.2.2 _ h

/-- The OR behind the lines: while every input but k is low, z_req is input k (each of its changes is input k's). -/
theorem or_follows_single {N : ℕ} (ρ : Fin N → ℤ → Bool) (z : ℤ → Bool) (hz : ∀ t, z t = true ↔ ∃ m, ρ m t = true)
    (k : Fin N) (A B : ℤ) (hoth : ∀ m, m ≠ k → ∀ t, A ≤ t → t ≤ B → ρ m t = false) :
    ∀ t, A ≤ t → t ≤ B → z t = ρ k t := by
  intro t h1 h2
  cases hk : ρ k t
  · cases hzt : z t
    · rfl
    · obtain ⟨m, hm⟩ := (hz t).1 hzt
      by_cases hmk : m = k
      · subst hmk; rw [hk] at hm; exact absurd hm (by simp)
      · rw [hoth m hmk t h1 h2] at hm; exact absurd hm (by simp)
  · exact (hz t).2 ⟨k, hk⟩

/-- uzor (LUT2 4'hE) in Kleene: one input X and the other 0 gives X (it follows that input), both 0 gives 0. -/
theorem uzor_kleene :
    Init.delay_or.keval (kvec [X, zero] 2) = X ∧ Init.delay_or.keval (kvec [zero, X] 2) = X ∧
    Init.delay_or.keval (kvec [zero, zero] 2) = zero := by
  decide

/-! ## 5. Q3: rule F's row bounds the drain before every later rise of the same leg -/

/-- **Q3.** Leg k's tap source last fell at F; rule F's t_flush (relative to that fall) is when its chain has drained
(each element's ripple input low before the tap can see a re-rise), t_exit the earliest fall at its tail (relative to
F), t_back the shortest walk in the routed graph from the tail back to the tap source (`L`, a relaxed labelling, 0 at
the tail). The source's next rise, at R, ends a chain of waiting events that starts at the tail's fall Tf (z_req
falls, z_ack falls, ..., possibly whole tokens through other legs, ..., j_k rises): `Chain` allows any nodes,
repeated. Then rule F's inequality t_flush + guard <= t_exit + t_back gives R >= F + t_flush + guard: the leg is
drained, with the guard, when it rises again. Nothing depends on which leg fired in between. -/
theorem drain_any_leg {α : Type*} (arc : α → α → Option ℤ) (ok : α → Prop) (L : α → WithTop ℤ)
    (hL : Relaxed arc ok L) (tail src : α) (tback : ℤ) (htail : L tail = 0) (hsrc : L src = (tback : WithTop ℤ))
    (Tf R F texit tflush guard : ℤ) (c : List (α × ℤ)) (hc : Chain arc ok (tail, Tf) c)
    (hlast : lastOf (tail, Tf) c = (src, R)) (hexit : F + texit ≤ Tf)
    (hruleF : tflush + guard ≤ texit + tback) :
    F + tflush + guard ≤ R := by
  have h := chain_bound arc ok L hL (tail, Tf) c hc
  rw [hlast] at h
  simp only [htail, hsrc, zero_add] at h
  have h' : tback ≤ R - Tf := by exact_mod_cast h
  omega

end Formal.Signoff.MuxLeg
