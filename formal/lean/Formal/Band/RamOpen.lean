import Formal.Band.SteerRace

/-!
# Formal.Band.RamOpen -- a link stage that reads the RAM directly opens only after the word has settled (shard A, 2026-11-29)

**Problem, plainly.** On routes whose loads have no capture latch, the RAM's DO bits go straight to the first stage of
the consumer's link (FOR-RESEARCH A74 update, A81). That link's latch is opaque until its controller rises, which
happens after the load's `done`, which happens after the port's acknowledge has come down bd_mem's DCO line from
`ram_clk`. The word comes out of the RAM one CLK -> DO after the same `ram_clk`. The OPEN criterion: the word has
settled at the latch's data pin before the latch opens. It is sufficient, not necessary, because the latch closes later
still (A60), and it is what A58 proved for operator stages.

**Proved** (`open_safe`): suppose `instOK I = true`, the listed gates are gates of a well-formed net and `x` is a
behaviour. Suppose further:
- `ram_clk` (`nLaunch`) is 0 on `[t0, t0 + KA]` and 1 after;
- the walk's storage gates are 0 there (the port and the link returned to zero);
- the other held-0 sources are 0 on their window;
- the RAM's DO bit (the latch's data source) shows a word `v` on `[t0 + aoD, E]`.

Then, in the latch's own gate relation, whenever the latch reads its enable pin as 1 at a time in `[t0 + Tlo, E]`, it
reads its data pin as `v`. This is `SteerRace.steer_safe` with the condition side replaced by the RAM premise. The
check asks `aoD` plus the data pin's maximum arc to be at most the enable's earliest arrival (`bR` plus its minimum
arc), in every slice.

**The RAM is a premise, as in `RamCo`.** `aoD = KA + 1` plus the routing to the RAM's clock pin plus CLK -> DO (at
maximum, with scatter), computed by the generator.

**Not covered:** the premises; the hold half (DO must not change while the latch is still open: `[t0 + aoD, E]`);
that `coneOf` is the route's net.
-/

namespace Formal.Band.RamOpen
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem
  Formal.Band.TabStable Formal.Band.RamSetup Formal.Band.SteerRace Formal.Cells.StartBound

structure ROInst where
  kn : Nat
  kd : Nat
  n : Nat
  /-- the latch LUT and its pin chains -/
  sg : Gate
  spcs : List PinChain
  /-- its enable pin (the "request") and data pin -/
  pr : Nat
  pc : Nat
  rowsR : List (List MRow)
  rootsR : List Root
  onesR : List Nat
  /-- `ram_clk` -/
  nLaunch : Nat
  KA : Nat
  zerosR : List Nat
  aoZ : Nat
  Ez : Nat
  /-- DO shows the word from `t0 + aoD` -/
  aoD : Nat
  Smax : Nat
  Tlo : Nat

def ROInst.bd (I : ROInst) (k : Nat) : Bd := ⟨I.kn, I.kd, k, k + 1, I.n⟩
def ROInst.rR (I : ROInst) (k : Nat) : List MRow := I.rowsR.getD k []
def ROInst.srcOf (I : ROInst) (i : Nat) : Nat := (I.spcs.getD i ⟨0, []⟩).src
def ROInst.valR (I : ROInst) (u : Nat) : Bool := I.onesR.contains u
def ROInst.nReq (I : ROInst) : Nat := I.srcOf I.pr
def ROInst.nCond (I : ROInst) : Nat := I.srcOf I.pc
def ROInst.Lp (I : ROInst) (k : Nat) : Nat := ((pinArcs I.sg I.spcs I.pr).map (I.bd k).lo).sum
def ROInst.Up (I : ROInst) (k : Nat) : Nat := ((pinArcs I.sg I.spcs I.pr).map (I.bd k).hi).sum
def ROInst.Uq (I : ROInst) (k : Nat) : Nat := ((pinArcs I.sg I.spcs I.pc).map (I.bd k).hi).sum
def ROInst.aR (I : ROInst) (k : Nat) : Nat := (mRowOf (I.rR k) I.nReq).ao
def ROInst.bR (I : ROInst) (k : Nat) : Nat := (mRowOf (I.rR k) I.nReq).bo
def ROInst.storeR (I : ROInst) (k : Nat) : List MRow := (I.rR k).filter fun r => r.fb.isSome

def rootOK (I : ROInst) (q : Root) : Bool :=
  (q.node == I.nLaunch && decide (q.bo ≤ I.KA)) ||
  (I.zerosR.contains q.node && decide (I.aoZ ≤ q.ao) && decide (q.bo ≤ I.Ez))

