import Formal.Band.CloseRace

/-!
# Formal.Band.RamCo -- a load's capture latch takes the RAM's word before it closes (shard A, 2026-11-29)

**Problem, plainly.** The clock-to-out race of a RAM read (FOR-RESEARCH A74, A79). A load station keeps the RAM's word
in a capture latch (bdc/mem.py CAPTURE, `ucap`). The latch is transparent until `done` rises and closes it; `done`
rises on the port's acknowledge, which comes down bd_mem's DCO line from `ram_clk`. The RAM's word comes out on DO one
CLK -> DO after the same `ram_clk` reaches the RAM's clock pin. The word must be in the latch before it closes.

**Proved** (`co_safe`): suppose `instOK I = true`, the listed gates are gates of a well-formed net and `x` is a
behaviour. Suppose further:
- `ram_clk` (node `nC`) is 0 on `[t0, t0 + KA]`;
- the walk's storage gates hold their walk values there (the port idle before the access);
- the walk's premise roots (`zeros`) are 0 on their windows;
- the latch's enable source `nE` is open on `[t0, τ)` and closed on `[τ, E]`, where `τ` comes after `ram_clk` rose
  (`t0 + KA < τ`: the latch closes in response to the access);
- the RAM's DO bit `nD` shows a word `v` on `[t0 + aoD, E]`;
- `τ + HhG ≤ E` and `Smax ≤ t0`.

Then the latch shows `v` (or its inverse, by the latch's data polarity `pd`) on `[τ + aAG, E]`. The forcing walk
(`TabMem`) shows that the enable stays open at least until `t0 + b + 1`, so `τ ≥ t0 + b + 1`. The check asks the word
to have settled a data window `Wd` before that, with `Wd` large enough for B's `latch_close_pin`. That includes the
latch's own feedback window, which A74 found to matter.

**The RAM is a premise, not a gate.** `aoD` is computed by the generator: `KA + 1` plus the routing from `ram_clk` to
the RAM's clock pin, plus CLK -> DO (prjxray's SLOW_MAX, or at a band position), both at maximum delays with the scatter.
`co_safe` is only as good as that number: it assumes the RAM puts its word out within `aoD - KA - 1` of `ram_clk`.

**Not covered:** the premises; the hold half (the word must not change before the latch has closed: `[t0 + aoD, E]`
is a premise); that `coneOf` is the route's net.
-/

namespace Formal.Band.RamCo
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem
  Formal.Band.TabStable Formal.Band.RamSetup Formal.Band.HoldRace Formal.Cells.SpecFbChain Formal.Cells.StartBound
  Formal.Timing.Island Formal.Band.CloseRace

structure RCInst where
  kn : Nat
  kd : Nat
  n : Nat
  /-- `ram_clk` -/
  nC : Nat
  /-- the latch's enable source -/
  nE : Nat
  rows : List (List MRow)
  roots : List Root
  ones : List Nat
  /-- premise roots held at 0 on their windows (a pin that only together with others holds a gate) -/
  zeros : List Nat
  /-- `ram_clk` rises at `t0 + KA + 1` -/
  KA : Nat
  /-- the RAM's DO bit, the latch's data source -/
  nD : Nat
  /-- DO shows the new word from `t0 + aoD` -/
  aoD : Nat
  lg : Gate
  lpcs : List PinChain
  le : Nat
  ld : Nat
  lj : Nat
  pe : Bool
  pd : Bool
  held : List (Nat × Bool)
  lconst : List Gate
  Smax : Nat
  We : List Nat
  Wd : List Nat
  Hh : List Nat
  aA : List Nat
  aM : List Nat
  aAG : Nat
  HhG : Nat

