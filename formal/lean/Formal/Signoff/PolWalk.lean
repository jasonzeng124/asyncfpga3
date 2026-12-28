import Formal.Core.LutList
import Formal.Signoff.Ix

/-!
# A124 (research, 2026-12-24 11:12Z, Q-POLF): is rule F's polarity-aware t_back a lower bound?

Patch: research/data/signoff/polf/patches/polf_rule_f_polarity.patch (md5 b4472d82; tighten.py only).
`audit_fastfall`'s t_back = shortest_to(tail, src) becomes shortest_to_pol(tail FALL -> src RISE): a Dijkstra over
(pin, polarity) states. A wire keeps the polarity; a LUT arc follows the cell's unateness read from the routed INIT
(+1 keep, -1 flip, not in the map: both); a FASTFALL tap is refused on a rise, a FASTRISE tap on a fall; a delay
element reached on the polarity its tap does not carry is charged the smallest of its live input arcs (elem_arc).

Plain-language statements (everything else is proof). Times are integers (ps). "Value order" on Kleene levels is
0 < X < 1; an output moving UP (0 -> X, X -> 1, 0 -> 1) is a rise or the start of one.

1. `tree_down` (P2 for every INIT, glitches included): in Core's Kleene mux-tree LUT (H_KLEENE_LUT), if every input
   that changed moved the way that cannot raise the output (down on a positive-unate input, up on a negative-unate
   one), the output does not move up, whatever the other inputs are, X included. `PosIn` / `NegIn` are exactly the
   per-index tests arc_unateness runs over the INIT.
   `trigger_exists_up` / `trigger_exists_down` (the polarity law): so every output move has a trigger input whose move
   matches the walk's rule: up on a +1 pin, down on a -1 pin, or a pin the map leaves out (binate). This holds for
   hazards too: a glitch is a pair of moves, each with its own matching trigger. P4 is not needed for the LUT hop.
2. The element-arc rule, both delay semantics, given P3 at that element (its chain input c high on [t0, tc), the
   window open before the trigger):
   - `or_fall_port`: port-delay (each pin delays, then the function): a FASTRISE element z = c OR s low at T gives
     T >= tc + dc >= tc + min(dc, ds).
   - `or_fall_iopath`: IOPATH (an output event is one input event plus that input's own arc; the function is 0 at the
     pins then): T >= tc + min(dc, ds).
   - `and_rise_port`, `and_rise_iopath`: the FASTFALL mirror, given P3' (chain input low: drained).
   - NEG `iopath_chain_arc_not_bound`: under IOPATH the chain arc alone is not a bound (tap last: 210 < 224).
   - NEG `or_fall_needs_P3`: if the chain input was not high when the tap fell, the element falls one tap arc after
     the input (1100), while the chain-forced walk charges 1224.
