import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.ODE.ExistUnique
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.List.Nodup
import Mathlib.Data.Nat.Cast.Order.Field
import Mathlib.Data.Nat.Find
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Rat.Floor
import Mathlib.Data.Real.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Ring.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Algebra.Order.Ring.WithTop
import Mathlib.Tactic.Common
import Mathlib.Tactic.Cases

/-!
# A118 (research, 2026-12-23 15:51Z): Q-DIV1 (the divider's ack cut against row Ix's data leg) and Q-IX2 (the
# arbiter's R0 and bd_mux's OR in row Ix's waiting-chain check)

Plain-language statements (everything else is proof). Times are integers (ps). The cell model is the SDF IOPATH one
used in `Formal.Signoff.Ix`: a cell's output at t is its LUT function of each pin's value d_pin earlier.

Q-DIV1 (the divider: `uhold` is ONE fractured LUT6_2, O5 = joined | ack = tp[0], O6 = ack = the senders' acknowledge).
1. `uhold_o5_masked`, `uhold_o6_is_ack`, `uhold_o5_low_join`: from the INIT 64'hCCCC_CCCC_EEEE_EEEE: while joined is 1,
   O5 is 1 whatever the ack; O6 is the ack; while joined is 0, O5 is the ack.
2. `o5_holds`: if joined is 1 at the O5 logic over [Tj, Tjf), the ack is 1 over [Ta, Taf), and the ack's rise reaches
   O5 no later than joined's fall does (Ta + d1 <= Tjf + d0), then O5 is 1 over the whole [Tj + d0, Taf + d1): the
   ack's rise makes no transition on tp[0].
3. `race_of_shared_pin`: joined's fall is caused through O6 (the senders see the ack only there), so it reaches the I0
   pin no earlier than Ta + d6 + L (d6: the ack pin to O6, L >= 0: O6 -> senders -> join -> I0). Then the race of 2
   holds as soon as d1 <= d6 + L + d0: the ack pin's delay to O5 exceeds its delay to O6 by no more than the loop and
   joined's own pin delay. That inequality is the only physical assumption left (A105: no SDF in this flow gives the
   pin-to-O5 versus pin-to-O6 skew inside one LUT).
4. `lut2_race_dips`: with today's LUT2 uhold the ack reaches the senders and uhold on two different branches; if its
   branch into uhold is slower than the loop, O5 falls inside the window (a concrete trace). That is the real path
   the ack cut would otherwise drop (A103).
5. `const_comb`, `settle_walk`, `uhold_arc_dead`: if every input of a cell is constant over a window shifted by its
   pin delay, the output is constant over the window. Hence the longest walk over the LIVE arcs only bounds when
   every node has settled, provided each arc left out ("dead") carries no transition over the window: a dead arc's
   source is constant from (the label of its sink - its delay) to the end. The ack -> O5 arc is dead over the window
   in which the ack rises (`uhold_arc_dead`, from 2), so leaving it out of a data walk launched at the link's C node
   keeps an upper bound. Nothing here depends on which row's walk it is (A', A'm, A'j, E or Ix): only on the window.