def RCInst.bd (I : RCInst) (k : Nat) : Bd := ⟨I.kn, I.kd, k, k + 1, I.n⟩
def RCInst.r (I : RCInst) (k : Nat) : List MRow := I.rows.getD k []
def RCInst.val (I : RCInst) (u : Nat) : Bool := I.ones.contains u
def RCInst.lsrc (I : RCInst) (i : Nat) : Nat := (I.lpcs.getD i ⟨0, []⟩).src
def RCInst.lo (I : RCInst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).lo).sum
def RCInst.hi (I : RCInst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).hi).sum
def RCInst.store (I : RCInst) (k : Nat) : List MRow := (I.r k).filter fun r => r.fb.isSome
/-- the walk's bound: the enable source holds its open value on `[t0 + ao, t0 + b]` -/
def RCInst.b (I : RCInst) (k : Nat) : Nat := (mRowOf (I.r k) I.nE).bo

def sliceOK (I : RCInst) (k : Nat) : Bool :=
  -- the walk: rooted at ram_clk (0 on its quiet window) and the premise zeros, ends at the enable source (open)
  chkM (I.bd k) (I.r k) I.roots I.val I.Smax &&
  (I.store k).all (storeOK (I.bd k) I.KA) &&
  isMRow (I.r k) I.nE && decide ((I.val I.nE ^^ I.pe) = true) && decide ((mRowOf (I.r k) I.nE).ao ≤ I.KA) &&
  -- the latch: pins ordered and bounded, the windows of latch_close_pin
  (List.range I.lg.k).all (fun i => ordB (pinArcs I.lg I.lpcs i) && decide (I.hi k i ≤ I.Hh.getD k 0)) &&
  decide (1 ≤ I.lo k I.lj) &&
  decide (I.hi k I.le + I.aM.getD k 0 ≤ I.aA.getD k 0 + I.We.getD k 0) &&
  decide (I.hi k I.ld + I.aM.getD k 0 ≤ I.aA.getD k 0 + I.Wd.getD k 0) &&
  decide (I.aA.getD k 0 + I.hi k I.lj ≤ I.lo k I.le + I.aM.getD k 0) &&
  decide (I.aM.getD k 0 ≤ I.b k) &&
  -- the margin: the word has settled a data window before the earliest close
  decide (I.aoD + I.Wd.getD k 0 ≤ I.b k + 1) &&
  -- the enable is open on the window before the close
  decide (I.We.getD k 0 ≤ I.b k + 1) &&
  decide (I.Hh.getD k 0 ≤ I.HhG) && decide (I.aA.getD k 0 ≤ I.aAG)

