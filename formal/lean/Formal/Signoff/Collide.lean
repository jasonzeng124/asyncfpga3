import Formal.Signoff.Ix

/-!
# A120 Q2 (research, 2026-12-23 19:55Z): the RAMB18 collision race on bdc's two-port memory (t2p.patch's tree, and
the landed LS pair): a lower bound on port A's read clock -> port B's write clock along the chain

**Problem, plainly.** With the store alone on RAM port B (bd_mem2p), a load and the store of the same word are kept
apart only by the chain. UG473 (A99): with independent port clocks, a read of the word the other port writes returns X
when the two clock edges are closer than 3000 ps. Research asks for a lower bound on the time from the load's port-A
clock edge to the store's port-B clock edge, against 3000 ps, at FAST_MIN.

**The chain** (bdc/mem.py emit_port_2p_arb, cells/rtl/optin/bd_mem2p.v, cells/rtl/bd_latch.v bd_delay). For RAM i of
the port: c_A = port A's ubuf (LUT1) output, the net `ram_clk`, which drives the RAM's CLKARDCLK pin and the head of
the uco line; uco (DCO elements) ends at the RAM's ack; the next port-A request a_req enters usetup (DSETUP elements),
whose tail drives ubuf; port B the same with usetup_b and ubuf_b. For L0(k) / S(k) (and for tm10's L1(k-1) / S(k),
whose chain contains the same pieces):
```
 CLKA(L0) <- c_A(L0) -uco-> ack_i -G1-> a_req(L1) -usetup,ubuf-> c_A(L1) -uco-> ack_i -G2-> b_req(S) -usetup_b,ubuf_b-> c_B(S) -> CLKB(S)
```
G1: the ack's rise to the next port-A request's rise at usetup's head (the ctree join of the RAMs' acks, the arbiter's
A1, L0's station done, its p_req fall, R0's fall, the port's return to zero, R0's next rise for L1; and L1's token).
G2: the ack's rise to the store's request at usetup_b's head (the ctree join, A2, L1's station done, the TOKLINK pipe,
the store station's join and p_req).

**Proved** (times are integers in ps; the cell model is Ix's pin-delay one: a cell's output at t is its LUT function of
each pin's value one fixed arc delay earlier):
1. `fastfall_elem`: bd_delay's FASTFALL element (LUT2 4'h8) is I0 AND I1, from its INIT.
2. `line_rise`: a FASTFALL line (element 0 a buffer, elements 1 .. N - 1 AND(previous, a)) whose input a is low on
   [T0, T) has its output low on [T0 + D, T + D), D the sum of the I0 arc delays: the output's rise comes at least D
   after the input's. No drain premise is needed in this model (`line_rise_any_width`: it holds for a low time of 1 ps).
   `D_mono`: D is at least the sum of the arcs' lower bounds (H_DELAY at FAST_MIN).
3. `collide_bound`: from the step facts of the chain above (each line's rise, the two gaps, the clock wires: port A's
   at its MAXIMUM, port B's at its minimum), CLKB(S) - CLKA(L0) >= 2 DCO + G1 + SU + G2 + SUB + wB - WA.
   `collide_bound_lines`: with only the ORDER of the gaps (G1, G2 >= 0), the bound is the lines and wires alone.
   `collide_bound_any`: the same chain with each leg one walk (Sd = c_A -> ack, Sa = ack -> c_A, Sb = ack -> c_B):
   CLKB(S) - CLKA(L0) >= 2 Sd + Sa + Sb + wB - WA. With every leg a shortest walk over EVERY arc (FASTFALL side arcs
   included), this needs no line-rise argument: a FASTFALL element's rise waits on BOTH its pins (Ix.delay_waits), so
   the side arc is itself a waiting step of the rise, and Ix.chain_bound applies. It is the bound that needs no premise
   about how long a line's input stayed low.
4. `pair_bound`: the landed LS pair (BDC_MEM_2PORT: one load, then its store) has one uco line in the chain:
   CLKB(S) - CLKA(L) >= DCO + G2 + SUB + wB - WA. `tree_minus_pair`: the tree's bound exceeds the pair's by
   DCO + G1 + SU, a whole port-A access.
5. `nochain_no_bound` (negative control): without the store's token (G2's step), every other step fact holds with
   CLKB(S) = CLKA(L0): no bound at all.