3. `pol_walk_bound` (the "what to prove"): a table relaxed on shortest_to_pol's arcs (`polArc`, the patch's rules
   one for one) bounds every real chain of transitions whose steps are `RealStep`s: L(last) <= L(first) + elapsed.
   `RealStep` is where the premises enter: a wire step keeps polarity and costs >= its MIN arc (P5) and is not through
   a refused tap (P3 / P3' via 2); a cell step follows the unateness (1) and costs >= its arc, or >= emin at a forced
   element (2). P1 is assumed in its polarity form: some chain of matching triggers leads from the tail's fall to the
   input's rise (see the journal: P1 implies it whenever no two inputs of one cell on the chain move at one instant).
   `polArc_vs_blind` (the refinement claim): each polarity arc is a blind arc at the same weight, or a forced
   element's arc lowered to emin; so patched >= HEAD minus the SUM over forced elements crossed of (arc - emin).
4. `first_violation`: the induction of ARGUMENT.md 4(e') in discrete time (each crossing sound if all earlier ones
   are; true once every arc is >= 1 ps and every F and F' row gates). `no_path_back_uncrossed`: ARGUMENT.md 4(e) as
   reachability: a line whose tail reaches its own input in no way is crossed by no rule F walk.
5. The simulator's tie rule (iverilog specify paths, measured: formal/tools-A/polf/tie.v): when two inputs of one cell
   change in the same picosecond, the output takes the SMALLER path delay, even from an input whose move did not cause
   the output's (`iopath_tie_breaks_hop`: 3050 simulated, 3100 walked). `iopath_hop_min`: charging a LUT hop its
   output's smallest live input arc (elem_arc's rule) restores the bound. On the if_loop_3 r1 route every O6 output's
   six arcs are equal (45:100:124), so only LUT O5 halves are exposed (per-output spread up to 9 / 31 / 38 ps by SDF
   column).

NOT shown here: P1 itself (shared with HEAD); that a real circuit's chain decomposes into `RealStep`s beyond the cell
lemmas above (the netlist-level composition is stated, not derived from a full timed semantics); P3 on any route
(research's census measured it; untimed by any rule); that the code's names (fastfall_side_arcs, forced, X_ORIG_PORT)
match the cells (the route check in formal/tools-A/polf/ is untrusted); the binate / unknown classification for
non-LUT cells (no INIT: both polarities, conservative); NG-masked behaviour on silicon; any route's margin.
-/

namespace Formal.Signoff.PolWalk

open Formal.Core.LutList Formal.Signoff.Ix

/-! ## 1. The polarity law for Core's Kleene LUT -/


/-- Value order on Kleene levels: f ≤ x ≤ t. -/
def vle : K3 → K3 → Bool
  | K3.f, _ => true
  | _, K3.t => true
  | K3.x, K3.x => true
  | _, _ => false

theorem vle_refl (a : K3) : vle a a = true := by cases a <;> rfl
theorem vle_trans {a b c : K3} : vle a b = true → vle b c = true → vle a c = true := by
  cases a <;> cases b <;> cases c <;> decide
theorem vle_total (a b : K3) : vle a b = true ∨ vle b a = true := by cases a <;> cases b <;> decide

theorem vle_ofBool (a b : Bool) : vle (K3.ofBool a) (K3.ofBool b) = true ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide

theorem join_mono {a b a' b' : K3} (ha : vle a a' = true) (hb : vle b b' = true) :
    vle (K3.join a b) (K3.join a' b') = true := by
  cases a <;> cases b <;> cases a' <;> cases b' <;> simp_all [K3.join, vle]

theorem mux_data_mono (s : K3) {a b a' b' : K3} (ha : vle a a' = true) (hb : vle b b' = true) :
    vle (K3.mux s a b) (K3.mux s a' b') = true := by
  cases s
  · exact ha
  · exact hb
  · exact join_mono ha hb

theorem mux_sel_mono {s s' a b : K3} (hs : vle s s' = true) (hab : vle a b = true) :
    vle (K3.mux s a b) (K3.mux s' a b) = true := by
  cases s <;> cases s' <;> cases a <;> cases b <;> simp_all [K3.mux, K3.join, vle]

theorem mux_sel_anti {s s' a b : K3} (hs : vle s s' = true) (hba : vle b a = true) :
    vle (K3.mux s' a b) (K3.mux s a b) = true := by
  cases s <;> cases s' <;> cases a <;> cases b <;> simp_all [K3.mux, K3.join, vle]

/-- Tables ordered pointwise give mux trees ordered in value, on every Kleene input vector. -/
theorem tree_table_mono : ∀ (ins : List K3) (g h : Nat → Bool), (∀ j, g j = true → h j = true) →
    vle (muxTree g ins) (muxTree h ins) = true
  | [], g, h, hgh => by simpa [muxTree] using (vle_ofBool (g 0) (h 0)).2 (hgh 0)
  | s :: ss, g, h, hgh => by
    simp only [muxTree]
    exact mux_data_mono s (tree_table_mono ss _ _ (fun j => hgh _)) (tree_table_mono ss _ _ (fun j => hgh _))


/-- f is positive unate in input k: raising input k (bit k of the table index) never lowers the output. The code's
`arc_unateness` marks +1 exactly when this holds and `NegIn` does not (it scans every index a with bit k clear and
compares INIT[a] with INIT[a | 1<<k] = INIT[a + 2^k]). -/
def PosIn (g : Nat → Bool) (k : Nat) : Prop := ∀ a, a.testBit k = false → g a = true → g (a + 2 ^ k) = true
/-- f is negative unate in input k. -/
def NegIn (g : Nat → Bool) (k : Nat) : Prop := ∀ a, a.testBit k = false → g (a + 2 ^ k) = true → g a = true

theorem testBit_two_mul (a k : Nat) : (2 * a).testBit (k + 1) = a.testBit k := by
  rw [Nat.testBit_succ]; congr 1; omega
theorem testBit_two_mul_add_one (a k : Nat) : (2 * a + 1).testBit (k + 1) = a.testBit k := by
  rw [Nat.testBit_succ]; congr 1; omega
theorem testBit_two_mul_zero (a : Nat) : (2 * a).testBit 0 = false := by
  simp [Nat.testBit_zero]

theorem pos_root {g : Nat → Bool} (h : PosIn g 0) (j : Nat) : g (2 * j) = true → g (2 * j + 1) = true := by
  have := h (2 * j) (testBit_two_mul_zero j); simpa using this
theorem neg_root {g : Nat → Bool} (h : NegIn g 0) (j : Nat) : g (2 * j + 1) = true → g (2 * j) = true := by
  have := h (2 * j) (testBit_two_mul_zero j); simpa using this
theorem pos_even {g : Nat → Bool} {k : Nat} (h : PosIn g (k + 1)) : PosIn (fun j => g (2 * j)) k := by
  intro a ha hg
  have e : 2 * (a + 2 ^ k) = 2 * a + 2 ^ (k + 1) := by rw [pow_succ]; ring
  simp only [e]; exact h (2 * a) (by rw [testBit_two_mul]; exact ha) hg
theorem pos_odd {g : Nat → Bool} {k : Nat} (h : PosIn g (k + 1)) : PosIn (fun j => g (2 * j + 1)) k := by
  intro a ha hg
  have e : 2 * (a + 2 ^ k) + 1 = 2 * a + 1 + 2 ^ (k + 1) := by rw [pow_succ]; ring
  simp only [e]; exact h (2 * a + 1) (by rw [testBit_two_mul_add_one]; exact ha) hg
theorem neg_even {g : Nat → Bool} {k : Nat} (h : NegIn g (k + 1)) : NegIn (fun j => g (2 * j)) k := by
  intro a ha hg
  have e : 2 * (a + 2 ^ k) = 2 * a + 2 ^ (k + 1) := by rw [pow_succ]; ring
  simp only [e] at hg; exact h (2 * a) (by rw [testBit_two_mul]; exact ha) hg
theorem neg_odd {g : Nat → Bool} {k : Nat} (h : NegIn g (k + 1)) : NegIn (fun j => g (2 * j + 1)) k := by
  intro a ha hg
  have e : 2 * (a + 2 ^ k) + 1 = 2 * a + 1 + 2 ^ (k + 1) := by rw [pow_succ]; ring
  simp only [e] at hg; exact h (2 * a + 1) (by rw [testBit_two_mul_add_one]; exact ha) hg

/-- One input step `ins → ins'` of a LUT whose every changed input moved the way that cannot raise the output: down
on a positive-unate input, up on a negative-unate one. -/
def Down (g : Nat → Bool) (ins' ins : List K3) : Prop :=
  ins'.length = ins.length ∧ ∀ k < ins.length,
    (PosIn g k ∧ vle (ins'.getD k K3.x) (ins.getD k K3.x) = true) ∨
    (NegIn g k ∧ vle (ins.getD k K3.x) (ins'.getD k K3.x) = true) ∨ ins'.getD k K3.x = ins.getD k K3.x

theorem down_tail {g : Nat → Bool} {s s' : K3} {ss ss' : List K3} (h : Down g (s' :: ss') (s :: ss)) :
    Down (fun j => g (2 * j)) ss' ss ∧ Down (fun j => g (2 * j + 1)) ss' ss := by
  obtain ⟨hl, hk⟩ := h
  simp only [List.length_cons, add_left_inj] at hl
  refine ⟨⟨hl, fun k hk' => ?_⟩, ⟨hl, fun k hk' => ?_⟩⟩
  · rcases hk (k + 1) (by simp; omega) with ⟨hp, hv⟩ | ⟨hn, hv⟩ | he
    · exact Or.inl ⟨pos_even hp, by simpa using hv⟩
    · exact Or.inr (Or.inl ⟨neg_even hn, by simpa using hv⟩)
    · exact Or.inr (Or.inr (by simpa using he))
  · rcases hk (k + 1) (by simp; omega) with ⟨hp, hv⟩ | ⟨hn, hv⟩ | he
    · exact Or.inl ⟨pos_odd hp, by simpa using hv⟩
    · exact Or.inr (Or.inl ⟨neg_odd hn, by simpa using hv⟩)
    · exact Or.inr (Or.inr (by simpa using he))

/-- **The Kleene LUT is monotone along unateness**: if every changed input moved the way that cannot raise the
output, the output (Core's mux tree, H_KLEENE_LUT) does not rise in value order, whatever the other inputs are,
X included. -/
theorem tree_down : ∀ (ins ins' : List K3) (g : Nat → Bool), Down g ins' ins →
    vle (muxTree g ins') (muxTree g ins) = true
  | [], [], g, _ => vle_refl _
  | [], _ :: _, _, h => by simp [Down] at h
  | _ :: _, [], _, h => by simp [Down] at h
  | s :: ss, s' :: ss', g, h => by
    obtain ⟨he, ho⟩ := down_tail h
    have ihe := tree_down ss ss' _ he
    have iho := tree_down ss ss' _ ho
    simp only [muxTree]
    have data := mux_data_mono s ihe iho
    rcases h.2 0 (by simp) with ⟨hp, hv⟩ | ⟨hn, hv⟩ | heq
    · simp only [List.getD_cons_zero] at hv
      exact vle_trans (mux_sel_mono hv (tree_table_mono ss' _ _ (pos_root hp))) data
    · simp only [List.getD_cons_zero] at hv
      exact vle_trans (mux_sel_anti hv (tree_table_mono ss' _ _ (neg_root hn))) data
    · simp only [List.getD_cons_zero] at heq
      subst heq; exact data

/-- **The polarity law** (what shortest_to_pol's LUT hop relies on): if a LUT's output moves UP in value order
(0 -> X, X -> 1 or 0 -> 1) on an input step, some input k changed that is not "lowering": on a positive-unate input it
moved up, on a negative-unate input it moved down, or k is neither (binate: the walk then keeps both polarities).
So every output transition, a glitch included, has a trigger whose polarity the walk follows. The mirror (output
moves down) is `trigger_exists_down`. -/
theorem trigger_exists_up (g : Nat → Bool) (ins ins' : List K3) (hl : ins'.length = ins.length)
    (hup : vle (muxTree g ins') (muxTree g ins) = false) :
    ∃ k < ins.length, ins'.getD k K3.x ≠ ins.getD k K3.x ∧
      ¬ (PosIn g k ∧ vle (ins'.getD k K3.x) (ins.getD k K3.x) = true) ∧
      ¬ (NegIn g k ∧ vle (ins.getD k K3.x) (ins'.getD k K3.x) = true) := by
  by_contra hne
  push Not at hne
  have hd : Down g ins' ins := ⟨hl, fun k hk => by
    by_cases he : ins'.getD k K3.x = ins.getD k K3.x
    · exact Or.inr (Or.inr he)
    · by_cases hp : PosIn g k ∧ vle (ins'.getD k K3.x) (ins.getD k K3.x) = true
      · exact Or.inl hp
      · exact Or.inr (Or.inl (hne k hk he (fun a b => hp ⟨a, b⟩)))⟩
  rw [tree_down ins ins' g hd] at hup; exact Bool.noConfusion hup

/-- The mirror: a DOWN move of the output has a trigger that moved down on a positive-unate input, up on a
negative-unate one, or through a binate input. -/
theorem trigger_exists_down (g : Nat → Bool) (ins ins' : List K3) (hl : ins'.length = ins.length)
    (hdn : vle (muxTree g ins) (muxTree g ins') = false) :
    ∃ k < ins.length, ins'.getD k K3.x ≠ ins.getD k K3.x ∧
      ¬ (PosIn g k ∧ vle (ins.getD k K3.x) (ins'.getD k K3.x) = true) ∧
      ¬ (NegIn g k ∧ vle (ins'.getD k K3.x) (ins.getD k K3.x) = true) := by
  obtain ⟨k, hk, hne, h1, h2⟩ := trigger_exists_up g ins' ins hl.symm hdn
  exact ⟨k, by omega, Ne.symm hne, h1, h2⟩

/-- On a positive-unate input the trigger of an up move moved strictly up (a rise), on a negative-unate input
strictly down (a fall): `vle` is a total order, so "not lowering" is "strictly raising". -/
theorem trigger_pos_rises {a a' : K3} (hne : a' ≠ a) (h : ¬ vle a' a = true) : vle a a' = true ∧ a ≠ a' := by
  rcases vle_total a a' with h1 | h1
  · exact ⟨h1, Ne.symm hne⟩
  · exact absurd h1 h



/-! ## 2. A one-sided delay element on its chain-forced polarity -/

/-- **Port-delay semantics** (each pin delays its own input, then the function: Core's pin-delay model).
A FASTRISE element z(t) = c(t - dc) OR s(t - ds). If the chain input c is high on [t0, tc) (premise P3 at this
element: c was already high when the window opened) and z is low at T with T - dc in the window, then
T >= tc + dc >= tc + min dc ds. -/
theorem or_fall_port (c s z : ℤ → Bool) (dc ds t0 tc T : ℤ)
    (hz : ∀ t, z t = (c (t - dc) || s (t - ds)))
    (hP3 : ∀ u, t0 ≤ u → u < tc → c u = true) (hwin : t0 ≤ T - dc) (hlow : z T = false) :
    tc + min dc ds ≤ T := by
  have hc : c (T - dc) = false := by rw [hz] at hlow; simpa using (Bool.or_eq_false_iff.mp hlow).1
  have : tc ≤ T - dc := by
    by_contra h; push Not at h; rw [hP3 _ hwin h] at hc; exact Bool.noConfusion hc
  have := min_le_left dc ds; omega

/-- **IOPATH semantics** (the simulator's specify paths): an output event at T is scheduled from one input event at
te with that input's own arc, T = te + de, de in {dc, ds}, and the OR is low at the pins at te (c te = false).
Under P3 (c high on [t0, tc), te in the window) T >= tc + min dc ds: the walk's element-arc rule. -/
theorem or_fall_iopath (c : ℤ → Bool) (dc ds de t0 tc te T : ℤ)
    (hT : T = te + de) (hde : de = dc ∨ de = ds) (hc : c te = false)
    (hP3 : ∀ u, t0 ≤ u → u < tc → c u = true) (hwin : t0 ≤ te) :
    tc + min dc ds ≤ T := by
  have : tc ≤ te := by
    by_contra h; push Not at h; rw [hP3 _ hwin h] at hc; exact Bool.noConfusion hc
  rcases hde with h | h <;> rw [h] at hT
  · have := min_le_left dc ds; omega
  · have := min_le_right dc ds; omega

/-- The FASTFALL mirror, port-delay: z(t) = c(t - dc) AND s(t - ds); c low on [t0, tc) (P3': drained); z high at T. -/
theorem and_rise_port (c s z : ℤ → Bool) (dc ds t0 tc T : ℤ)
    (hz : ∀ t, z t = (c (t - dc) && s (t - ds)))
    (hP3 : ∀ u, t0 ≤ u → u < tc → c u = false) (hwin : t0 ≤ T - dc) (hhigh : z T = true) :
    tc + min dc ds ≤ T := by
  have hc : c (T - dc) = true := by rw [hz] at hhigh; simpa using (Bool.and_eq_true_iff.mp hhigh).1
  have : tc ≤ T - dc := by
    by_contra h; push Not at h; rw [hP3 _ hwin h] at hc; exact Bool.noConfusion hc
  have := min_le_left dc ds; omega

/-- The FASTFALL mirror, IOPATH. -/
theorem and_rise_iopath (c : ℤ → Bool) (dc ds de t0 tc te T : ℤ)
    (hT : T = te + de) (hde : de = dc ∨ de = ds) (hc : c te = true)
    (hP3 : ∀ u, t0 ≤ u → u < tc → c u = false) (hwin : t0 ≤ te) :
    tc + min dc ds ≤ T := by
  have : tc ≤ te := by
    by_contra h; push Not at h; rw [hP3 _ hwin h] at hc; exact Bool.noConfusion hc
  rcases hde with h | h <;> rw [h] at hT
  · have := min_le_left dc ds; omega
  · have := min_le_right dc ds; omega

/-- NEG (research's NEG nomin): under IOPATH the CHAIN arc alone is not a lower bound. Chain input falls at 100 (high
before), the tap's fall reaches its pin at 110 and is the last input event, arcs dc = 124, ds = 100: the element
falls at 210 < 100 + 124. Every hypothesis of `or_fall_iopath` holds, and its bound (100 + min = 200) does too. -/
theorem iopath_chain_arc_not_bound :
    let c : ℤ → Bool := fun u => decide (u < 100)
    (∀ u, 0 ≤ u → u < 100 → c u = true) ∧ c 110 = false ∧ (110 + 100 : ℤ) < 100 + 124 ∧
      (100 : ℤ) + min 124 100 ≤ 110 + 100 := by
  refine ⟨fun u _ h => by simp [h], by decide, by norm_num, by norm_num⟩

/-- NEG (P3 is needed): a FASTRISE line g0 = LUT1(src) (arc 124), g1 = g0(t - 124) OR src(t - 100). src falls at
1000 but g0 was NOT high when it did (src had dipped earlier, g0 not yet re-risen): g1 falls one tap arc after src,
at 1100, while the chain-forced walk charges 1000 + 124 + min 124 100 = 1224. -/
theorem or_fall_needs_P3 :
    let src : ℤ → Bool := fun u => decide (u < 1000) && decide (980 ≤ u)    -- a 20 ps pulse: high on [980, 1000)
    let g0 : ℤ → Bool := fun t => src (t - 124)
    let g1 : ℤ → Bool := fun t => g0 (t - 124) || src (t - 100)
    g1 1099 = true ∧ g1 1100 = false ∧ (1100 : ℤ) < 1000 + 124 + min 124 100 := by
  refine ⟨by decide, by decide, by norm_num⟩



/-! ## 3. shortest_to_pol's graph, and why its shortest table bounds every real chain -/

/-- The routed graph as `shortest_to_pol` reads it: pins `P`, every weight already read through arc_later (the
corner's MIN in the sign-off). -/
structure PG (P : Type*) where
  /-- every arc that is not a cell's input -> output arc (INTERCONNECT): the polarity is kept -/
  wire : P → P → Option ℤ
  /-- a cell's input pin -> output pin arc (IOPATH) -/
  cell : P → P → Option ℤ
  /-- arc_unateness: some true = +1, some false = -1, none = not in the map (binate, unknown, no INIT, no JSON) -/
  unate : P → P → Option Bool
  /-- fastfall_side_arcs: a FASTFALL tap, refused on a RISE -/
  fallOnly : P → P → Bool
  /-- fastrise_side_arcs: a FASTRISE tap, refused on a FALL -/
  riseOnly : P → P → Bool
  /-- an element's output pin -> the polarity that must come down its chain (true = rise: FASTFALL; false: FASTRISE) -/
  forced : P → Option Bool
  /-- elem_arc: the smallest live input arc into that output -/
  emin : P → ℤ

variable {P : Type*}

/-- The output polarities a cell hop allows from input polarity r (true = rise). -/
def outOK : Option Bool → Bool → Bool → Bool
  | some true, r, r' => r' == r
  | some false, r, r' => r' == !r
  | none, _, _ => true

/-- The (pin, polarity) arc shortest_to_pol relaxes. -/
def polArc (g : PG P) : P × Bool → P × Bool → Option ℤ := fun a b =>
  match g.wire a.1 b.1 with
  | some w => if b.2 = a.2 ∧ (if a.2 then g.fallOnly a.1 b.1 = false else g.riseOnly a.1 b.1 = false)
      then some w else none
  | none => match g.cell a.1 b.1 with
    | some w => if outOK (g.unate a.1 b.1) a.2 b.2 = true
        then some (if g.forced b.1 = some b.2 then g.emin b.1 else w) else none
    | none => none

/-- One step of a real chain of transitions (pin, polarity, time), as the premises give it:
* a WIRE step keeps the polarity (no inverting routing on this part), costs at least its MIN arc (P5), and is not
  through a tap on the transition the tap does not carry (P3 / P3': at an element on its chain-forced polarity the
  chain input is the trigger taken, `or_fall_*` / `and_rise_*`);
* a CELL step follows the unateness (`trigger_exists_up` / `_down`: the chain takes the trigger whose polarity
  matches; a pin not in the map allows both), and costs at least the arc, or at least `emin` at an element on its
  forced polarity (`or_fall_*` / `and_rise_*`, both delay semantics). -/
def RealStep (g : PG P) (a : P × Bool) (ta : ℤ) (b : P × Bool) (tb : ℤ) : Prop :=
  (∃ w, g.wire a.1 b.1 = some w ∧ b.2 = a.2 ∧
      (if a.2 then g.fallOnly a.1 b.1 = false else g.riseOnly a.1 b.1 = false) ∧ ta + w ≤ tb) ∨
  (g.wire a.1 b.1 = none ∧ ∃ w, g.cell a.1 b.1 = some w ∧ outOK (g.unate a.1 b.1) a.2 b.2 = true ∧
      ta + (if g.forced b.1 = some b.2 then g.emin b.1 else w) ≤ tb)

theorem realStep_polArc (g : PG P) (a : P × Bool) (ta : ℤ) (b : P × Bool) (tb : ℤ) (h : RealStep g a ta b tb) :
    ∃ w, polArc g a b = some w ∧ ta + w ≤ tb := by
  rcases h with ⟨w, hw, hr, hs, ht⟩ | ⟨hn, w, hw, hu, ht⟩
  · exact ⟨w, by simp [polArc, hw, hr, hs], ht⟩
  · exact ⟨_, by simp [polArc, hn, hw, hu], ht⟩

/-- A list of real steps. -/
def RealChain (g : PG P) : (P × Bool) × ℤ → List ((P × Bool) × ℤ) → Prop
  | _, [] => True
  | (a, ta), (b, tb) :: rest => RealStep g a ta b tb ∧ RealChain g (b, tb) rest

theorem realChain_chain (g : PG P) : ∀ (s : (P × Bool) × ℤ) (c : List ((P × Bool) × ℤ)), RealChain g s c →
    Chain (polArc g) (fun _ => True) s c
  | _, [], _ => trivial
  | (a, ta), (b, tb) :: rest, ⟨h1, h2⟩ =>
    ⟨realStep_polArc g a ta b tb h1, trivial, realChain_chain g (b, tb) rest h2⟩

/-- **The answer to "what to prove"**: a table relaxed on shortest_to_pol's arcs (its Dijkstra result, the start
(tail, FALL) at 0) bounds every real chain of transitions from the tail's fall to the input's next rise:
L(src, RISE) <= L(tail, FALL) + (t_src - t_tail). The premises are in `RealStep`: P1 (such a chain exists, in its
polarity form: each hop the trigger `trigger_exists_*` provides), P2 (unateness, proved for every INIT:
`tree_down`), P3 / P3' (at forced elements, `or_fall_*` / `and_rise_*`), P5 (arcs). P4 is not used: the polarity law
holds for every transition, glitches included. -/
theorem pol_walk_bound (g : PG P) (L : P × Bool → WithTop ℤ) (hL : Relaxed (polArc g) (fun _ => True) L)
    (s : (P × Bool) × ℤ) (c : List ((P × Bool) × ℤ)) (hc : RealChain g s c) :
    L (lastOf s c).1 ≤ L s.1 + (((lastOf s c).2 - s.2 : ℤ) : WithTop ℤ) :=
  chain_bound (polArc g) (fun _ => True) L hL s c (realChain_chain g s c hc)

/-- The refinement claim: every arc of the polarity walk is an arc of HEAD's blind walk at the same weight, except a
forced element's hop, charged `emin` (at most its own arc). So the patched t_back >= HEAD's minus, for each forced
element on the patched walk, that element's (arc - emin): a sum over the elements crossed, not one spread. -/
theorem polArc_vs_blind (g : PG P) (a b : P × Bool) (w' : ℤ) (h : polArc g a b = some w') :
    g.wire a.1 b.1 = some w' ∨ g.cell a.1 b.1 = some w' ∨
      (∃ w, g.cell a.1 b.1 = some w ∧ g.forced b.1 = some b.2 ∧ w' = g.emin b.1) := by
  unfold polArc at h
  cases hw : g.wire a.1 b.1 with
  | some w =>
    rw [hw] at h; dsimp only at h
    by_cases hc : (b.2 = a.2 ∧ (if a.2 then g.fallOnly a.1 b.1 = false else g.riseOnly a.1 b.1 = false))
    · rw [ite_eq_left_of_eq_true _ _ (eq_true hc)] at h; exact Or.inl (by rw [Option.some.inj h])
    · rw [ite_eq_right_of_eq_false _ _ (eq_false hc)] at h; exact absurd h (by simp)
  | none =>
    rw [hw] at h; dsimp only at h
    cases hc : g.cell a.1 b.1 with
    | none => rw [hc] at h; exact absurd h (by simp)
    | some w =>
      rw [hc] at h; dsimp only at h
      by_cases hu : outOK (g.unate a.1 b.1) a.2 b.2 = true
      · rw [ite_eq_left_of_eq_true _ _ (eq_true hu)] at h
        by_cases hf : g.forced b.1 = some b.2
        · rw [ite_eq_left_of_eq_true _ _ (eq_true hf)] at h; exact Or.inr (Or.inr ⟨w, rfl, hf, (Option.some.inj h).symm⟩)
        · rw [ite_eq_right_of_eq_false _ _ (eq_false hf)] at h; exact Or.inr (Or.inl (by rw [Option.some.inj h]))
      · rw [ite_eq_right_of_eq_false _ _ (eq_false hu)] at h; exact absurd h (by simp)

/-! ## 4. P3 / P3' by the first violation in time; the "no path back" lines -/

/-- The induction of ARGUMENT.md 4(e'), stated with discrete time: if every crossing of a one-sided line at time tau
is sound whenever every crossing before tau is (that is what a passing F / F' row gives, through `pol_walk_bound`, once
each arc is >= 1 ps so the chain's crossings are strictly earlier), then every crossing is sound. -/
theorem first_violation (ok : ℕ → Prop) (step : ∀ τ, (∀ τ' < τ, ok τ') → ok τ) : ∀ τ, ok τ := by
  intro τ
  induction τ using Nat.strong_induction_on with
  | _ n ih => exact step n ih

/-- ARGUMENT.md 4(e), as reachability: a line W whose tail reaches its own input in no way (P3's "no path back")
is crossed by no rule F walk: such a walk would go F's tail ->* W's input, W's input ->* W's tail (crossing W), and
W's tail ->* F's input, while F's input ->* F's tail through F's own line. -/
theorem no_path_back_uncrossed (R : P → P → Prop) (fTail fSrc wSrc wTail : P)
    (hback : ¬ Relation.ReflTransGen R wTail wSrc)
    (hF : Relation.ReflTransGen R fSrc fTail) :
    ¬ (Relation.ReflTransGen R fTail wSrc ∧ Relation.ReflTransGen R wTail fSrc) := by
  rintro ⟨h1, h2⟩
  exact hback (h2.trans (hF.trans h1))

/-! ## 5. The simulator's tie (iverilog specify paths) -/

/-- NEG, measured in iverilog 12 (formal/tools-A/polf/tie.v): o = a | (b & c), specify (a => o) = 100,
(b => o) = 50. At 3000 a rises (the cause: + unate) and b falls (c = 0: b is dead there) IN THE SAME PICOSECOND;
the simulator schedules o's rise at 3000 + 50 = 3050, the delay of the input that fell. The polarity walk reaches
(o, RISE) only through (a, RISE): 3000 + 100 = 3100 > 3050. So under the simulator's tie rule a polarity hop must
be charged at most the smallest arc among inputs that may change in the same instant. -/
theorem iopath_tie_breaks_hop : (3000 : ℤ) + 100 > 3000 + 50 := by norm_num

/-- The fix: a hop charged the smallest live input arc of its output (as elem_arc already does at forced elements)
is a lower bound under the tie rule too: T = te + de with the matching trigger at tc <= te and dmin <= de. -/
theorem iopath_hop_min (tc te de dmin T : ℤ) (hT : T = te + de) (hle : tc ≤ te) (hmin : dmin ≤ de) :
    tc + dmin ≤ T := by omega


end Formal.Signoff.PolWalk
