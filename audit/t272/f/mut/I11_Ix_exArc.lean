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

/-!
# A116 (research, 2026-12-23 11:11Z Q-IX1 and 11:17Z Q-A115-1): when a shortest walk lower-bounds one leg of a
# handshake; which pins of the frozen request cells a transition waits for; the patch's fallback; ignored LUT pins

Row Ix (research/tools/corner_audit.py rule_i_cross) bounds w's close from below by three shortest walks (u+ -> w+,
w+ -> u-, u- -> w-). Helper ixrow's patch (research/data/signoff/ixrow/ixrow.patch) takes the rise leg over the
rise-only table and the fall leg over the fall-only table, crosses no other latch-enabling controller and no latch, and
falls back to the unrestricted tables only when NO walk reaches w. Research asks whether that is still a lower bound.

Plain-language statements (everything else is proof). Times are integers (ps); the cell model is the SDF IOPATH one:
a cell's output at t is its LUT function of each pin's value d_pin earlier (`stays_state`, `stays_comb`).
1. `Needs k init fix i c b`: in a LUT's truth table, with the pins of `fix` held (reset off, tie-offs, a C-element's
   own state pin at its present value b), the output can become !b only when pin i is c. b = false: the RISE needs
   pin i at c; b = true: the FALL needs it. `decide` evaluates it on the INIT.
2. `stays_state` / `stays_comb`: if the output can become !b only when pin i is c, and pin i stays !c until T, then the
   output stays b until T + d_i. So the output's transition comes at least d_i after pin i's: the step "waits".
3. `chain_bound`: take the real events of one leg as a chain of steps, each waiting on the one before through an arc
   of the walk's table whose weight is at most the real step, through nodes the walk may cross. Then any shortest-walk
   labelling (relaxed along the table) is at most the real time from the first event to the last. Nodes may repeat
   (Q-IX1 4).
4. `fallback_misses`: a 4-node graph whose only waiting chain u -> x -> w (200 ps) crosses a skipped controller x, and a
   walk u -> a -> w (6000 ps) that is not a waiting chain. With x skipped the walk gives 6000, and the patch's fallback
   is not taken because a walk exists. So the patch is sound only if a WAITING chain avoids the skip set; "some walk
   avoids it" is not enough.