**What the gap terms need** (not in this file): G1 and G2 are lower bounds only if a WAITING chain of the real events
exists (Ix.chain_bound: then any shortest walk over a table holding its arcs is at most the real time). G2's steps are
truth-table waits (Ix.c2_waits for the ack join, station_waits for done and p_req, link_ctl_waits / c2_waits for the
TOKLINK pipe and the store's join). G1 crosses the arbiter's R0, an OR whose rise does not wait on its truth table: it
needs A118's preconditions (q held by A0, the grant settled). `collide_bound_lines` needs only the order, which the
4-phase handshake on (R0, A0) and on the chain gives.

**NOT covered:** that the routed netlist's lines and gaps are these (read from the route by untrusted Python,
formal/tools-A/collide/); silicon's pulse filtering, which could let a FASTFALL line whose input was low too briefly
rise early (outside the pin-delay model; the route check reports the input's low time against the line's fall);
whether UG473's 3000 ps is the right number for this fabric (the datasheet's, not measured); the RAM's internal
timing; the host slot (never concurrent: the bench).
-/

namespace Formal.Signoff.Collide

open Formal.Signoff.Ix

/-- bd_delay's FASTFALL element (LUT2 INIT 4'h8; I0 the element before, I1 the line's input) is I0 AND I1. -/
theorem fastfall_elem : ∀ x y : Bool, lut 2 0x8 (fun i => if i.val = 0 then x else y) = (x && y) := by
  decide

/-- Partial sums of the I0 arc delays along a line. -/
def D (e : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | i + 1 => D e i + e i

/-- **A FASTFALL line's rise.** Element 0 is a buffer of the input `a` (arc `e 0`); element i ≥ 1 is AND(element
i - 1's output, a) with arcs `e i` (I0) and `f i` (I1). If `a` is low on [T0, T), the output of element i - 1, `s i`,
is low on [T0 + D e i, T + D e i). -/
theorem line_rise (N : ℕ) (e f : ℕ → ℤ) (a : ℤ → Bool) (s : ℕ → ℤ → Bool)
    (h1 : ∀ t, s 1 t = a (t - e 0))
    (hs : ∀ i, 1 ≤ i → i < N → ∀ t, s (i + 1) t = (s i (t - e i) && a (t - f i)))
    (T0 T : ℤ) (hlow : ∀ t, T0 ≤ t → t < T → a t = false) :
    ∀ i, 1 ≤ i → i ≤ N → ∀ t, T0 + D e i ≤ t → t < T + D e i → s i t = false := by
  intro i
  induction i with
  | zero => intro h; omega
  | succ i ih =>
    intro _ hiN t hlo hhi
    rcases Nat.eq_zero_or_pos i with h0 | hpos
    · subst h0
      simp only [D] at hlo hhi
      rw [h1]; exact hlow _ (by omega) (by omega)
    · rw [hs i hpos (by omega)]
      simp only [D] at hlo hhi
      rw [ih hpos (by omega) (t - e i) (by omega) (by omega)]
      rfl

/-- The same with a low time of 1 ps: in the pin-delay model the bound needs no drain time. -/
theorem line_rise_any_width (N : ℕ) (e f : ℕ → ℤ) (a : ℤ → Bool) (s : ℕ → ℤ → Bool)
    (h1 : ∀ t, s 1 t = a (t - e 0))
    (hs : ∀ i, 1 ≤ i → i < N → ∀ t, s (i + 1) t = (s i (t - e i) && a (t - f i)))
    (T : ℤ) (hlow : a (T - 1) = false) (hN : 1 ≤ N) : s N (T - 1 + D e N) = false :=
  line_rise N e f a s h1 hs (T - 1) T (fun t h1' h2' => by rw [show t = T - 1 by omega]; exact hlow) N hN
    (Nat.le_refl N) _ (by omega) (by omega)

/-- The line's delay is at least the sum of its arcs' lower bounds. -/
theorem D_mono (e m : ℕ → ℤ) (hm : ∀ i, m i ≤ e i) : ∀ i, D m i ≤ D e i
  | 0 => le_refl _
  | i + 1 => by simp only [D]; have := D_mono e m hm i; have := hm i; omega

/-- The events of one same-word pair on a two-port tree, in ps: port A's clock net `cA0` (the earlier load's edge) and
its pin `pA`; the RAM's ack `kA0`; the next port-A request at usetup's head `rA1`; port A's clock net for that access
`cA1` and its ack `kA1`; the store's request at usetup_b's head `rB`; port B's clock net `cB` and pin `pB`. -/
structure Ev where
  cA0 : ℤ
  pA : ℤ
  kA0 : ℤ
  rA1 : ℤ
  cA1 : ℤ
  kA1 : ℤ
  rB : ℤ
  cB : ℤ
  pB : ℤ