def instOK (I : RCInst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) && decide (I.nC ≠ I.nE) &&
  I.roots.all (fun q => (q.node == I.nC && decide (q.bo ≤ I.KA)) || (I.zeros.contains q.node && decide (q.bo ≤ I.HhG))) &&
  !I.ones.contains I.nC && I.zeros.all (fun z => !I.ones.contains z) &&
  pinsOK I.lg I.lpcs && decide (I.le < I.lg.k) && decide (I.ld < I.lg.k) && decide (I.lj < I.lg.k) &&
  decide (I.le ≠ I.ld) && decide (I.le ≠ I.lj) && decide (I.ld ≠ I.lj) &&
  decide (I.lsrc I.lj = I.lg.out) && decide (I.lsrc I.le = I.nE) && decide (I.lsrc I.ld = I.nD) &&
  latchB I.lg.k I.lg.init I.le I.ld I.lj I.pe I.pd I.held &&
  I.held.all (fun h => decide (h.1 < I.lg.k) && I.lconst.any fun g => g.out == I.lsrc h.1 && g.k == 0 &&
    g.arcs.isEmpty && g.init.testBit 0 == h.2) &&
  I.held.all (fun q => I.held.lookup q.1 == some q.2) &&
  decide (2 * cStartN' I.lg I.lpcs ≤ I.Smax) &&
  (List.range I.n).all (sliceOK I)

def coneOf (I : RCInst) : List Gate :=
  ((List.range I.n).flatMap fun k => (I.r k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain) ++
  (I.lg :: I.lpcs.flatMap PinChain.chain) ++ I.lconst

theorem mem_cone_r {I : RCInst} {k : Nat} (hk : k < I.n) {r : MRow} (hr : r ∈ I.r k) :
    r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := fun _g hg =>
  List.mem_append_left _ (List.mem_append_left _
    (List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩))

theorem mem_cone_L {I : RCInst} : I.lg :: I.lpcs.flatMap PinChain.chain ⊆ coneOf I := fun _g hg => by
  simp only [coneOf, List.mem_append]; exact Or.inl (Or.inr hg)

theorem mem_cone_const {I : RCInst} : I.lconst ⊆ coneOf I := fun _g hg => by
  simp only [coneOf, List.mem_append]; exact Or.inr hg

/-- **The RAM's word is in the capture latch when it closes.** -/
theorem co_safe (I : RCInst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates)
    (t0 τ E : Nat) (v : Bool) (hS : I.Smax ≤ t0)
    (hC0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x I.nC t = false)
    (hst : ∀ k, k < I.n → ∀ r ∈ I.store k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x r.gate.out t = I.val r.gate.out)
    (hz : ∀ q ∈ I.roots, I.zeros.contains q.node = true → ∀ t, t0 + q.ao ≤ t → t ≤ t0 + q.bo → x q.node t = false)
    (hτK : t0 + I.KA < τ)
    (hEo : ∀ t, t0 ≤ t → t < τ → (x I.nE t ^^ I.pe) = true)
    (hEc : ∀ t, τ ≤ t → t ≤ E → (x I.nE t ^^ I.pe) = false)
    (hDO : ∀ t, t0 + I.aoD ≤ t → t ≤ E → x I.nD t = v)
    (hE : τ + I.HhG ≤ E) :
    ∀ s, τ + I.aAG ≤ s → s ≤ E → x I.lg.out s = (v ^^ I.pd) := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hCE⟩, hR⟩, hCn⟩, hZ⟩, hpins⟩, hle⟩, hld⟩, hlj⟩, hed⟩, hej⟩, hdj⟩, hfbj⟩, hsrce⟩, hsrcd⟩, hlatch⟩, hheld⟩, hlook⟩, hSm⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hchk, hstOK⟩, hErow⟩, hEv⟩, hao⟩, hpinsk⟩, hloj⟩, hAe⟩, hAd⟩, hloop⟩, hAm⟩, hmarg⟩, hWe⟩, hHh⟩, haA⟩ := hs
  have hcgG : ∀ {g : Gate} {pcs : List PinChain}, g ∈ N.gates → (∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hg hch hpi => collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) _ hpi
      (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)
  have hcgSub : ∀ {g : Gate} {pcs : List PinChain}, g :: pcs.flatMap PinChain.chain ⊆ coneOf I →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hsub hpi => hcgG (hmem _ (hsub List.mem_cons_self)) (fun g hg => hmem g (hsub (List.mem_cons_of_mem _ hg))) hpi
  have hconst : ∀ g ∈ I.lconst, g.k = 0 → g.arcs.isEmpty = true → ∀ t, x g.out t = g.init.testBit 0 := by
    intro g hg hk0 ha t
    have hgN : g ∈ N.gates := hmem g (mem_cone_const hg)
    obtain ⟨F, -, hFt⟩ := hall g hgN
    have hst0 : g.start (pk I.kn I.kd) = 0 := by simp only [Gate.start]; rw [List.isEmpty_iff.mp ha]; rfl
    obtain ⟨-, hout⟩ := hFt t (by omega)
    rw [hout, hk0]; simp [addr]
  ---------------------------------------------------------------- the walk: the enable stays open after ram_clk rises
  have hW := tab_mem hB hck0 hck1 (I.r k) I.roots I.val I.Smax t0 hchk
    (fun r hr => hcgSub (mem_cone_r hk hr) (pins_of_chkM hchk hr)) hS
    (fun r hr f hf t h1 h2 => by
      have hst' : r ∈ I.store k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      have h3 := hstOK r hst'
      simp only [storeOK, hf, Bool.and_eq_true, decide_eq_true_eq] at h3
      exact hst k hk r hst' t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hqn, hqb⟩ | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val I.nC = false := by simpa [RCInst.val] using hCn
        rw [this]; exact hC0 t (by omega) (by omega)
      · have hzv : I.val q.node = false := by
          have := hZ q.node (by simpa using hqz)
          simpa [RCInst.val] using this
        rw [hzv]; exact hz q hq (by simpa using hqz) t h1 h2)
  have hτ1 : t0 + I.b k + 1 ≤ τ := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hErow
    have h := hW _ hm τ (by simp only [RCInst.b] at *; omega) (by simp only [RCInst.b] at *; omega)
    rw [ho] at h
    have hc := hEc τ le_rfl (by omega)
    rw [h] at hc
    rw [hEv] at hc; cases hc
  ---------------------------------------------------------------- the latch
  have hLg := hcgSub mem_cone_L hpins
  have hbands : CBands (pk I.kn I.kd) c I.lg.k (pinArcs I.lg I.lpcs) (I.lo k) (I.hi k) := by
    intro i hi D hD
    exact sumAdm_slice hB hck0 hck1 _ D (hpinsk i hi).1 hD
  have hheldk : ∀ q ∈ I.held, q.1 < I.lg.k := fun q hq => (hheld q hq).1
  have hlookq : ∀ q ∈ I.held, I.held.lookup q.1 = some q.2 := by
    intro q hq; have := hlook q hq; simpa using this
  have hcons : ∀ w : Nat → Bool, (∀ i, i < I.lg.k → (I.held.any fun q => q.1 == i) = true →
      w i = (I.held.lookup i).getD false) → ∀ q ∈ I.held, w q.1 = q.2 := by
    intro w hw q hq
    have h3 := hw q.1 (hheldk q hq) (by simp only [List.any_eq_true, beq_iff_eq]; exact ⟨q, hq, rfl⟩)
    rw [h3, hlookq q hq]; rfl
  have hhe := (hpinsk I.le hle).2
  intro s h1 h2
  exact latch_close_pin (src := fun i => (I.lpcs.getD i ⟨0, []⟩).src) hLg hbands hle hld hlj hed hej hdj hfbj
    hloj I.pe I.pd (fun i => I.held.any fun q => q.1 == i) (fun i => (I.held.lookup i).getD false)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).1 hw)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).2 hw)
    τ E (I.We.getD k 0) (I.Wd.getD k 0) (τ + I.aA.getD k 0 - I.aM.getD k 0) (I.Hh.getD k 0) (v ^^ I.pd)
    (fun i hi => (hpinsk i hi).2)
    (fun i hi hh t _ => by
      simp only [List.any_eq_true, beq_iff_eq] at hh
      obtain ⟨q, hq, hqi⟩ := hh
      have h3 := hheld q hq
      simp only [Bool.and_eq_true, List.any_eq_true, beq_iff_eq] at h3
      obtain ⟨-, g, hg, ⟨⟨⟨hgo, hgk⟩, hga⟩, hgi⟩⟩ := h3
      subst hqi
      show x (I.lsrc q.1) t = _
      rw [← hgo, hconst g hg hgk hga t, hlookq q hq, hgi]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nE := hsrce
      rw [this]; exact hEo t (by omega) h4)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nE := hsrce
      rw [this]; exact hEc t h3 h4)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.ld ⟨0, []⟩).src = I.nD := hsrcd
      rw [this, hDO t (by omega) (by omega)])
    (by
      have h5 := cStart_le_m hp I.lg I.lpcs
      have h6 := mOf_pk_le hkd hkn
      have h7 := Nat.mul_le_mul_right (cStartN' I.lg I.lpcs) h6
      omega)
    (by omega) (by omega) (by omega) s (by omega) (by omega)

end Formal.Band.RamCo
