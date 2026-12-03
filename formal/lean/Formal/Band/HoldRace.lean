import Formal.Band.TabMem
import Formal.Band.RamSetup
import Formal.Cells.SpecLatch
import Mathlib.Algebra.Order.Floor.Semifield

/-!
# Formal.Band.HoldRace -- a link latch holds its sender's value through its close, from checked tables (shard A, 2026-11-29)

**Problem, plainly.** Research's rule H: when a Muller link controller `C` falls, its latches close; the sender
releases its next value only after it sees `C`'s acknowledge fall, so that value must not reach a latch's data pin
before the latch has closed. `tools-A/race/holdsafe.py` bounds this by untrusted arithmetic. This file is the Lean
version for a latch `L` whose data source is a sender latch `S` (a direct link-to-link connection):

- the ack side (`TabMem`): while `C` is 1, the ack walk forces the sender's controller `C'` to 0 (a C-element: premise
  that it is 0 before), and `S`, closed by `C'`, keeps its bit `v` (a storage gate: premise that it holds `v` before);
  the table is checked for both values of `v`;
- the latch (B's `LatchHoldPin.latch_close_pin`, restated here: same proof): `L` is open while `C` is 1 and closed
  from `C`'s fall; its data source shows `v` until every read can see the close; so `L` shows `v ^^ pd` after it
  closes.

**Proved** (`hold_safe`): at `pk kn kd`, every corner of `[0, 1]` in slices: if `instOK I = true`, the listed gates are
gates of a well-formed net, `x` a behaviour, `C` is 1 on `[t0, t0 + KA]` and 0 on `[t0 + KA + 1, E]`, the ack side's
storage gates hold their table values on `[t0, t0 + KA]` (`C'` at 0, `S` at `v`: four-phase, and `S`'s stored bit),
the other held-0 sources are 0 on `[t0 + aoZ, t0 + Ez]`, `Smax <= t0`, `t0 + Ez <= E`, then `L` shows `v ^^ pd` on
`[t0 + aLG, E]`.

**Not covered:** latches whose data source is not a sender latch (a mux, a merge, a compute: holdsafe covers some,
this does not); the premises; that `coneOf` is the route's net.
-/

namespace Formal.Band.HoldRace
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem
  Formal.Band.RamSetup Formal.Cells.SpecFbChain Formal.Cells.StartBound

/-- **B's `LatchHoldPin.latch_close_pin`**, restated (same proof) so that this file does not import THE target's
certificates. -/
theorem latch_close_pin {p : DelayPar} {c : ℚ} {g : Gate} {src : Nat → Nat} {arcs : Nat → List Arc}
    {S : Nat} {x : Beh} (hg : CGateOK p c g src arcs S x) {lo hi : Nat → Nat}
    (hb : CBands p c g.k arcs lo hi)
    {e d j : Nat} (he : e < g.k) (hd : d < g.k) (hj : j < g.k) (hed : e ≠ d) (hej : e ≠ j) (hdj : d ≠ j)
    (hfb : src j = g.out) (hloj : 1 ≤ lo j)
    (pe pd : Bool) (held : Nat → Bool) (ov : Nat → Bool)
    (hopen : ∀ v : Nat → Bool, (v e ^^ pe) = true →
      (∀ i, i < g.k → held i = true → v i = ov i) → g.init.testBit (addr g.k v) = (v d ^^ pd))
    (hclosed : ∀ v : Nat → Bool, (v e ^^ pe) = false →
      (∀ i, i < g.k → held i = true → v i = ov i) → g.init.testBit (addr g.k v) = v j)
    (τ E We Wd A H : Nat) (v : Bool) (hH : ∀ i, i < g.k → hi i ≤ H)
    (hheld : ∀ i, i < g.k → held i = true → ∀ t, A ≤ t + H → x (src i) t = ov i)
    (hopenW : ∀ t, τ ≤ t + We → t < τ → (x (src e) t ^^ pe) = true)
    (hclosedW : ∀ t, τ ≤ t → t ≤ E → (x (src e) t ^^ pe) = false)
    (hdata : ∀ t, τ ≤ t + Wd → t + lo d < τ + hi e → (x (src d) t ^^ pd) = v)
    (hAS : S ≤ A) (hAe : τ + hi e ≤ A + We) (hAd : τ + hi d ≤ A + Wd) (hloop : A + hi j ≤ τ + lo e) :
    ∀ s, A ≤ s → s ≤ E + lo e → x g.out s = v := by
  obtain ⟨F, -, hF⟩ := hg
  have hrd : ∀ t, S ≤ t → ∀ i, i < g.k → lo i ≤ t - F i t ∧ t - F i t ≤ hi i ∧ F i t ≤ t := by
    intro t ht i hi'
    obtain ⟨hr, -⟩ := hF t ht
    have h1 := hr i hi'
    exact ⟨(hb i hi' _ h1.2).1, (hb i hi' _ h1.2).2, h1.1⟩
  intro s
  induction s using Nat.strong_induction_on with
  | _ s ih =>
  intro hAs hsE
  obtain ⟨-, hy⟩ := hF s (by omega)
  have hheldR : ∀ i, i < g.k → held i = true → x (src i) (F i s) = ov i := fun i hi' hh =>
    hheld i hi' hh _ (by have := hrd s (by omega) i hi'; have := hH i hi'; omega)
  have hre := hrd s (by omega) e he
  have hrdd := hrd s (by omega) d hd
  have hrj := hrd s (by omega) j hj
  have hdv : F e s < τ → (x (src d) (F d s) ^^ pd) = v := fun h => hdata _ (by omega) (by omega)
  by_cases hcl : τ ≤ F e s
  · have hcr : (x (src e) (F e s) ^^ pe) = false := hclosedW _ hcl (by omega)
    rw [hy, hclosed _ hcr hheldR, hfb]
    exact ih (F j s) (by omega) (by omega) (by omega)
  · have hor : (x (src e) (F e s) ^^ pe) = true := hopenW _ (by omega) (by omega)
    rw [hy, hopen _ hor hheldR]
    exact hdv (by omega)

/-- The latch's INIT facts, as one Bool over all addresses: with the held pins at their values, open (`(e ^^ pe)`)
gives the data (after `pd`), closed gives the feedback. -/
def latchB (k init e d j : Nat) (pe pd : Bool) (held : List (Nat × Bool)) : Bool :=
  (List.range (2 ^ k)).all fun a =>
    !(held.all fun h => a.testBit h.1 == h.2) ||
    (if (a.testBit e ^^ pe) then init.testBit a == (a.testBit d ^^ pd) else init.testBit a == a.testBit j)

theorem latchB_sound {k init e d j : Nat} {pe pd : Bool} {held : List (Nat × Bool)}
    (h : latchB k init e d j pe pd held = true) (he : e < k) (hd : d < k) (hj : j < k)
    (hhk : ∀ q ∈ held, q.1 < k) (v : Nat → Bool) (hv : ∀ q ∈ held, v q.1 = q.2) :
    ((v e ^^ pe) = true → init.testBit (addr k v) = (v d ^^ pd)) ∧
    ((v e ^^ pe) = false → init.testBit (addr k v) = v j) := by
  simp only [latchB, List.all_eq_true, List.mem_range, Bool.or_eq_true, Bool.not_eq_true'] at h
  have ha := h (addr k v) (Formal.Timing.SpecLoop.addr_lt k v)
  have hbits : ∀ i, i < k → (addr k v).testBit i = v i := fun i hi => Formal.Timing.SpecLoop.addr_testBit k v i hi
  have hall : (held.all fun q => (addr k v).testBit q.1 == q.2) = true := by
    simp only [List.all_eq_true, beq_iff_eq]
    intro q hq; rw [hbits _ (hhk q hq), hv q hq]
  rcases ha with ha | ha
  · rw [hall] at ha; exact absurd ha (by decide)
  · rw [hbits e he, hbits d hd, hbits j hj] at ha
    constructor
    · intro ho; simp only [ho, ↓reduceIte, beq_iff_eq] at ha; exact ha
    · intro hc; simp only [hc, Bool.false_eq_true, ↓reduceIte, beq_iff_eq] at ha; exact ha

/-! ## The instance -/

structure HInst where
  kn : Nat
  kd : Nat
  n : Nat
  rowsA : List (List MRow)
  rootsA : List Root
  onesA : List Nat
  datA : List Nat
  nC : Nat
  KA : Nat
  zerosA : List Nat
  aoZ : Nat
  Ez : Nat
  lg : Gate
  lpcs : List PinChain
  le : Nat
  ld : Nat
  lj : Nat
  pe : Bool
  pd : Bool
  held : List (Nat × Bool)
  lconst : List Gate
  nS : Nat
  Smax : Nat
  aL : List Nat
  We : List Nat
  Wd : List Nat
  Hh : List Nat
  aLG : Nat

def HInst.bd (I : HInst) (k : Nat) : Bd := ⟨I.kn, I.kd, k, k + 1, I.n⟩
def HInst.rA (I : HInst) (k : Nat) : List MRow := I.rowsA.getD k []
def HInst.valH (I : HInst) (v : Bool) (u : Nat) : Bool :=
  if I.onesA.contains u then true else if I.datA.contains u then v else false
def HInst.lsrc (I : HInst) (i : Nat) : Nat := (I.lpcs.getD i ⟨0, []⟩).src
def HInst.lo (I : HInst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).lo).sum
def HInst.hi (I : HInst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).hi).sum
def HInst.aoS (I : HInst) (k : Nat) : Nat := (mRowOf (I.rA k) I.nS).ao
def HInst.boS (I : HInst) (k : Nat) : Nat := (mRowOf (I.rA k) I.nS).bo
def HInst.storeA (I : HInst) (k : Nat) : List MRow := (I.rA k).filter fun r => r.fb.isSome

def rootHOK (I : HInst) (q : Root) : Bool :=
  (q.node == I.nC && decide (q.bo ≤ I.KA)) ||
  (I.zerosA.contains q.node && decide (I.aoZ ≤ q.ao) && decide (q.bo ≤ I.Ez))

/-- A held (constant-tied) pin of the latch reads a listed constant gate with that value. -/
def heldOK (I : HInst) (h : Nat × Bool) : Bool :=
  decide (h.1 < I.lg.k) && I.lconst.any fun g => g.out == I.lsrc h.1 && g.k == 0 && g.arcs.isEmpty &&
    g.init.testBit 0 == h.2

def sliceOK (I : HInst) (k : Nat) : Bool :=
  chkM (I.bd k) (I.rA k) I.rootsA (I.valH true) I.Smax && chkM (I.bd k) (I.rA k) I.rootsA (I.valH false) I.Smax &&
  isMRow (I.rA k) I.nS &&
  (I.storeA k).all (fun r => match r.fb with
    | some f => decide (r.U (I.bd k) f ≤ r.ao) && decide (r.ao ≤ I.KA)
    | none => true) &&
  (List.range I.lg.k).all (fun i => ordB (pinArcs I.lg I.lpcs i) && decide (I.hi k i ≤ I.Hh.getD k 0)) &&
  decide (1 ≤ I.lo k I.lj) &&
  decide (I.KA + 1 + I.hi k I.le ≤ I.aL.getD k 0 + I.We.getD k 0) &&
  decide (I.KA + 1 + I.hi k I.ld ≤ I.aL.getD k 0 + I.Wd.getD k 0) &&
  decide (I.aL.getD k 0 + I.hi k I.lj ≤ I.KA + 1 + I.lo k I.le) &&
  decide (I.We.getD k 0 ≤ I.KA + 1) &&
  decide (I.aoS k + I.Wd.getD k 0 ≤ I.KA + 1) &&
  decide (I.KA + 1 + I.hi k I.le ≤ I.boS k + I.lo k I.ld + 1) &&
  decide (I.aL.getD k 0 ≤ I.aLG)

def instOK (I : HInst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) &&
  I.rootsA.all (rootHOK I) && I.onesA.contains I.nC &&
  I.zerosA.all (fun u => !I.onesA.contains u && !I.datA.contains u) &&
  !I.onesA.contains I.nS && I.datA.contains I.nS &&
  pinsOK I.lg I.lpcs && decide (I.le < I.lg.k) && decide (I.ld < I.lg.k) && decide (I.lj < I.lg.k) &&
  decide (I.le ≠ I.ld) && decide (I.le ≠ I.lj) && decide (I.ld ≠ I.lj) &&
  decide (I.lsrc I.lj = I.lg.out) && decide (I.lsrc I.le = I.nC) && decide (I.lsrc I.ld = I.nS) &&
  decide (I.pe = false) &&
  latchB I.lg.k I.lg.init I.le I.ld I.lj I.pe I.pd I.held && I.held.all (heldOK I) &&
  I.held.all (fun q => I.held.lookup q.1 == some q.2) &&
  decide (2 * cStartN' I.lg I.lpcs ≤ I.Smax) &&
  (List.range I.n).all (sliceOK I)

def coneOf (I : HInst) : List Gate :=
  (I.lg :: I.lpcs.flatMap PinChain.chain) ++ I.lconst ++
  ((List.range I.n).flatMap fun k => (I.rA k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain)

theorem valH_one {I : HInst} {v : Bool} {u : Nat} (h : I.onesA.contains u = true) : I.valH v u = true := by
  simp only [HInst.valH, h, ↓reduceIte]

theorem valH_zero {I : HInst} {v : Bool} {u : Nat} (h1 : I.onesA.contains u = false)
    (h2 : I.datA.contains u = false) : I.valH v u = false := by
  simp only [HInst.valH, h1, h2, Bool.false_eq_true, ↓reduceIte]

theorem valH_dat {I : HInst} {v : Bool} {u : Nat} (h1 : I.onesA.contains u = false)
    (h2 : I.datA.contains u = true) : I.valH v u = v := by
  simp only [HInst.valH, h1, h2, Bool.false_eq_true, ↓reduceIte]

/-- **A link latch holds its sender's value through its close, from checked tables.** -/
theorem hold_safe (I : HInst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates) (t0 E : Nat) (hS : I.Smax ≤ t0)
    (v : Bool)
    (hC1 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x I.nC t = true)
    (hC0 : ∀ t, t0 + I.KA + 1 ≤ t → t ≤ E → x I.nC t = false)
    (hstore : ∀ k, k < I.n → ∀ r ∈ I.storeA k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x r.gate.out t = I.valH v r.gate.out)
    (hzero : ∀ u ∈ I.zerosA, ∀ t, t0 + I.aoZ ≤ t → t ≤ t0 + I.Ez → x u t = false) :
    ∀ s, t0 + I.aLG ≤ s → s ≤ E → x I.lg.out s = (v ^^ I.pd) := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hroots⟩, hCone⟩, hzv⟩, hS1⟩, hS2⟩, hpins⟩, hle⟩, hld⟩,
    hlj⟩, hed⟩, hej⟩, hdj⟩, hfbj⟩, hsrce⟩, hsrcd⟩, hpe⟩, hlatch⟩, hheld⟩, hlook⟩, hSm⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hchT, hchF⟩, hSrow⟩, hstOK⟩, hpinsk⟩, hloj⟩, hAe⟩, hAd⟩, hloop⟩, hWe⟩, hWd⟩,
    hmarg⟩, haLG⟩ := hs
  have hchk : chkM (I.bd k) (I.rA k) I.rootsA (I.valH v) I.Smax = true := by cases v <;> assumption
  have hcgG : ∀ {g : Gate} {pcs : List PinChain}, g ∈ N.gates → (∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hg hch hpi => collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) _ hpi
      (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)
  -- the ack side
  have hT := tab_mem hB hck0 hck1 (I.rA k) I.rootsA (I.valH v) I.Smax t0 hchk
    (fun r hr => by
      have h1 : r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := by
        intro g hg
        apply List.mem_append_right
        exact List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩
      exact hcgG (hmem _ (h1 List.mem_cons_self)) (fun g hg => hmem g (h1 (List.mem_cons_of_mem _ hg))) (by
        have := hchk
        simp only [chkM, Bool.and_eq_true, List.all_eq_true] at this
        have h2 := this.2 r hr
        simp only [mRowOK, Bool.and_eq_true] at h2
        exact h2.1.1.1.1.1)) hS
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.storeA k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      have h3 := hstOK r hst
      rw [hf] at h3
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h3
      exact hstore k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hroots q hq
      simp only [rootHOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hn', hb'⟩ | ⟨⟨hz, ha⟩, hb'⟩
      · rw [hn', valH_one hCone]; exact hC1 t (by omega) (by omega)
      · have hz' : q.node ∈ I.zerosA := List.contains_iff_mem.mp hz
        have hzz := hzv q.node hz'
        rw [valH_zero hzz.1 hzz.2]; exact hzero _ hz' t (by omega) (by omega))
  have hSv : ∀ t, t0 + I.aoS k ≤ t → t ≤ t0 + I.boS k → x I.nS t = v := by
    intro t h1 h2
    obtain ⟨hm, ho⟩ := mRowOf_mem hSrow
    have := hT _ hm t h1 h2
    rw [ho, valH_dat hS1 hS2] at this; exact this
  -- the latch
  have hmemL : ∀ g, g ∈ I.lg :: I.lpcs.flatMap PinChain.chain → g ∈ N.gates :=
    fun g hg => hmem g (List.mem_append_left _ (List.mem_append_left _ hg))
  have hLg := hcgG (hmemL _ List.mem_cons_self) (fun g hg => hmemL g (List.mem_cons_of_mem _ hg)) hpins
  have hbands : CBands (pk I.kn I.kd) c I.lg.k (pinArcs I.lg I.lpcs) (I.lo k) (I.hi k) := by
    intro i hi D hD
    exact sumAdm_slice hB hck0 hck1 _ D (hpinsk i hi).1 hD
  have hheldk : ∀ q ∈ I.held, q.1 < I.lg.k := by
    intro q hq
    have := hheld q hq
    simp only [heldOK, Bool.and_eq_true, decide_eq_true_eq] at this
    exact this.1
  have hlookq : ∀ q ∈ I.held, I.held.lookup q.1 = some q.2 := by
    intro q hq; have := hlook q hq; simpa using this
  have hcons : ∀ w : Nat → Bool, (∀ i, i < I.lg.k → (I.held.any fun q => q.1 == i) = true →
      w i = (I.held.lookup i).getD false) → ∀ q ∈ I.held, w q.1 = q.2 := by
    intro w hw q hq
    have h3 := hw q.1 (hheldk q hq) (by simp only [List.any_eq_true, beq_iff_eq]; exact ⟨q, hq, rfl⟩)
    rw [h3, hlookq q hq]; rfl
  intro s h1 h2
  have := latch_close_pin (src := fun i => (I.lpcs.getD i ⟨0, []⟩).src) hLg hbands hle hld hlj hed hej hdj hfbj
    hloj I.pe I.pd (fun i => I.held.any fun q => q.1 == i) (fun i => (I.held.lookup i).getD false)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).1 hw)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).2 hw)
    (t0 + I.KA + 1) E (I.We.getD k 0) (I.Wd.getD k 0) (t0 + I.aL.getD k 0) (I.Hh.getD k 0) (v ^^ I.pd)
    (fun i hi => (hpinsk i hi).2)
    (fun i hi hh t _ => by
      simp only [List.any_eq_true, beq_iff_eq] at hh
      obtain ⟨q, hq, hqi⟩ := hh
      have h3 := hheld q hq
      simp only [heldOK, Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, beq_iff_eq] at h3
      obtain ⟨-, g, hg, ⟨⟨⟨hgo, hgk⟩, hga⟩, hgi⟩⟩ := h3
      have hgN : g ∈ N.gates := hmem g (List.mem_append_left _ (List.mem_append_right _ hg))
      obtain ⟨F, -, hFt⟩ := hall g hgN
      have hst0 : g.start (pk I.kn I.kd) = 0 := by
        simp only [Gate.start]; rw [List.isEmpty_iff.mp hga]; rfl
      obtain ⟨-, hout⟩ := hFt t (by omega)
      subst hqi
      show x (I.lsrc q.1) t = _
      rw [← hgo, hout, hlookq q hq, hgk]
      simpa [addr] using hgi)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hC1 t (by omega) (by omega), hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hC0 t (by omega) h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.ld ⟨0, []⟩).src = I.nS := hsrcd
      rw [this, hSv t (by omega) (by omega)])
    (by
      have h5 := cStart_le_m hp I.lg I.lpcs
      have h6 := mOf_pk_le hkd hkn
      have h7 := Nat.mul_le_mul_right (cStartN' I.lg I.lpcs) h6
      omega)
    (by omega) (by omega) (by omega) s (by omega) (by omega)
  exact this

end Formal.Band.HoldRace