/-- The step facts, with the route's numbers: each line's rise (`line_rise` at the route's lower bounds), the gaps,
port A's clock wire at its maximum and port B's at its minimum. -/
structure Steps (v : Ev) (DCO G1 SU G2 SUB WA WB : ℤ) : Prop where
  dco0 : v.cA0 + DCO ≤ v.kA0
  g1   : v.kA0 + G1 ≤ v.rA1
  su   : v.rA1 + SU ≤ v.cA1
  dco1 : v.cA1 + DCO ≤ v.kA1
  g2   : v.kA1 + G2 ≤ v.rB
  sub  : v.rB + SUB ≤ v.cB
  wa   : v.pA ≤ v.cA0 + WA
  wb   : v.cB + WB ≤ v.pB

/-- **The collision distance on the tree.** -/
theorem collide_bound (v : Ev) (DCO G1 SU G2 SUB WA WB : ℤ) (h : Steps v DCO G1 SU G2 SUB WA WB) :
    2 * DCO + G1 + SU + G2 + SUB + WB - WA ≤ v.pB - v.pA := by
  have := h.dco0; have := h.g1; have := h.su; have := h.dco1; have := h.g2; have := h.sub; have := h.wa
  have := h.wb; omega

/-- With only the order of the gaps (G1, G2 ≥ 0): the lines and the wires alone. -/
theorem collide_bound_lines (v : Ev) (DCO G1 SU G2 SUB WA WB : ℤ) (h : Steps v DCO G1 SU G2 SUB WA WB)
    (h1 : 0 ≤ G1) (h2 : 0 ≤ G2) : 2 * DCO + SU + SUB + WB - WA ≤ v.pB - v.pA := by
  have := collide_bound v DCO G1 SU G2 SUB WA WB h; omega

/-- **The same chain, one walk per leg** (the bound that needs no line-rise argument; an instance of `collide_bound`
with the request events taken at the clock nets). -/
theorem collide_bound_any (cA0 pA kA0 cA1 kA1 cB pB Sd Sa Sb WA WB : ℤ) (h0 : cA0 + Sd ≤ kA0) (ha : kA0 + Sa ≤ cA1)
    (h1 : cA1 + Sd ≤ kA1) (hb : kA1 + Sb ≤ cB) (hwa : pA ≤ cA0 + WA) (hwb : cB + WB ≤ pB) :
    2 * Sd + Sa + Sb + WB - WA ≤ pB - pA := by
  have := collide_bound ⟨cA0, pA, kA0, cA1, cA1, kA1, cB, cB, pB⟩ Sd Sa 0 Sb 0 WA WB
    ⟨h0, ha, by simp, h1, hb, by simp, hwa, hwb⟩
  omega

/-- The window: a route whose bound is at least 3000 ps keeps the two edges at least 3000 ps apart. -/
theorem clears (v : Ev) (DCO G1 SU G2 SUB WA WB : ℤ) (h : Steps v DCO G1 SU G2 SUB WA WB)
    (hw : 3000 ≤ 2 * DCO + G1 + SU + G2 + SUB + WB - WA) : 3000 ≤ v.pB - v.pA := by
  have := collide_bound v DCO G1 SU G2 SUB WA WB h; omega

/-- The landed LS pair (one load, then its store, BDC_MEM_2PORT): one uco line between the edges. -/
theorem pair_bound (cA pA kA rB cB pB DCO G2 SUB WA WB : ℤ) (hd : cA + DCO ≤ kA) (hg : kA + G2 ≤ rB)
    (hs : rB + SUB ≤ cB) (hwa : pA ≤ cA + WA) (hwb : cB + WB ≤ pB) : DCO + G2 + SUB + WB - WA ≤ pB - pA := by
  omega

/-- The tree's bound exceeds the pair's by a whole port-A access (DCO + G1 + SU). -/
theorem tree_minus_pair (DCO G1 SU G2 SUB WA WB : ℤ) :
    (2 * DCO + G1 + SU + G2 + SUB + WB - WA) - (DCO + G2 + SUB + WB - WA) = DCO + G1 + SU := by
  ring

/-- **Negative control: no token, no bound.** Drop the store's wait for the load's completion (G2's step): every other
step fact holds with port B's edge at the same instant as port A's (lines of 1000 ps, wires of 0). -/
theorem nochain_no_bound :
    ∃ v : Ev, v.cA0 + 1000 ≤ v.kA0 ∧ v.kA0 ≤ v.rA1 ∧ v.rA1 + 1000 ≤ v.cA1 ∧ v.cA1 + 1000 ≤ v.kA1 ∧
      v.rB + 1000 ≤ v.cB ∧ v.pA ≤ v.cA0 ∧ v.cB ≤ v.pB ∧ v.pB = v.pA ∧ v.rB < v.kA1 :=
  ⟨⟨1000, 1000, 2000, 2000, 3000, 4000, 0, 1000, 1000⟩, by decide⟩

end Formal.Signoff.Collide