5. The frozen cells, from their INITs (`c2_waits` ... `arbiter_waits`): every C-element (bd_c2 / c3 / c4, the link
   controller, bd_mux's joins, the station's done, the arbiter's state) waits on its request pins for both edges; the
   link controller's c_next pin is inverting; the steer's halves, bd_mux's joins on ctl_req, the station's p_req, and
   the FASTFALL / gated elements do NOT wait for a request pin on the FALL; an OR of requests (bd_merge, bd_mux, the
   arbiter's R0) and the FASTRISE element do NOT wait on the RISE. Those steps hold only with a protocol fact (a select
   held, inputs exclusive, a line drained), not by the truth table.
6. `ignored_pin` / `preq_ignores_pack` (Q-A115-1): in the pin-delay model a pin the function ignores changes nothing,
   so dropping its arc from a walk is exact in that model; the station's p_req (O5) ignores p_ack. Whether silicon
   glitches on such a pin is outside the model.
NOT covered: which structures bdc emits between two link stages (that is read from bdc/emit.py, untrusted); timing
side conditions (rule F's flush, rule E's select, the merge's exclusivity) beyond naming them; silicon.
-/

namespace Formal.Signoff.Ix

/-! ## 1. A LUT from its INIT -/

/-- The LUT address of an input vector, pin 0 (Xilinx I0) the low bit. -/
def idx : (k : ℕ) → (Fin k → Bool) → ℕ
  | 0, _ => 0
  | k + 1, v => (if v 0 then 1 else 0) + 2 * idx k (fun i => v i.succ)

theorem testBit_idx : ∀ (k : ℕ) (v : Fin k → Bool) (i : Fin k), (idx k v).testBit i = v i
  | 0, _, i => i.elim0
  | k + 1, v, i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · simp only [idx, Fin.val_zero, Nat.testBit_zero]
      cases v 0 <;> simp
    · simp only [idx, Fin.val_succ, Nat.testBit_succ]
      have h : ((if v 0 then 1 else 0) + 2 * idx k (fun i => v i.succ)) / 2 = idx k (fun i => v i.succ) := by
        split <;> omega
      rw [h, testBit_idx k]

theorem idx_lt : ∀ (k : ℕ) (v : Fin k → Bool), idx k v < 2 ^ k
  | 0, _ => by simp [idx]
  | k + 1, v => by
    have := idx_lt k (fun i => v i.succ)
    simp only [idx, pow_succ]
    split <;> omega

/-- The LUT's function: the INIT bit at the input vector's address. -/
def lut (k init : ℕ) (v : Fin k → Bool) : Bool := init.testBit (idx k v)

/-- `Needs k init fix i c b`: with the pins `fix` names held at their values (reset off, tie-offs, and for a cell with
its own loop the state pin at its present value b), the output can be `!b` only if pin i is c. Decided on the 2^k
addresses of the truth table. -/
def Needs (k init : ℕ) (fix : Fin k → Option Bool) (i : Fin k) (c b : Bool) : Prop :=
  ∀ m < 2 ^ k, (∀ j : Fin k, ∀ e : Bool, fix j = some e → m.testBit j = e) → init.testBit m = !b → m.testBit i = c

instance (k init : ℕ) (fix : Fin k → Option Bool) (i : Fin k) (c b : Bool) : Decidable (Needs k init fix i c b) := by
  unfold Needs; infer_instance

theorem needs_fn {k init : ℕ} {fix : Fin k → Option Bool} {i : Fin k} {c b : Bool} (h : Needs k init fix i c b)
    (v : Fin k → Bool) (hv : ∀ j e, fix j = some e → v j = e) (hf : lut k init v = !b) : v i = c := by
  have := h (idx k v) (idx_lt k v) (fun j e he => by rw [testBit_idx]; exact hv j e he) hf
  rwa [testBit_idx] at this

/-! ## 2. The pin-delay model (the SDF IOPATH model): the output at t is the function of each pin's value d_j earlier -/

/-- A cell with its own loop (a C-element): its state pin q reads its output, d q ≥ 1. If its output can turn !b only
when pin i is c, and pin i stays !c until T, then the output stays b until T + d i. b = false: the RISE waits for pin i;
b = true: the FALL waits for pin i. -/
theorem stays_state {k : ℕ} (f : (Fin k → Bool) → Bool) (d : Fin k → ℤ) (x : Fin k → ℤ → Bool) (out : ℤ → Bool)
    (fix : Fin k → Option Bool) (q i : Fin k) (c b : Bool) (T0 T : ℤ)
    (hw : ∀ v : Fin k → Bool, (∀ j e, fix j = some e → v j = e) → f v = !b → v i = c)
    (hfq : fix q = some b) (hdq : 1 ≤ d q) (hxq : ∀ s, x q s = out s)
    (hties : ∀ j e, j ≠ q → fix j = some e → ∀ s, x j s = e)
    (hpre : ∀ t, T0 - d q ≤ t → t < T0 → out t = b)
    (hx : ∀ s, T0 - d i ≤ s → s < T → x i s = !c)
    (hfol : ∀ t, T0 ≤ t → out t = f (fun j => x j (t - d j))) :
    ∀ t, T0 - d q ≤ t → t < T + d i → out t = b := by
  have step : ∀ n : ℕ, ∀ t, T0 ≤ t → t < T0 + n → t < T + d i → out t = b := by
    intro n
    induction n with
    | zero => intro t h1 h2; push_cast at h2; omega
    | succ n ih =>
      intro t h1 h2 h3
      rw [hfol t h1]
      set v : Fin k → Bool := fun j => x j (t - d j)
      have hvq : v q = b := by
        show x q (t - d q) = b
        rw [hxq]
        by_cases hlt : t - d q < T0
        · exact hpre _ (by omega) hlt
        · exact ih _ (by omega) (by push_cast at h2 ⊢; omega) (by omega)
      have hvi : v i = !c := hx _ (by omega) (by omega)
      have hv : ∀ j e, fix j = some e → v j = e := by
        intro j e he
        by_cases hj : j = q
        · subst hj; rw [hfq] at he; cases he; exact hvq
        · exact hties j e hj he _
      cases hb : f v
      · cases b
        · rfl
        · have := hw v hv hb; rw [hvi] at this; cases c <;> simp at this
      · cases b
        · have := hw v hv hb; rw [hvi] at this; cases c <;> simp at this
        · rfl
  intro t h1 h2
  by_cases hlt : t < T0
  · exact hpre t h1 hlt
  · exact step ((t - T0).toNat + 1) t (by omega) (by omega) h2

/-- The same for a cell with no loop (a LUT1 buffer, a delay element, a steer half, an OR). -/
theorem stays_comb {k : ℕ} (f : (Fin k → Bool) → Bool) (d : Fin k → ℤ) (x : Fin k → ℤ → Bool) (out : ℤ → Bool)
    (fix : Fin k → Option Bool) (i : Fin k) (c b : Bool) (T0 T : ℤ)
    (hw : ∀ v : Fin k → Bool, (∀ j e, fix j = some e → v j = e) → f v = !b → v i = c)
    (hties : ∀ j e, fix j = some e → ∀ s, x j s = e)
    (hx : ∀ s, T0 - d i ≤ s → s < T → x i s = !c)
    (hfol : ∀ t, T0 ≤ t → out t = f (fun j => x j (t - d j))) :
    ∀ t, T0 ≤ t → t < T + d i → out t = b := by
  intro t h1 h2
  rw [hfol t h1]
  have hvi : x i (t - d i) = !c := hx _ (by omega) (by omega)
  have hv : ∀ j e, fix j = some e → (fun j => x j (t - d j)) j = e := fun j e he => hties j e he _
  cases hb : f (fun j => x j (t - d j))
  · cases b
    · rfl
    · have := hw _ hv hb; rw [hvi] at this; cases c <;> simp at this
  · cases b
    · have := hw _ hv hb; rw [hvi] at this; cases c <;> simp at this
    · rfl

/-! ## 3. A chain of waiting steps, and any walk that contains it -/

/-- A shortest-walk labelling, as Dijkstra / Bellman-Ford leave it: relaxed along every arc of the table into a node
the walk may cross (`ok`). `none` arcs are absent. -/
def Relaxed {α : Type*} (arc : α → α → Option ℤ) (ok : α → Prop) (L : α → WithTop ℤ) : Prop :=
  ∀ p n w, arc p n = some w → ok n → L n ≤ L p + (w : WithTop ℤ)

/-- The real events of one leg, as steps (node, its event time): each event waits for the one before it through an
arc of the table whose weight is at most the real step, and every node is one the walk may cross. Nodes may repeat. -/
def Chain {α : Type*} (arc : α → α → Option ℤ) (ok : α → Prop) : α × ℤ → List (α × ℤ) → Prop
  | _, [] => True
  | (a, ta), (n, tn) :: rest => (∃ w, arc a n = some w ∧ ta + w ≤ tn) ∧ ok n ∧ Chain arc ok (n, tn) rest

def lastOf {β : Type*} : β → List β → β
  | b, [] => b
  | _, b :: rest => lastOf b rest

/-- The walk's label at the last event is at most the real time from the first event to it. -/
theorem chain_bound {α : Type*} (arc : α → α → Option ℤ) (ok : α → Prop) (L : α → WithTop ℤ)
    (hL : Relaxed arc ok L) : ∀ (s : α × ℤ) (c : List (α × ℤ)), Chain arc ok s c →
      L (lastOf s c).1 ≤ L s.1 + (((lastOf s c).2 - s.2 : ℤ) : WithTop ℤ)
  | (a, ta), [], _ => by simp [lastOf]
  | (a, ta), (n, tn) :: rest, ⟨⟨w, hw, hle⟩, hok, hrest⟩ => by
    have ih := chain_bound arc ok L hL (n, tn) rest hrest
    have h1 : L n ≤ L a + (w : WithTop ℤ) := hL a n w hw hok
    simp only [lastOf] at ih ⊢
    calc L (lastOf (n, tn) rest).1 ≤ L n + (((lastOf (n, tn) rest).2 - tn : ℤ) : WithTop ℤ) := ih
      _ ≤ L a + (w : WithTop ℤ) + (((lastOf (n, tn) rest).2 - tn : ℤ) : WithTop ℤ) := by gcongr
      _ = L a + (((w + ((lastOf (n, tn) rest).2 - tn)) : ℤ) : WithTop ℤ) := by
          rw [add_assoc, ← WithTop.coe_add]
      _ ≤ L a + ((((lastOf (n, tn) rest).2 - ta) : ℤ) : WithTop ℤ) := by
          gcongr; exact_mod_cast (by omega)

/-! ## 4. The fallback: a walk that misses the only waiting chain -/

/-- Bellman-Ford with `r` rounds on `Fin n`, crossing only nodes with `ok`. -/
def bf (n : ℕ) (arc : Fin n → Fin n → Option ℕ) (ok : Fin n → Bool) (src : Fin n) : ℕ → Fin n → Option ℕ
  | 0 => fun v => if v = src then some 0 else none
  | r + 1 => fun v =>
    let prev := bf n arc ok src r
    (List.finRange n).foldl (fun acc p =>
      match prev p, arc p v with
      | some a, some w => if ok v then (match acc with | none => some (a + w) | some b => some (min b (a + w))) else acc
      | _, _ => acc) (prev v)

/-- u = 0, x = 1 (another stage's controller, in the skip set), a = 2, w = 3. The only waiting chain is u -> x -> w
(100 + 100 ps); u -> a -> w (3000 + 3000) goes in through a pin w does not wait on. -/
def exArc : Fin 4 → Fin 4 → Option ℕ
  | 0, 1 => some 100
  | 1, 3 => some 3000
  | 0, 2 => some 3000
  | 2, 3 => some 3000
  | _, _ => none

theorem fallback_misses :
    bf 4 exArc (fun v => v ≠ 1) 0 3 3 = some 6000 ∧ bf 4 exArc (fun _ => true) 0 3 3 = some 200 := by
  decide

/-! ## 5. Ignored pins (Q-A115-1): in the pin-delay model a pin the function ignores changes nothing -/

theorem ignored_pin {k : ℕ} (f : (Fin k → Bool) → Bool) (d : Fin k → ℤ) (x x' : Fin k → ℤ → Bool) (K : Fin k)
    (hign : ∀ v e, f (Function.update v K e) = f v) (hsame : ∀ j, j ≠ K → x j = x' j) (t : ℤ) :
    f (fun j => x j (t - d j)) = f (fun j => x' j (t - d j)) := by
  have : (fun j => x' j (t - d j)) = Function.update (fun j => x j (t - d j)) K (x' K (t - d K)) := by
    funext j
    by_cases hj : j = K
    · subst hj; simp
    · simp [Function.update_of_ne hj, hsame j hj]
  rw [this, hign]

/-! ## 6. The frozen request cells, pin by pin (each INIT restricted to the pins the cell uses, its ties held)

`fx l`: the pins of `l` held at their values. In every C-element below the state pin is held at b (its present value)
and rst at 0. "rise needs i = c" is `Needs .. i c false`; "fall needs i = c" is `Needs .. i c true`. -/

def fx {k : ℕ} (l : List (ℕ × Bool)) : Fin k → Option Bool := fun j => (l.find? (fun p => p.1 = j.val)).map (·.2)

/-- bd_c2 (I0 a, I1 b, I2 q, I3 rst; 16'h00E8): both edges wait for both inputs. Also bd_ctree's nodes, the joins, the
fork / merge / mux acknowledges. -/
theorem c2_waits :
    Needs 4 0x00E8 (fx [(2, false), (3, false)]) 0 true false ∧ Needs 4 0x00E8 (fx [(2, false), (3, false)]) 1 true false ∧
    Needs 4 0x00E8 (fx [(2, true), (3, false)]) 0 false true ∧ Needs 4 0x00E8 (fx [(2, true), (3, false)]) 1 false true := by
  decide

/-- bd_c3 (I0-I2 inputs, I3 q, I4 rst; 32'h0000FE80). -/
theorem c3_waits : ∀ i : Fin 3,
    Needs 5 0x0000FE80 (fx [(3, false), (4, false)]) ⟨i, by omega⟩ true false ∧
    Needs 5 0x0000FE80 (fx [(3, true), (4, false)]) ⟨i, by omega⟩ false true := by
  decide

/-- bd_c4 (I0-I3 inputs, I4 q, I5 rst; 64'h0000_0000_FFFE_8000). -/
theorem c4_waits : ∀ i : Fin 4,
    Needs 6 0x00000000FFFE8000 (fx [(4, false), (5, false)]) ⟨i, by omega⟩ true false ∧
    Needs 6 0x00000000FFFE8000 (fx [(4, true), (5, false)]) ⟨i, by omega⟩ false true := by
  decide

/-- bd_link_ctl = bd_c2n_split (I0 req_in, I1 c_next, I2 q, I3 rst; 16'h00B2): the rise needs req_in = 1 AND
c_next = 0; the fall needs req_in = 0 AND c_next = 1. The acknowledge pin is inverting. -/
theorem link_ctl_waits :
    Needs 4 0x00B2 (fx [(2, false), (3, false)]) 0 true false ∧ Needs 4 0x00B2 (fx [(2, false), (3, false)]) 1 false false ∧
    Needs 4 0x00B2 (fx [(2, true), (3, false)]) 0 false true ∧ Needs 4 0x00B2 (fx [(2, true), (3, false)]) 1 true true := by
  decide

/-- bd_steer (LUT6_2 64'h8888_8888_2222_2222, I0 req, I1 s, I2-I4 tied 0): req0 (O5, 32'h22222222) and req1 (O6,
32'h88888888) RISE only with req = 1 (and s at the branch's value), but their FALL waits for neither pin: req0 falls
when s rises. The fall leg through a steer needs s held (the bundling contract), not the truth table. -/
theorem steer_waits :
    Needs 5 0x22222222 (fx [(2, false), (3, false), (4, false)]) 0 true false ∧
    Needs 5 0x22222222 (fx [(2, false), (3, false), (4, false)]) 1 false false ∧
    Needs 5 0x88888888 (fx [(2, false), (3, false), (4, false)]) 0 true false ∧
    ¬ Needs 5 0x22222222 (fx [(2, false), (3, false), (4, false)]) 0 false true ∧
    ¬ Needs 5 0x88888888 (fx [(2, false), (3, false), (4, false)]) 0 false true := by
  decide

/-- bd_mux's joins (I0 x_req / y_req, I1 ctl_req, I2 s, I3 j, I4 rst; uj0 32'h0000AE08, uj1 32'h0000EA80): the rise
needs the data request, ctl_req and s at the branch's value; the fall needs the data request at 0 but NOT ctl_req (s
moving can release it). -/
theorem mux_join_waits :
    Needs 5 0x0000AE08 (fx [(3, false), (4, false)]) 0 true false ∧ Needs 5 0x0000AE08 (fx [(3, false), (4, false)]) 1 true false ∧
    Needs 5 0x0000AE08 (fx [(3, false), (4, false)]) 2 false false ∧ Needs 5 0x0000AE08 (fx [(3, true), (4, false)]) 0 false true ∧
    ¬ Needs 5 0x0000AE08 (fx [(3, true), (4, false)]) 1 false true ∧
    Needs 5 0x0000EA80 (fx [(3, false), (4, false)]) 0 true false ∧ Needs 5 0x0000EA80 (fx [(3, false), (4, false)]) 1 true false ∧
    Needs 5 0x0000EA80 (fx [(3, false), (4, false)]) 2 true false ∧ Needs 5 0x0000EA80 (fx [(3, true), (4, false)]) 0 false true ∧
    ¬ Needs 5 0x0000EA80 (fx [(3, true), (4, false)]) 1 false true := by
  decide

/-- An OR of requests (bd_merge's and bd_mux's `uor`, 4'hE): its RISE waits for neither input, its fall for both. -/
theorem or_waits :
    ¬ Needs 2 0xE (fx []) 0 true false ∧ ¬ Needs 2 0xE (fx []) 1 true false ∧
    Needs 2 0xE (fx []) 0 false true ∧ Needs 2 0xE (fx []) 1 false true := by
  decide

/-- bd_delay's elements. LUT1 2'h2: both edges wait for the input. A FASTFALL element and bd_delay_gated's (4'h8, I0
the element before, I1 the tap / gate): the rise waits for both, the fall for neither (either one falling lowers it).
A FASTRISE element (4'hE): the fall waits for both, the rise for neither. BD_SYMTRIM's 4'hA follows I0 only. -/
theorem delay_waits :
    Needs 1 0x2 (fx []) 0 true false ∧ Needs 1 0x2 (fx []) 0 false true ∧
    Needs 2 0x8 (fx []) 0 true false ∧ Needs 2 0x8 (fx []) 1 true false ∧
    ¬ Needs 2 0x8 (fx []) 0 false true ∧ ¬ Needs 2 0x8 (fx []) 1 false true ∧
    Needs 2 0xE (fx []) 0 false true ∧ Needs 2 0xE (fx []) 1 false true ∧
    Needs 2 0xA (fx []) 0 true false ∧ Needs 2 0xA (fx []) 0 false true ∧
    ¬ Needs 2 0xA (fx []) 1 true false ∧ ¬ Needs 2 0xA (fx []) 1 false true := by
  decide

/-- The load / store station's udone (bdc/mem.py, LUT6_2 64'h00C8_00C8_0C0C_0C0C; I0 p_ack, I1 joined, I2 done, I3 rst,
I4 tied 0). done (O6, 32'h00C800C8): the rise needs p_ack = 1 and joined = 1, the fall needs joined = 0. p_req (O5,
32'h0C0C0C0C = joined & ~done): the rise needs joined = 1 and done = 0; the FALL waits for neither: done RISING lowers it
(the inversion on the port claim). -/
theorem station_waits :
    Needs 5 0x00C800C8 (fx [(2, false), (3, false), (4, false)]) 0 true false ∧
    Needs 5 0x00C800C8 (fx [(2, false), (3, false), (4, false)]) 1 true false ∧
    Needs 5 0x00C800C8 (fx [(2, true), (3, false), (4, false)]) 1 false true ∧
    Needs 5 0x0C0C0C0C (fx [(3, false), (4, false)]) 1 true false ∧
    Needs 5 0x0C0C0C0C (fx [(3, false), (4, false)]) 2 false false ∧
    ¬ Needs 5 0x0C0C0C0C (fx [(3, false), (4, false)]) 1 false true ∧
    ¬ Needs 5 0x0C0C0C0C (fx [(3, false), (4, false)]) 2 true true := by
  decide

/-- p_req's function ignores p_ack (I0), rst and I4: in the pin-delay model (`ignored_pin`) the arc p_ack -> O5 carries
nothing. -/
theorem preq_ignores_pack : ∀ m < 2 ^ 5, (0x0C0C0C0C : ℕ).testBit m = (0x0C0C0C0C : ℕ).testBit (m ^^^ 1) := by
  decide

/-- bd_arbiter (bd_arb.v). Grants (ugrant, I0 r1, I1 r2, I2 q; g1 O5 32'hA0A0A0A0 = r1 & q, g2 O6 32'h0C0C0C0C =
r2 & ~q): each rise needs its own request. R0 (ustate O5, 32'hACACACAC = r1 & q | r2 & ~q) is an OR: its rise waits for
neither request. q (ustate O6, 32'hFFF0FFB2, I3 rst, I4 A0): the rise needs r1 = 1 and A0 = 0. -/
theorem arbiter_waits :
    Needs 5 0xA0A0A0A0 (fx [(3, false), (4, false)]) 0 true false ∧ Needs 5 0xA0A0A0A0 (fx [(3, false), (4, false)]) 2 true false ∧
    Needs 5 0x0C0C0C0C (fx [(3, false), (4, false)]) 1 true false ∧ Needs 5 0x0C0C0C0C (fx [(3, false), (4, false)]) 2 false false ∧
    ¬ Needs 5 0xACACACAC (fx [(3, false)]) 0 true false ∧ ¬ Needs 5 0xACACACAC (fx [(3, false)]) 1 true false ∧
    Needs 5 0xFFF0FFB2 (fx [(2, false), (3, false)]) 0 true false ∧ Needs 5 0xFFF0FFB2 (fx [(2, false), (3, false)]) 4 false false := by
  decide

end Formal.Signoff.Ix
