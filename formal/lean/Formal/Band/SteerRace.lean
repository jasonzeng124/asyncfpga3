import Formal.Band.TabMem
import Formal.Band.TabStable
import Formal.Band.RamSetup
import Formal.Cells.SteerSettle
import Mathlib.Algebra.Order.Floor.Semifield

/-!
# Formal.Band.SteerRace -- a branch steer reads its settled condition whenever it reads its request, from checked tables (shard A, 2026-11-29)

**Problem, plainly.** A loop's branch steer is a LUT reading a request and a condition. When the launch (a link's
ctl or a compare's join) rises, the operand latches open, the compare's cone recomputes the condition, and the
request walks the matched delay line and the steer's own join to the steer. Research's rule E: the condition must
have settled at the steer before the request gets there. `tools-B/auto/steersafe.py` bounds this by untrusted
arithmetic; this file is the Lean version for any table a generator emits, at `pk kn kd`, every corner of `[0, 1]`
cut into slices.

- request side (`TabMem`): from the launch's low period, every gate from the launch to the steer's request pin is
  forced to 0, through the steer's join (a C-element: premise that it is 0 before the launch);
- condition side (`TabStable`): once the launch is 1 (opened latches' enables) and the operands are stable, every
  gate of the compare's cone holds a constant value;
- per slice, the condition's settle time plus its pin delay is at most the request's earliest arrival (`instOK`);
  B's `SteerSettle.steer_reads_settled` turns the two windows into the property.

**Proved** (`steer_safe`): if `instOK I = true`, the listed gates are gates of a well-formed net `N`, `x` a behaviour
of `N` at `pk kn kd`, and
- the launch is 0 on `[t0, t0 + KA]` and 1 on `[t0 + KA + 1, E]`,
- the listed storage gates of the request side are 0 on `[t0, t0 + KA]` (four-phase: returned to zero),
- the request side's other held-0 sources are 0 on `[t0 + aoZ, t0 + Ez]`, each stable root of the cone holds some
  value on `[t0 + ao, E]` (the operands, settled: the link's own bundling),
- the listed known-high nodes (`highS`: a latch-held condition's own link ctl, i.e. the condition latch is
  transparent) are 1 on `[t0 + aoH, E]`,
- `Smax <= t0`, `t0 + Ez <= E`,
then in the steer's own gate relation (read times `F` at the behaviour's corner) there is a value `v` such that at
every `t` in `[t0 + Tlo, E]` at which the steer reads its request pin as 1, it reads its condition pin as `v`.

**Not covered:** the premises (the launch's waveform, the join's return to zero, the operands' bundling); which value
`v` is; the hold half (the condition changing while the request is still 1); that `coneOf` is the route's net.
-/

namespace Formal.Band.SteerRace
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem
  Formal.Band.TabStable Formal.Band.RamSetup Formal.Cells.StartBound

structure SInst where
  kn : Nat
  kd : Nat
  n : Nat
  sg : Gate
  spcs : List PinChain
  pr : Nat
  pc : Nat
  rowsR : List (List MRow)
  rootsR : List Root
  onesR : List Nat
  nLaunch : Nat
  KA : Nat
  zerosR : List Nat
  aoZ : Nat
  Ez : Nat
  rowsS : List (List SRow)
  rootsS : List KRoot
  Smax : Nat
  Tlo : Nat
  highS : List Nat := []
  aoH : Nat := 0

def SInst.bd (I : SInst) (k : Nat) : Bd := ⟨I.kn, I.kd, k, k + 1, I.n⟩
def SInst.rR (I : SInst) (k : Nat) : List MRow := I.rowsR.getD k []
def SInst.rS (I : SInst) (k : Nat) : List SRow := I.rowsS.getD k []
def SInst.srcOf (I : SInst) (i : Nat) : Nat := (I.spcs.getD i ⟨0, []⟩).src
def SInst.valR (I : SInst) (u : Nat) : Bool := I.onesR.contains u
def SInst.nReq (I : SInst) : Nat := I.srcOf I.pr
def SInst.nCond (I : SInst) : Nat := I.srcOf I.pc
def SInst.Lp (I : SInst) (k : Nat) : Nat := ((pinArcs I.sg I.spcs I.pr).map (I.bd k).lo).sum
def SInst.Up (I : SInst) (k : Nat) : Nat := ((pinArcs I.sg I.spcs I.pr).map (I.bd k).hi).sum
def SInst.Uq (I : SInst) (k : Nat) : Nat := ((pinArcs I.sg I.spcs I.pc).map (I.bd k).hi).sum
def SInst.aR (I : SInst) (k : Nat) : Nat := (mRowOf (I.rR k) I.nReq).ao
def SInst.bR (I : SInst) (k : Nat) : Nat := (mRowOf (I.rR k) I.nReq).bo
def SInst.aS (I : SInst) (k : Nat) : Nat := (sRowOf (I.rS k) I.nCond).ao
/-- The storage gates of slice `k`'s request side. -/
def SInst.storeR (I : SInst) (k : Nat) : List MRow := (I.rR k).filter fun r => r.fb.isSome

/-- Request-side roots: the launch (0 until KA) and the other held-0 sources. -/
def rootROK (I : SInst) (q : Root) : Bool :=
  (q.node == I.nLaunch && decide (q.bo ≤ I.KA)) ||
  (I.zerosR.contains q.node && decide (I.aoZ ≤ q.ao) && decide (q.bo ≤ I.Ez))

/-- Condition-side roots: the launch at 1 (an opened latch's enable) from KA + 1, a node held at 1 by premise (a
transparent condition latch's own ctl, `highS`) from `aoH`, or a stable root. -/
def rootSOK (I : SInst) (q : KRoot) : Bool :=
  (q.node == I.nLaunch && q.val == some true && decide (I.KA + 1 ≤ q.ao)) ||
  (I.highS.contains q.node && q.val == some true && decide (I.aoH ≤ q.ao)) || q.val == none

def sliceOK (I : SInst) (k : Nat) : Bool :=
  chkM (I.bd k) (I.rR k) I.rootsR I.valR I.Smax && chkS (I.bd k) (I.rS k) I.rootsS I.Smax &&
  isMRow (I.rR k) I.nReq && isSRow (I.rS k) I.nCond &&
  (I.storeR k).all (fun r => !I.onesR.contains r.gate.out && match r.fb with
    | some f => decide (r.U (I.bd k) f ≤ r.ao) && decide (r.ao ≤ I.KA)
    | none => true) &&
  decide (I.aS k + I.Uq k ≤ I.bR k + I.Lp k) && decide (I.aR k + I.Up k ≤ I.Tlo) &&
  decide (2 * cStartN' I.sg I.spcs ≤ I.Smax) &&
  ordB (pinArcs I.sg I.spcs I.pr) && ordB (pinArcs I.sg I.spcs I.pc)

def instOK (I : SInst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) &&
  I.rootsR.all (rootROK I) && I.rootsS.all (rootSOK I) &&
  !I.onesR.contains I.nLaunch && I.zerosR.all (fun u => !I.onesR.contains u) && !I.onesR.contains I.nReq &&
  pinsOK I.sg I.spcs && decide (I.pr < I.sg.k) && decide (I.pc < I.sg.k) &&
  (List.range I.n).all (sliceOK I)

/-- Every gate the instance uses. -/
def coneOf (I : SInst) : List Gate :=
  (I.sg :: I.spcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.rR k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.rS k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain)

theorem cg_of_gate {p : DelayPar} (hp : Sane p) {c : ℚ} {x : Beh} {N : Net} (hN : N.WF) (hc0 : 0 ≤ c) (hc1 : c ≤ 1)
    (hall : ∀ g ∈ N.gates, GateOK p c g x) {g : Gate} {pcs : List PinChain} (hg : g ∈ N.gates)
    (hch : ∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) (hpi : pinsOK g pcs = true) :
    CGateOK p c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart p g pcs) x :=
  collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) pcs hpi
    (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)

/-- **A steer reads its settled condition whenever it reads its request, from checked tables.** -/
theorem steer_safe (I : SInst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates) (t0 E : Nat) (hS : I.Smax ≤ t0)
    (hE : t0 + I.Ez ≤ E)
    (hl0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x I.nLaunch t = false)
    (hl1 : ∀ t, t0 + I.KA + 1 ≤ t → t ≤ E → x I.nLaunch t = true)
    (hstore : ∀ k, k < I.n → ∀ r ∈ I.storeR k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x r.gate.out t = false)
    (hzero : ∀ u ∈ I.zerosR, ∀ t, t0 + I.aoZ ≤ t → t ≤ t0 + I.Ez → x u t = false)
    (hstab : ∀ q ∈ I.rootsS, q.val = none → ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v)
    (hhigh : ∀ u ∈ I.highS, ∀ t, t0 + I.aoH ≤ t → t ≤ E → x u t = true) :
    ∃ c : ℚ, 0 ≤ c ∧ c ≤ 1 ∧ ∃ F : Nat → Nat → Nat,
      (∀ t, cStart (pk I.kn I.kd) I.sg I.spcs ≤ t →
        (∀ i, i < I.sg.k → F i t ≤ t ∧ SumAdm (pk I.kn I.kd) c (pinArcs I.sg I.spcs i) (t - F i t)) ∧
        x I.sg.out t = I.sg.init.testBit (addr I.sg.k fun i => x (I.srcOf i) (F i t))) ∧
      ∃ v : Bool, ∀ t, t0 + I.Tlo ≤ t → t ≤ E → x I.nReq (F I.pr t) = true → x I.nCond (F I.pc t) = v := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hrR⟩, hrS⟩, hnL⟩, hzR⟩, hnRq⟩, hpins⟩, hpr⟩, hpc⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨hchkR, hchkS⟩, hreqR⟩, hcondR⟩, hstoreOK⟩, hslack⟩, hTlo⟩, hSm⟩, hor⟩, hoc⟩ := hs
  have hmemG : ∀ g, g ∈ I.sg :: I.spcs.flatMap PinChain.chain → g ∈ N.gates :=
    fun g hg => hmem g (List.mem_append_left _ (List.mem_append_left _ hg))
  -- the steer itself
  have hsg := cg_of_gate hp hN hc0 hc1 hall (hmemG _ List.mem_cons_self)
    (fun g hg => hmemG g (List.mem_cons_of_mem _ hg)) hpins
  -- request side
  have hR := tab_mem hB hck0 hck1 (I.rR k) I.rootsR I.valR I.Smax t0 hchkR
    (fun r hr => by
      have h1 : r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := by
        intro g hg
        apply List.mem_append_left
        apply List.mem_append_right
        exact List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩
      exact cg_of_gate hp hN hc0 hc1 hall (hmem _ (h1 List.mem_cons_self))
        (fun g hg => hmem g (h1 (List.mem_cons_of_mem _ hg))) (by
          have := hchkR
          simp only [chkM, Bool.and_eq_true, List.all_eq_true] at this
          have h2 := this.2 r hr
          simp only [mRowOK, Bool.and_eq_true] at h2
          exact h2.1.1.1.1.1)) hS
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.storeR k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      have h3 := hstoreOK r hst
      rw [hf] at h3
      simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h3
      obtain ⟨hone, hU, hKA⟩ := h3
      have : I.valR r.gate.out = false := by simpa [SInst.valR] using hone
      rw [this]; exact hstore k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hrR q hq
      simp only [rootROK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hn', hb'⟩ | ⟨⟨hz, ha⟩, hb'⟩
      · rw [hn']
        have : I.valR I.nLaunch = false := by simpa [SInst.valR] using hnL
        rw [this]; exact hl0 t (by omega) (by omega)
      · have hz' : q.node ∈ I.zerosR := List.contains_iff_mem.mp hz
        have : I.valR q.node = false := by
          have := hzR q.node hz'
          simpa [SInst.valR] using this
        rw [this]; exact hzero _ hz' t (by omega) (by omega))
  have hreq : ∀ t, t0 + I.aR k ≤ t → t ≤ t0 + I.bR k → x I.nReq t = false := by
    intro t h1 h2
    obtain ⟨hm, ho⟩ := mRowOf_mem hreqR
    have := hR _ hm t h1 h2
    rw [ho] at this
    rw [this]; simpa [SInst.valR] using hnRq
  -- condition side
  have hC := tab_stable hB hck0 hck1 (I.rS k) I.rootsS I.Smax t0 E hchkS
    (fun r hr => by
      have h1 : r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := by
        intro g hg
        apply List.mem_append_right
        exact List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩
      exact cg_of_gate hp hN hc0 hc1 hall (hmem _ (h1 List.mem_cons_self))
        (fun g hg => hmem g (h1 (List.mem_cons_of_mem _ hg))) (by
          have := hchkS
          simp only [chkS, Bool.and_eq_true, List.all_eq_true] at this
          have h2 := this.2 r hr
          simp only [sRowOK, Bool.and_eq_true] at h2
          exact h2.1.1.1.1.1)) hS
    (fun q hq t h1 h2 b hbv => by
      have hq' := hrS q hq
      simp only [rootSOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with (⟨⟨hn', hv⟩, ha⟩ | ⟨⟨hh, hv⟩, ha⟩) | hv
      · rw [hbv] at hv; cases hv
        rw [hn']; exact hl1 t (by omega) h2
      · rw [hbv] at hv; cases hv
        exact hhigh _ (List.contains_iff_mem.mp hh) t (by omega) h2
      · rw [hbv] at hv; cases hv)
    (fun q hq hv => hstab q hq hv)
  obtain ⟨hcm, hco⟩ := sRowOf_mem hcondR
  obtain ⟨v, hv⟩ := hC _ hcm
  rw [hco] at hv
  obtain ⟨F, hFm, hFt⟩ := hsg
  refine ⟨c, hc0, hc1, F, fun t ht => hFt t ht, v, fun t h1 h2 hon => ?_⟩
  have hSt : cStart (pk I.kn I.kd) I.sg I.spcs ≤ t := by
    have h3 := Formal.Cells.StartBound.cStart_le_m hp I.sg I.spcs
    have h4 := mOf_pk_le hkd hkn
    have h5 := Nat.mul_le_mul_right (Formal.Cells.StartBound.cStartN' I.sg I.spcs) h4
    omega
  exact Formal.Cells.SteerSettle.steer_reads_settled I.sg (fun i => (I.spcs.getD i ⟨0, []⟩).src) (pinArcs I.sg I.spcs)
    (cStart (pk I.kn I.kd) I.sg I.spcs) F (fun t ht => (hFt t ht).1) I.pr I.pc hpr hpc
    (I.Lp k) (I.Up k) (((pinArcs I.sg I.spcs I.pc).map (I.bd k).lo).sum) (I.Uq k)
    (fun D hD => sumAdm_slice hB hck0 hck1 _ D hor hD) (fun D hD => sumAdm_slice hB hck0 hck1 _ D hoc hD)
    (t0 + I.aR k) t0 (I.bR k) (I.aS k) E v hreq (fun u h3 h4 => hv u h3 h4) hslack t hSt (by omega) (by omega) hon

end Formal.Band.SteerRace