def sliceOK (I : ROInst) (k : Nat) : Bool :=
  chkM (I.bd k) (I.rR k) I.rootsR I.valR I.Smax &&
  isMRow (I.rR k) I.nReq &&
  (I.storeR k).all (fun r => !I.onesR.contains r.gate.out && match r.fb with
    | some f => decide (r.U (I.bd k) f ≤ r.ao) && decide (r.ao ≤ I.KA)
    | none => true) &&
  decide (I.aoD + I.Uq k ≤ I.bR k + I.Lp k) && decide (I.aR k + I.Up k ≤ I.Tlo) &&
  decide (2 * cStartN' I.sg I.spcs ≤ I.Smax) &&
  ordB (pinArcs I.sg I.spcs I.pr) && ordB (pinArcs I.sg I.spcs I.pc)

def instOK (I : ROInst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) &&
  I.rootsR.all (rootOK I) &&
  !I.onesR.contains I.nLaunch && I.zerosR.all (fun u => !I.onesR.contains u) && !I.onesR.contains I.nReq &&
  pinsOK I.sg I.spcs && decide (I.pr < I.sg.k) && decide (I.pc < I.sg.k) &&
  (List.range I.n).all (sliceOK I)

def coneOf (I : ROInst) : List Gate :=
  (I.sg :: I.spcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.rR k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain)

/-- **The link latch reads the RAM's settled word whenever it reads its enable as open.** -/
theorem open_safe (I : ROInst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates) (t0 E : Nat) (v : Bool) (hS : I.Smax ≤ t0)
    (hl0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x I.nLaunch t = false)
    (hstore : ∀ k, k < I.n → ∀ r ∈ I.storeR k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x r.gate.out t = false)
    (hzero : ∀ u ∈ I.zerosR, ∀ t, t0 + I.aoZ ≤ t → t ≤ t0 + I.Ez → x u t = false)
    (hDO : ∀ t, t0 + I.aoD ≤ t → t ≤ E → x I.nCond t = v) :
    ∃ c : ℚ, 0 ≤ c ∧ c ≤ 1 ∧ ∃ F : Nat → Nat → Nat,
      (∀ t, cStart (pk I.kn I.kd) I.sg I.spcs ≤ t →
        (∀ i, i < I.sg.k → F i t ≤ t ∧ SumAdm (pk I.kn I.kd) c (pinArcs I.sg I.spcs i) (t - F i t)) ∧
        x I.sg.out t = I.sg.init.testBit (addr I.sg.k fun i => x (I.srcOf i) (F i t))) ∧
      ∀ t, t0 + I.Tlo ≤ t → t ≤ E → x I.nReq (F I.pr t) = true → x I.nCond (F I.pc t) = v := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hrR⟩, hnL⟩, hzR⟩, hnRq⟩, hpins⟩, hpr⟩, hpc⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨hchkR, hreqR⟩, hstoreOK⟩, hslack⟩, hTlo⟩, hSm⟩, hor⟩, hoc⟩ := hs
  have hmemG : ∀ g, g ∈ I.sg :: I.spcs.flatMap PinChain.chain → g ∈ N.gates :=
    fun g hg => hmem g (List.mem_append_left _ hg)
  have hsg := cg_of_gate hp hN hc0 hc1 hall (hmemG _ List.mem_cons_self)
    (fun g hg => hmemG g (List.mem_cons_of_mem _ hg)) hpins
  have hR := tab_mem hB hck0 hck1 (I.rR k) I.rootsR I.valR I.Smax t0 hchkR
    (fun r hr => by
      have h1 : r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := by
        intro g hg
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
      have : I.valR r.gate.out = false := by simpa [ROInst.valR] using hone
      rw [this]; exact hstore k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hrR q hq
      simp only [rootOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hn', hb'⟩ | ⟨⟨hz, ha⟩, hb'⟩
      · rw [hn']
        have : I.valR I.nLaunch = false := by simpa [ROInst.valR] using hnL
        rw [this]; exact hl0 t (by omega) (by omega)
      · have hz' : q.node ∈ I.zerosR := List.contains_iff_mem.mp hz
        have : I.valR q.node = false := by
          have := hzR q.node hz'
          simpa [ROInst.valR] using this
        rw [this]; exact hzero _ hz' t (by omega) (by omega))
  have hreq : ∀ t, t0 + I.aR k ≤ t → t ≤ t0 + I.bR k → x I.nReq t = false := by
    intro t h1 h2
    obtain ⟨hm, ho⟩ := mRowOf_mem hreqR
    have := hR _ hm t h1 h2
    rw [ho] at this
    rw [this]; simpa [ROInst.valR] using hnRq
  obtain ⟨F, hFm, hFt⟩ := hsg
  refine ⟨c, hc0, hc1, F, fun t ht => hFt t ht, fun t h1 h2 hon => ?_⟩
  have hSt : cStart (pk I.kn I.kd) I.sg I.spcs ≤ t := by
    have h3 := Formal.Cells.StartBound.cStart_le_m hp I.sg I.spcs
    have h4 := mOf_pk_le hkd hkn
    have h5 := Nat.mul_le_mul_right (Formal.Cells.StartBound.cStartN' I.sg I.spcs) h4
    omega
  exact Formal.Cells.SteerSettle.steer_reads_settled I.sg (fun i => (I.spcs.getD i ⟨0, []⟩).src) (pinArcs I.sg I.spcs)
    (cStart (pk I.kn I.kd) I.sg I.spcs) F (fun t ht => (hFt t ht).1) I.pr I.pc hpr hpc
    (I.Lp k) (I.Up k) (((pinArcs I.sg I.spcs I.pc).map (I.bd k).lo).sum) (I.Uq k)
    (fun D hD => sumAdm_slice hB hck0 hck1 _ D hor hD) (fun D hD => sumAdm_slice hB hck0 hck1 _ D hoc hD)
    (t0 + I.aR k) t0 (I.bR k) I.aoD E v hreq (fun u h3 h4 => hDO u h3 h4) hslack t hSt (by omega) (by omega) hon

end Formal.Band.RamOpen