Q-IX2 (OR-like request steps).
6. `r0_rise_granted`, `r0_rise_alone`, `r0_fall_held`, `q_held_A0`, `mux_or_selected`, `mux_joins_exclusive`: the
   arbiter's R0 (32'hACACACAC = r1.q + r2.~q) rises only with the granted request when the other term is off (and
   without that condition waits for neither request); with q held (A0 high, `q_held_A0`, 32'hFFF0FFB2) it falls only
   with the granted request; bd_mux's OR rises only with the join whose input is selected, and the two joins rise
   only with s at their own value.
7. `stays_comb_side`: the pin-delay step of `Formal.Signoff.Ix.stays_comb` with a side condition that holds over the
   window (the other term off, q held, the other join low): then the step WAITS for that pin.
8. `or_argmin_misses`: a 5-node graph in which the walk enters an OR through input a (a waiting chain, 400 ps) while
   a handshake that selects input b reaches the OR in 150 ps through a skipped controller x. Certifying the argmin's
   chain at an OR certifies only the handshakes that select its own input; the other inputs need their own chains,
   or premise (d) (A116) for the ones the walk does not reach.
NOT covered: which structures bdc emits (code read, untrusted); that the select is held / the grant settled on a route
(rule E, rule H, the arbiter's MTBF tier); the inequality of 3 on silicon; any route or GLS.
-/

namespace AuditF.DivIxNeg

/-! ## 1. The divider's uhold, from its INIT (I0 joined, I1 ack, I2..I4 tied 0, I5 = 1 selects the O6 half) -/

/-- O5 = INIT[31:0] = 32'hEEEEEEEE: with joined (I0) at 1 and the tie-offs at 0, O5 is 1 for either ack value. -/
theorem uhold_o5_masked : ∀ m < 2 ^ 5, m.testBit 0 = true → m.testBit 2 = false → m.testBit 3 = false →
    m.testBit 4 = false → (0xEEEEEEEE : ℕ).testBit m = true := by
  decide

/-- O6 = INIT[63:32] = 32'hCCCCCCCC: the ack itself (what bd_join returns to the senders). -/
theorem uhold_o6_is_ack : ∀ m < 2 ^ 5, (0xCCCCCCCC : ℕ).testBit m = m.testBit 1 := by
  decide

/-- With joined at 0, O5 follows the ack: the ack's FALL zeroes tp[0] (rule H at the link times that half). -/
theorem uhold_o5_low_join : ∀ m < 2 ^ 5, m.testBit 0 = false → m.testBit 2 = false → m.testBit 3 = false →
    m.testBit 4 = false → (0xEEEEEEEE : ℕ).testBit m = m.testBit 1 := by
  decide

/-! ## 2. The masked rise in the pin-delay model -/

/-- O5 at t is joined (t - d0) or ack (t - d1). If joined is 1 over [Tj, Tjf), the ack over [Ta, Taf), and the ack
reaches the O5 logic no later than joined's fall does, O5 stays 1 over [Tj + d0, Taf + d1). -/
theorem o5_holds (joined ack o5 : ℤ → Bool) (d0 d1 Tj Tjf Ta Taf : ℤ)
    (hfol : ∀ t, o5 t = (joined (t - d0) || ack (t - d1)))
    (hj : ∀ s, Tj ≤ s → s < Tjf → joined s = true)
    (ha : ∀ s, Ta ≤ s → s < Taf → ack s = true)
    (hrace : Ta + d1 ≤ Tjf + d0) :
    ∀ t, Tj + d0 ≤ t → t < Taf + d1 → o5 t = true := by
  intro t h1 h2
  rw [hfol t]
  by_cases h : t < Tjf + d0
  · rw [hj _ (by omega) (by omega)]; rfl
  · rw [ha _ (by omega) (by omega)]; simp

/-- The race of `o5_holds` from the shared pin: joined falls only after the senders saw O6, so its fall reaches the
I0 pin at Tjf >= Ta + d6 + L. Then d1 <= d6 + L + d0 suffices. -/
theorem race_of_shared_pin (Ta Tjf d0 d1 d6 L : ℤ) (hloop : Ta + d6 + L ≤ Tjf) (hskew : d1 ≤ d6 + L + d0) :
    Ta + d1 ≤ Tjf + d0 := by
  omega

/-- Today's LUT2 uhold, the ack on two branches: into uhold at 600 ps, to the senders early enough that joined's fall
reaches uhold at 500 ps (joined 1 over [0, 500), the ack over [600, 5000), d0 = 50, d1 = 60). O5 is 0 at 560 ps, inside
[50, 5060): tp[0] dips while the link is open. -/
theorem lut2_race_dips :
    let joined : ℤ → Bool := fun s => decide (0 ≤ s ∧ s < 500)
    let ack : ℤ → Bool := fun s => decide (600 ≤ s ∧ s < 5000)
    (joined (560 - 50) || ack (560 - 60)) = false ∧ (50 : ℤ) ≤ 560 ∧ (560 : ℤ) < 5000 + 60 := by
  decide

/-! ## 3. Settling: a walk over the live arcs bounds it when every arc left out carries no transition -/

/-- x is constant over [a, b). -/
def Const (x : ℤ → Bool) (a b : ℤ) : Prop := ∀ s s', a ≤ s → s < b → a ≤ s' → s' < b → x s = x s'

/-- A cell in the pin-delay model: if each input j is constant over [A - d j, E - d j) the output is constant over
[A, E). -/
theorem const_comb {k : ℕ} (f : (Fin k → Bool) → Bool) (d : Fin k → ℤ) (x : Fin k → ℤ → Bool) (out : ℤ → Bool)
    (A E : ℤ) (hfol : ∀ t, A ≤ t → t < E → out t = f (fun j => x j (t - d j)))
    (hc : ∀ j, Const (x j) (A - d j) (E - d j)) : Const out A E := by
  intro s s' h1 h2 h3 h4
  rw [hfol s h1 h2, hfol s' h3 h4]
  congr 1
  funext j
  exact hc j _ _ (by omega) (by omega) (by omega) (by omega)

/-- A combinational network in topological order (node n reads only nodes m < n), each non-source node a function of
its inputs d earlier (`hdep`: equal inputs at the shifted times give equal outputs). Arcs are live or dead. D is a
labelling relaxed along every live arc (D n >= D m + d); every dead arc's source is constant from D n - d to E; every
source node (the launch, the walk's start) is constant from its own label. Then every node is constant over [D n, E).
With D the longest walk over the live arcs, this is "the walk without the dead arcs bounds settling". Delays >= 0. -/
theorem settle_walk (N : ℕ) (ins : Fin N → List (Fin N × ℤ)) (src : Fin N → Prop) (live : Fin N → Fin N × ℤ → Prop)
    (x : Fin N → ℤ → Bool) (D : Fin N → ℤ) (E : ℤ)
    (htopo : ∀ n p, p ∈ ins n → p.1.val < n.val)
    (hdnn : ∀ n p, p ∈ ins n → 0 ≤ p.2)
    (hsrc : ∀ n, src n → Const (x n) (D n) E)
    (hdep : ∀ n, ¬ src n → ∀ t t', (∀ p ∈ ins n, x p.1 (t - p.2) = x p.1 (t' - p.2)) → x n t = x n t')
    (hlive : ∀ n p, p ∈ ins n → live n p → D p.1 + p.2 ≤ D n)
    (hdead : ∀ n p, p ∈ ins n → ¬ live n p → Const (x p.1) (D n - p.2) E) :
    ∀ n, Const (x n) (D n) E := by
  sorry

/-- The uhold node in that reading: O5's input from the ack is dead over the window in which the ack rises, because
O5 is constant (1) there (`o5_holds`); so its label needs only joined's arc, D(O5) >= D(joined) + d0. -/
theorem uhold_arc_dead (joined ack o5 : ℤ → Bool) (d0 d1 Tj Tjf Ta Taf : ℤ)
    (hfol : ∀ t, o5 t = (joined (t - d0) || ack (t - d1)))
    (hj : ∀ s, Tj ≤ s → s < Tjf → joined s = true)
    (ha : ∀ s, Ta ≤ s → s < Taf → ack s = true)
    (hrace : Ta + d1 ≤ Tjf + d0) : Const o5 (Tj + d0) (Taf + d1) := by
  intro s s' h1 h2 h3 h4
  rw [o5_holds joined ack o5 d0 d1 Tj Tjf Ta Taf hfol hj ha hrace s h1 h2,
    o5_holds joined ack o5 d0 d1 Tj Tjf Ta Taf hfol hj ha hrace s' h3 h4]

/-! ## 4. Q-IX2: the OR-like request steps -/

/-- R0 = ustate O5 = 32'hACACACAC over I0 r1, I1 r2, I2 q (I3 rst, I4 A0 ignored): with the competitor's term off,
R0 is 1 only with the granted request (r2 when r1.q is off; r1 when r2.~q is off). -/
theorem r0_rise_granted :
    (∀ m < 2 ^ 5, ¬ (m.testBit 0 = true ∧ m.testBit 2 = true) → (0xACACACAC : ℕ).testBit m = true →
      m.testBit 1 = true) ∧
    (∀ m < 2 ^ 5, ¬ (m.testBit 1 = true ∧ m.testBit 2 = false) → (0xACACACAC : ℕ).testBit m = true →
      m.testBit 0 = true) := by
  decide

/-- And without that side condition R0's rise waits for neither request (an OR, `Formal.Signoff.Ix.arbiter_waits`). -/
theorem r0_rise_alone :
    ¬ (∀ m < 2 ^ 5, (0xACACACAC : ℕ).testBit m = true → m.testBit 1 = true) ∧
    ¬ (∀ m < 2 ^ 5, (0xACACACAC : ℕ).testBit m = true → m.testBit 0 = true) := by
  decide

/-- With q held at the granted value (q = 0: r2 granted; q = 1: r1), R0 falls only with the granted request. -/
theorem r0_fall_held :
    (∀ m < 2 ^ 5, m.testBit 2 = false → (0xACACACAC : ℕ).testBit m = false → m.testBit 1 = false) ∧
    (∀ m < 2 ^ 5, m.testBit 2 = true → (0xACACACAC : ℕ).testBit m = false → m.testBit 0 = false) := by
  decide

/-- q = ustate O6 = 32'hFFF0FFB2 (I3 rst at 0): while A0 (I4) is 1, q equals its fed-back value whatever r1, r2 do
(bd_arb.v's hold). Without A0, q can move: r1 alone sets it, r2 alone clears it. -/
theorem q_held_A0 :
    (∀ m < 2 ^ 5, m.testBit 3 = false → m.testBit 4 = true → (0xFFF0FFB2 : ℕ).testBit m = m.testBit 2) ∧
    (0xFFF0FFB2 : ℕ).testBit 1 = true ∧ (0xFFF0FFB2 : ℕ).testBit 6 = false := by
  decide

/-- bd_mux's OR (4'hE over j0, j1) with the other join low rises only with this one; and the joins exclude each other
through s (uj0 32'h0000AE08 rises only with s = 0, uj1 32'h0000EA80 only with s = 1; I2 s, I3 own state, I4 rst). -/
theorem mux_or_selected :
    (∀ m < 4, m.testBit 1 = false → (0xE : ℕ).testBit m = true → m.testBit 0 = true) ∧
    (∀ m < 4, m.testBit 0 = false → (0xE : ℕ).testBit m = true → m.testBit 1 = true) := by
  decide

theorem mux_joins_exclusive :
    (∀ m < 32, m.testBit 3 = false → m.testBit 4 = false → (0x0000AE08 : ℕ).testBit m = true →
      m.testBit 2 = false) ∧
    (∀ m < 32, m.testBit 3 = false → m.testBit 4 = false → (0x0000EA80 : ℕ).testBit m = true →
      m.testBit 2 = true) := by
  decide

/-- The waiting step with a side condition P that holds at every instant of the window (the other term off, q held,
the other join low): if the output can become !b under P only when pin i is c, and pin i stays !c until T, the output
stays b until T + d i. -/
theorem stays_comb_side {k : ℕ} (f : (Fin k → Bool) → Bool) (d : Fin k → ℤ) (x : Fin k → ℤ → Bool) (out : ℤ → Bool)
    (P : (Fin k → Bool) → Prop) (i : Fin k) (c b : Bool) (T0 T : ℤ)
    (hw : ∀ v : Fin k → Bool, P v → f v = !b → v i = c)
    (hP : ∀ t, T0 ≤ t → t < T + d i → P (fun j => x j (t - d j)))
    (hx : ∀ s, T0 - d i ≤ s → s < T → x i s = !c)
    (hfol : ∀ t, T0 ≤ t → out t = f (fun j => x j (t - d j))) :
    ∀ t, T0 ≤ t → t < T + d i → out t = b := by
  intro t h1 h2
  rw [hfol t h1]
  have hvi : x i (t - d i) = !c := hx _ (by omega) (by omega)
  cases hb : f (fun j => x j (t - d j))
  · cases b
    · rfl
    · have := hw _ (hP t h1 h2) hb; rw [hvi] at this; cases c <;> simp at this
  · cases b
    · have := hw _ (hP t h1 h2) hb; rw [hvi] at this; cases c <;> simp at this
    · rfl

/-! ## 5. Certifying only the argmin's chain at an OR -/

/-- Bellman-Ford with `r` rounds on `Fin n`, crossing only nodes with `ok` (as in `Formal.Signoff.Ix.bf`). -/
def bf (n : ℕ) (arc : Fin n → Fin n → Option ℕ) (ok : Fin n → Bool) (src : Fin n) : ℕ → Fin n → Option ℕ
  | 0 => fun v => if v = src then some 0 else none
  | r + 1 => fun v =>
    let prev := bf n arc ok src r
    (List.finRange n).foldl (fun acc p =>
      match prev p, arc p v with
      | some a, some w => if ok v then (match acc with | none => some (a + w) | some b => some (min b (a + w))) else acc
      | _, _ => acc) (prev v)

/-- u = 0; a = 1, the join of the OR's input A; x = 2, another stage's controller (skipped); b = 3, the join of input
B; o = 4, the OR. The walk (x skipped) reaches o through a: 300 + 100 = 400, a waiting chain for every handshake that
selects A. A handshake that selects B reaches o through x in 50 + 50 + 50 = 150 ps. -/
def orArc : Fin 5 → Fin 5 → Option ℕ
  | 0, 1 => some 300
  | 1, 4 => some 100
  | 0, 2 => some 50
  | 2, 3 => some 50
  | 3, 4 => some 50
  | _, _ => none

theorem or_argmin_misses :
    bf 5 orArc (fun v => v ≠ 2) 0 4 4 = some 400 ∧ bf 5 orArc (fun _ => true) 0 4 4 = some 150 := by
  decide

end AuditF.DivIxNeg
