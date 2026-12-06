import Formal.Band.HoldRace
import Formal.Band.TabStable

/-!
# Formal.Band.CloseRace -- a link stage captures its data before it closes, from checked tables (shard A, 2026-11-29)

**Problem, plainly.** Research's rule I: a link stage `C` is fed through an operator (and possibly a branch) by an
upstream link `U`. `C`'s latches are transparent from `C`'s rise to `C`'s fall, so the deadline for their data is the
close. Four-phase order: `U` rises (the data wave starts), then `C` rises, then `U` falls, then `C` falls. Three
forcing walks give lower bounds on the gaps:
- walk 1 (`TabMem`): after `U` rises, `C` stays 0 for at least `r1` (through the joins and the delay line);
- walk 2: after `C` rises, `U` stays 1 for at least `r2` (`C`'s acknowledge reaching `U`);
- walk 3: after `U` falls, `C` stays 1 for at least `r3` (the fall reaching `C`; a delay line's fast fall).
The data (`TabStable`): `U`'s latches and the other sources settle and then hold (premise); the cone settles. The
latch (B's `latch_close_pin`, as in `HoldRace`): its data is settled around its close, so it holds that value after.

**Proved** (`close_safe`): if `instOK I = true`, the gates listed are gates of a well-formed net, `x` a behaviour, the
four-phase waveform at `U` and `C` (rise / fall times `τC`, `τU`, `τF` in that order, and `U` high for at least
`KA3 - UX3 + 1` after its rise: walk 3's forcing needs that long to establish through a delay line at maximum delays;
its premise roots, such as reset, have held since before), each
walk's storage gates at their walk value on the short window just before their own table window (premise: no token
in flight), the walks' premise roots (reset at 0, a branch's other side at 0, its condition at 1) on `[t0, E]`, the
data sources constant from their settle times, `Smax <= t0` and `τF + HhG <= E`, then the latch shows one value on
`[τF + aAG, E]`.

**Not covered:** the premises; which value; that `coneOf` is the route's net.
-/

namespace Formal.Band.CloseRace
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem
  Formal.Band.TabStable Formal.Band.RamSetup Formal.Band.HoldRace Formal.Cells.SpecFbChain Formal.Cells.StartBound
  Formal.Timing.Island

structure CRInst where
  kn : Nat
  kd : Nat
  n : Nat
  nU : Nat
  nC : Nat
  rows1 : List (List MRow)
  roots1 : List Root
  ones1 : List Nat
  zeros1 : List Nat := []
  KA1 : Nat
  rows2 : List (List MRow)
  roots2 : List Root
  ones2 : List Nat
  zeros2 : List Nat
  KA2 : Nat
  rows3 : List (List MRow)
  roots3 : List Root
  ones3 : List Nat
  highs3 : List Nat
  zeros3 : List Nat
  KA3 : Nat
  UX3 : Nat
  rowsS : List (List SRow)
  rootsS : List KRoot
  nD : Nat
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

def CRInst.bd (I : CRInst) (k : Nat) : Bd := ⟨I.kn, I.kd, k, k + 1, I.n⟩
def CRInst.r1 (I : CRInst) (k : Nat) : List MRow := I.rows1.getD k []
def CRInst.r2 (I : CRInst) (k : Nat) : List MRow := I.rows2.getD k []
def CRInst.r3 (I : CRInst) (k : Nat) : List MRow := I.rows3.getD k []
def CRInst.rS (I : CRInst) (k : Nat) : List SRow := I.rowsS.getD k []
def CRInst.val1 (I : CRInst) (u : Nat) : Bool := I.ones1.contains u
def CRInst.val2 (I : CRInst) (u : Nat) : Bool := I.ones2.contains u
def CRInst.val3 (I : CRInst) (u : Nat) : Bool := I.ones3.contains u
def CRInst.lsrc (I : CRInst) (i : Nat) : Nat := (I.lpcs.getD i ⟨0, []⟩).src
def CRInst.lo (I : CRInst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).lo).sum
def CRInst.hi (I : CRInst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).hi).sum
def CRInst.store1 (I : CRInst) (k : Nat) : List MRow := (I.r1 k).filter fun r => r.fb.isSome
def CRInst.store2 (I : CRInst) (k : Nat) : List MRow := (I.r2 k).filter fun r => r.fb.isSome
def CRInst.store3 (I : CRInst) (k : Nat) : List MRow := (I.r3 k).filter fun r => r.fb.isSome
/-- the walk-end windows: `C` 0 in walk 1, `U` 1 in walk 2, `C` 1 in walk 3 -/
def CRInst.b1 (I : CRInst) (k : Nat) : Nat := (mRowOf (I.r1 k) I.nC).bo
def CRInst.b2 (I : CRInst) (k : Nat) : Nat := (mRowOf (I.r2 k) I.nU).bo
def CRInst.b3 (I : CRInst) (k : Nat) : Nat := (mRowOf (I.r3 k) I.nC).bo

/-- a storage row's premise window lies inside its walk's quiet window -/
def storeOK (B : Bd) (KA : Nat) (r : MRow) : Bool :=
  match r.fb with
  | some f => decide (r.U B f ≤ r.ao) && decide (r.ao ≤ KA)
  | none => true

def sliceOK (I : CRInst) (k : Nat) : Bool :=
  -- walk 1: rooted at U (0 on its quiet window), ends at C (0)
  chkM (I.bd k) (I.r1 k) I.roots1 I.val1 I.Smax &&
  (I.store1 k).all (storeOK (I.bd k) I.KA1) &&
  isMRow (I.r1 k) I.nC && !I.ones1.contains I.nC && decide ((mRowOf (I.r1 k) I.nC).ao ≤ I.KA1) &&
  -- walk 2: rooted at C (0 before it rises) and the premise zeros, ends at U (1)
  chkM (I.bd k) (I.r2 k) I.roots2 I.val2 I.Smax &&
  (I.store2 k).all (storeOK (I.bd k) I.KA2) &&
  isMRow (I.r2 k) I.nU && I.ones2.contains I.nU && decide ((mRowOf (I.r2 k) I.nU).ao ≤ I.KA2) &&
  -- walk 3: rooted at U (1 before it falls) and the premise highs, ends at C (1)
  chkM (I.bd k) (I.r3 k) I.roots3 I.val3 I.Smax &&
  (I.store3 k).all (storeOK (I.bd k) I.KA3) &&
  isMRow (I.r3 k) I.nC && I.ones3.contains I.nC && decide ((mRowOf (I.r3 k) I.nC).ao ≤ I.KA3) &&
  -- the chain of events (see close_safe): each walk's quiet window starts after the previous event
  decide (I.KA2 ≤ I.b1 k) && decide (I.KA2 + 1 ≤ I.b2 k) && decide (I.KA3 + 1 ≤ I.b3 k) &&
  -- the data
  chkS (I.bd k) (I.rS k) I.rootsS I.Smax && (isSRow (I.rS k) I.nD || isKRoot I.rootsS I.nD) &&
  -- the latch: pins ordered and bounded, the windows of latch_close_pin
  (List.range I.lg.k).all (fun i => ordB (pinArcs I.lg I.lpcs i) && decide (I.hi k i ≤ I.Hh.getD k 0)) &&
  decide (1 ≤ I.lo k I.lj) &&
  decide (I.hi k I.le + I.aM.getD k 0 ≤ I.aA.getD k 0 + I.We.getD k 0) &&
  decide (I.hi k I.ld + I.aM.getD k 0 ≤ I.aA.getD k 0 + I.Wd.getD k 0) &&
  decide (I.aA.getD k 0 + I.hi k I.lj ≤ I.lo k I.le + I.aM.getD k 0) &&
  decide (I.aM.getD k 0 ≤ I.b1 k) &&
  -- the margin: the close comes after the data settled plus the latch's data window
  decide (aoS (I.rS k) I.rootsS I.nD + I.Wd.getD k 0 ≤ I.b1 k + 1 + (I.b2 k - I.KA2) + (I.b3 k - I.KA3)) &&
  -- the enable is open on the window before the close
  decide (I.We.getD k 0 ≤ (I.b2 k - I.KA2) + (I.b3 k - I.KA3)) &&
  decide (I.Hh.getD k 0 ≤ I.HhG) && decide (I.aA.getD k 0 ≤ I.aAG)

def instOK (I : CRInst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) && decide (I.nU ≠ I.nC) &&
  I.roots1.all (fun q => q.node == I.nU && decide (q.bo ≤ I.KA1)) && !I.ones1.contains I.nU &&
  I.roots2.all (fun q => (q.node == I.nC && decide (q.bo ≤ I.KA2)) ||
    (I.zeros2.contains q.node && decide (q.bo ≤ I.KA2 + I.HhG))) &&
  !I.ones2.contains I.nC && I.zeros2.all (fun z => !I.ones2.contains z) &&
  decide (I.UX3 ≤ I.KA1 + 1) &&
  I.roots3.all (fun q => (q.node == I.nU && decide (q.bo ≤ I.KA3) && decide (I.UX3 ≤ q.ao)) ||
    (I.highs3.contains q.node && decide (q.bo ≤ I.KA3 + I.HhG)) ||
    (I.zeros3.contains q.node && decide (q.bo ≤ I.KA3 + I.HhG))) &&
  I.ones3.contains I.nU && I.highs3.all (fun h => I.ones3.contains h) &&
  I.zeros3.all (fun z => !I.ones3.contains z) &&
  I.rootsS.all (fun q => q.val == none) &&
  pinsOK I.lg I.lpcs && decide (I.le < I.lg.k) && decide (I.ld < I.lg.k) && decide (I.lj < I.lg.k) &&
  decide (I.le ≠ I.ld) && decide (I.le ≠ I.lj) && decide (I.ld ≠ I.lj) &&
  decide (I.lsrc I.lj = I.lg.out) && decide (I.lsrc I.le = I.nC) && decide (I.lsrc I.ld = I.nD) &&
  decide (I.pe = false) &&
  latchB I.lg.k I.lg.init I.le I.ld I.lj I.pe I.pd I.held &&
  I.held.all (fun h => decide (h.1 < I.lg.k) && I.lconst.any fun g => g.out == I.lsrc h.1 && g.k == 0 &&
    g.arcs.isEmpty && g.init.testBit 0 == h.2) &&
  I.held.all (fun q => I.held.lookup q.1 == some q.2) &&
  decide (2 * cStartN' I.lg I.lpcs ≤ I.Smax) &&
  (List.range I.n).all (sliceOK I)

/-- `instOK` with walk 1's premise roots `zeros1` (a mux's or a merge's other arm at 0). -/
def instOKm (I : CRInst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) && decide (I.nU ≠ I.nC) &&
  I.roots1.all (fun q => (q.node == I.nU && decide (q.bo ≤ I.KA1)) ||
    (I.zeros1.contains q.node && decide (q.bo ≤ I.KA1 + I.HhG))) && !I.ones1.contains I.nU &&
  I.zeros1.all (fun z => !I.ones1.contains z) &&
  I.roots2.all (fun q => (q.node == I.nC && decide (q.bo ≤ I.KA2)) ||
    (I.zeros2.contains q.node && decide (q.bo ≤ I.KA2 + I.HhG))) &&
  !I.ones2.contains I.nC && I.zeros2.all (fun z => !I.ones2.contains z) &&
  decide (I.UX3 ≤ I.KA1 + 1) &&
  I.roots3.all (fun q => (q.node == I.nU && decide (q.bo ≤ I.KA3) && decide (I.UX3 ≤ q.ao)) ||
    (I.highs3.contains q.node && decide (q.bo ≤ I.KA3 + I.HhG)) ||
    (I.zeros3.contains q.node && decide (q.bo ≤ I.KA3 + I.HhG))) &&
  I.ones3.contains I.nU && I.highs3.all (fun h => I.ones3.contains h) &&
  I.zeros3.all (fun z => !I.ones3.contains z) &&
  I.rootsS.all (fun q => q.val == none) &&
  pinsOK I.lg I.lpcs && decide (I.le < I.lg.k) && decide (I.ld < I.lg.k) && decide (I.lj < I.lg.k) &&
  decide (I.le ≠ I.ld) && decide (I.le ≠ I.lj) && decide (I.ld ≠ I.lj) &&
  decide (I.lsrc I.lj = I.lg.out) && decide (I.lsrc I.le = I.nC) && decide (I.lsrc I.ld = I.nD) &&
  decide (I.pe = false) &&
  latchB I.lg.k I.lg.init I.le I.ld I.lj I.pe I.pd I.held &&
  I.held.all (fun h => decide (h.1 < I.lg.k) && I.lconst.any fun g => g.out == I.lsrc h.1 && g.k == 0 &&
    g.arcs.isEmpty && g.init.testBit 0 == h.2) &&
  I.held.all (fun q => I.held.lookup q.1 == some q.2) &&
  decide (2 * cStartN' I.lg I.lpcs ≤ I.Smax) &&
  (List.range I.n).all (sliceOK I)

/-- Walks 1 and 2 already keep `U` high long enough for walk 3, in every slice: then the U-high premise is derived. -/
def autoU (I : CRInst) : Bool :=
  (List.range I.n).all fun k => decide (I.KA1 + I.KA3 + 1 ≤ I.b1 k + (I.b2 k - I.KA2) + I.UX3)

def coneOf (I : CRInst) : List Gate :=
  (I.lg :: I.lpcs.flatMap PinChain.chain) ++ I.lconst ++
  ((List.range I.n).flatMap fun k => (I.r1 k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.r2 k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.r3 k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.rS k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain)

/-- membership of each segment of `coneOf` -/
theorem mem_cone_r1 {I : CRInst} {k : Nat} (hk : k < I.n) {r : MRow} (hr : r ∈ I.r1 k) :
    r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := fun _g hg =>
  List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _ (List.mem_append_right _
    (List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩))))
theorem mem_cone_r2 {I : CRInst} {k : Nat} (hk : k < I.n) {r : MRow} (hr : r ∈ I.r2 k) :
    r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := fun _g hg =>
  List.mem_append_left _ (List.mem_append_left _ (List.mem_append_right _
    (List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩)))
theorem mem_cone_r3 {I : CRInst} {k : Nat} (hk : k < I.n) {r : MRow} (hr : r ∈ I.r3 k) :
    r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := fun _g hg =>
  List.mem_append_left _ (List.mem_append_right _
    (List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩))
theorem mem_cone_rS {I : CRInst} {k : Nat} (hk : k < I.n) {r : SRow} (hr : r ∈ I.rS k) :
    r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := fun _g hg =>
  List.mem_append_right _
    (List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩)
theorem mem_cone_L {I : CRInst} : I.lg :: I.lpcs.flatMap PinChain.chain ⊆ coneOf I := fun _g hg =>
  List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _
    (List.mem_append_left _ hg))))
theorem mem_cone_const {I : CRInst} : I.lconst ⊆ coneOf I := fun _g hg =>
  List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _
    (List.mem_append_right _ hg))))

theorem pins_of_chkM {B : Bd} {rows : List MRow} {roots : List Root} {val : Nat → Bool} {Smax : Nat}
    (h : chkM B rows roots val Smax = true) {r : MRow} (hr : r ∈ rows) : pinsOK r.gate r.pcs = true := by
  simp only [chkM, Bool.and_eq_true, List.all_eq_true] at h
  have h2 := h.2 r hr
  simp only [mRowOK, Bool.and_eq_true] at h2
  exact h2.1.1.1.1.1

theorem pins_of_chkS {B : Bd} {rows : List SRow} {roots : List KRoot} {Smax : Nat}
    (h : chkS B rows roots Smax = true) {r : SRow} (hr : r ∈ rows) : pinsOK r.gate r.pcs = true := by
  simp only [chkS, Bool.and_eq_true, List.all_eq_true] at h
  have h2 := h.2 r hr
  simp only [sRowOK, Bool.and_eq_true] at h2
  exact h2.1.1.1.1.1

/-- **A link stage captures its data before it closes, from checked tables.** -/
theorem close_safe (I : CRInst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates)
    (t0 τC τU τF E : Nat) (hS : I.Smax ≤ t0)
    (hU0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x I.nU t = false)
    (hU1 : ∀ t, t0 + I.KA1 + 1 ≤ t → t < τU → x I.nU t = true)
    (hUf : x I.nU τU = false)
    (hC0 : ∀ t, t0 ≤ t → t < τC → x I.nC t = false)
    (hCr : x I.nC τC = true)
    (hC1 : ∀ t, τC ≤ t → t < τF → x I.nC t = true)
    (hCf : ∀ t, τF ≤ t → t ≤ E → x I.nC t = false)
    (hord : t0 + I.KA1 + 1 ≤ τC ∧ τC < τU ∧ τU < τF)
    (hst1 : ∀ k, k < I.n → ∀ r ∈ I.store1 k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x r.gate.out t = I.val1 r.gate.out)
    (hst2 : ∀ k, k < I.n → ∀ r ∈ I.store2 k, ∀ f, r.fb = some f → ∀ t, τC + r.ao ≤ t + r.U (I.bd k) f + I.KA2 + 1 →
      t + I.KA2 + 1 < τC + r.ao → x r.gate.out t = I.val2 r.gate.out)
    (hst3 : ∀ k, k < I.n → ∀ r ∈ I.store3 k, ∀ f, r.fb = some f → ∀ t, τU + r.ao ≤ t + r.U (I.bd k) f + I.KA3 + 1 →
      t + I.KA3 + 1 < τU + r.ao → x r.gate.out t = I.val3 r.gate.out)
    (hUlong : t0 + I.KA1 + I.KA3 + 2 ≤ τU + I.UX3)
    (hz2 : ∀ q ∈ I.roots2, I.zeros2.contains q.node = true → ∀ t, τC + q.ao ≤ t + I.KA2 + 1 →
      t + I.KA2 + 1 ≤ τC + q.bo → x q.node t = false)
    (hh3 : ∀ q ∈ I.roots3, I.highs3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = true)
    (hz3 : ∀ q ∈ I.roots3, I.zeros3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = false)
    (hstab : ∀ q ∈ I.rootsS, ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v)
    (hE : τF + I.HhG ≤ E) :
    ∃ v : Bool, ∀ s, τF + I.aAG ≤ s → s ≤ E → x I.lg.out s = v := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hUC⟩, hR1⟩, hU1n⟩, hR2⟩, hC2n⟩, hZ2⟩, hUX⟩, hR3⟩, hU3⟩, hH3⟩, hZ3⟩, hRS⟩, hpins⟩, hle⟩, hld⟩, hlj⟩, hed⟩, hej⟩, hdj⟩, hfbj⟩, hsrce⟩, hsrcd⟩, hpe⟩, hlatch⟩, hheld⟩, hlook⟩, hSm⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hchk1, hst1OK⟩, hC1row⟩, hC1v⟩, hao1⟩, hchk2⟩, hst2OK⟩, hU2row⟩, hU2v⟩, hao2⟩, hchk3⟩, hst3OK⟩, hC3row⟩, hC3v⟩, hao3⟩, hb1⟩, hb2⟩, hb3⟩, hchkS⟩, hDrow⟩, hpinsk⟩, hloj⟩, hAe⟩, hAd⟩, hloop⟩, hAm⟩, hmarg⟩, hWe⟩, hHh⟩, haA⟩ := hs
  obtain ⟨hτC, hCU, hUF⟩ := hord
  have hcgG : ∀ {g : Gate} {pcs : List PinChain}, g ∈ N.gates → (∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hg hch hpi => collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) _ hpi
      (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)
  have hcgSub : ∀ {g : Gate} {pcs : List PinChain}, g :: pcs.flatMap PinChain.chain ⊆ coneOf I →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hsub hpi => hcgG (hmem _ (hsub List.mem_cons_self)) (fun g hg => hmem g (hsub (List.mem_cons_of_mem _ hg))) hpi
  -- constants listed in lconst hold their INIT bit
  have hconst : ∀ g ∈ I.lconst, g.k = 0 → g.arcs.isEmpty = true → ∀ t, x g.out t = g.init.testBit 0 := by
    intro g hg hk0 ha t
    have hgN : g ∈ N.gates := hmem g (mem_cone_const hg)
    obtain ⟨F, -, hFt⟩ := hall g hgN
    have hst0 : g.start (pk I.kn I.kd) = 0 := by simp only [Gate.start]; rw [List.isEmpty_iff.mp ha]; rfl
    obtain ⟨-, hout⟩ := hFt t (by omega)
    rw [hout, hk0]; simp [addr]
  ---------------------------------------------------------------- walk 1: C stays 0 after U rises
  have hW1 := tab_mem hB hck0 hck1 (I.r1 k) I.roots1 I.val1 I.Smax t0 hchk1
    (fun r hr => hcgSub (mem_cone_r1 hk hr) (pins_of_chkM hchk1 hr)) hS
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store1 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      have h3 := hst1OK r hst
      simp only [storeOK, hf, Bool.and_eq_true, decide_eq_true_eq] at h3
      exact hst1 k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR1 q hq
      simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rw [hq'.1]
      have : I.val1 I.nU = false := by simpa [CRInst.val1] using hU1n
      rw [this]; exact hU0 t (by omega) (by omega))
  have hτC1 : t0 + I.b1 k + 1 ≤ τC := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC1row
    have h := hW1 _ hm τC (by simp only [CRInst.b1] at *; omega) (by simp only [CRInst.b1] at *; omega)
    rw [ho] at h
    have : I.val1 I.nC = false := by simpa [CRInst.val1] using hC1v
    rw [this, hCr] at h; cases h
  ---------------------------------------------------------------- walk 2: U stays 1 after C rises
  set t2 := τC - (I.KA2 + 1) with ht2
  have ht2e : t2 + I.KA2 + 1 = τC := by omega
  have hW2 := tab_mem hB hck0 hck1 (I.r2 k) I.roots2 I.val2 I.Smax t2 hchk2
    (fun r hr => hcgSub (mem_cone_r2 hk hr) (pins_of_chkM hchk2 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store2 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst2 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR2 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hqn, hqb⟩ | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val2 I.nC = false := by simpa [CRInst.val2] using hC2n
        rw [this]; exact hC0 t (by omega) (by omega)
      · have hz : I.val2 q.node = false := by
          have := hZ2 q.node (by simpa using hqz)
          simpa [CRInst.val2] using this
        rw [hz]; exact hz2 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτU1 : t2 + I.b2 k + 1 ≤ τU := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hU2row
    have h := hW2 _ hm τU (by simp only [CRInst.b2] at *; omega) (by simp only [CRInst.b2] at *; omega)
    rw [ho] at h
    have : I.val2 I.nU = true := by simpa [CRInst.val2] using hU2v
    rw [this, hUf] at h; cases h
  ---------------------------------------------------------------- walk 3: C stays 1 after U falls
  set t3 := τU - (I.KA3 + 1) with ht3
  have ht3e : t3 + I.KA3 + 1 = τU := by omega
  have ht3U : t0 + I.KA1 + 1 ≤ t3 + I.UX3 := by omega
  have ht30 : t0 ≤ t3 := by omega
  have hW3 := tab_mem hB hck0 hck1 (I.r3 k) I.roots3 I.val3 I.Smax t3 hchk3
    (fun r hr => hcgSub (mem_cone_r3 hk hr) (pins_of_chkM hchk3 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store3 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst3 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR3 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with (⟨⟨hqn, hqb⟩, hqa⟩ | ⟨hqh, hqb⟩) | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val3 I.nU = true := by simpa [CRInst.val3] using hU3
        rw [this]; exact hU1 t (by omega) (by omega)
      · have hh : I.val3 q.node = true := by
          have := hH3 q.node (by simpa using hqh)
          simpa [CRInst.val3] using this
        rw [hh]; exact hh3 q hq (by simpa using hqh) t (by omega) (by omega)
      · have hz : I.val3 q.node = false := by
          have := hZ3 q.node (by simpa using hqz)
          simpa [CRInst.val3] using this
        rw [hz]; exact hz3 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτF1 : t3 + I.b3 k + 1 ≤ τF := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC3row
    have h := hW3 _ hm τF (by simp only [CRInst.b3] at *; omega) (by simp only [CRInst.b3] at *; omega)
    rw [ho] at h
    have : I.val3 I.nC = true := by simpa [CRInst.val3] using hC3v
    rw [this, hCf τF le_rfl (by omega)] at h; cases h
  ---------------------------------------------------------------- the data
  have hDt := tab_stable hB hck0 hck1 (I.rS k) I.rootsS I.Smax t0 E hchkS
    (fun r hr => hcgSub (mem_cone_rS hk hr) (pins_of_chkS hchkS hr)) hS
    (fun q hq t h1 h2 b hbv => by
      have := hRS q hq
      simp only [beq_iff_eq] at this
      rw [this] at hbv; cases hbv)
    (fun q hq _ => hstab q hq)
  have hDv : ∃ wD, ∀ t, t0 + aoS (I.rS k) I.rootsS I.nD ≤ t → t ≤ E → x I.nD t = wD := by
    by_cases hrow : isSRow (I.rS k) I.nD = true
    · obtain ⟨hDm, hDo⟩ := sRowOf_mem hrow
      obtain ⟨wD, hwD⟩ := hDt _ hDm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrow, if_true] at h1
      have := hwD t h1 h2
      rwa [hDo] at this
    · have hrowF : isSRow (I.rS k) I.nD = false := by simpa using hrow
      have hroot : isKRoot I.rootsS I.nD = true := by
        rw [hrowF, Bool.false_or] at hDrow; exact hDrow
      obtain ⟨hqm, hqo⟩ := kRootOf_mem hroot
      obtain ⟨wD, hwD⟩ := hstab _ hqm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrowF, Bool.false_eq_true, if_false] at h1
      have := hwD t h1 h2
      rwa [hqo] at this
  obtain ⟨wD, hwD⟩ := hDv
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
  have hchain : t0 + I.b1 k + 1 + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  have hCF : τC + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  refine ⟨wD ^^ I.pd, fun s h1 h2 => ?_⟩
  exact latch_close_pin (src := fun i => (I.lpcs.getD i ⟨0, []⟩).src) hLg hbands hle hld hlj hed hej hdj hfbj
    hloj I.pe I.pd (fun i => I.held.any fun q => q.1 == i) (fun i => (I.held.lookup i).getD false)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).1 hw)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).2 hw)
    τF E (I.We.getD k 0) (I.Wd.getD k 0) (τF + I.aA.getD k 0 - I.aM.getD k 0) (I.Hh.getD k 0) (wD ^^ I.pd)
    (fun i hi => (hpinsk i hi).2)
    (fun i hi hh t _ => by
      simp only [List.any_eq_true, beq_iff_eq] at hh
      obtain ⟨q, hq, hqi⟩ := hh
      have h3 := hheld q hq
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, beq_iff_eq] at h3
      obtain ⟨-, g, hg, ⟨⟨⟨hgo, hgk⟩, hga⟩, hgi⟩⟩ := h3
      subst hqi
      show x (I.lsrc q.1) t = _
      rw [← hgo, hconst g hg hgk hga t, hlookq q hq, hgi]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hC1 t (by omega) h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hCf t h3 h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.ld ⟨0, []⟩).src = I.nD := hsrcd
      have hhe := (hpinsk I.le hle).2
      rw [this, hwD t (by omega) (by omega)])
    (by
      have h5 := cStart_le_m hp I.lg I.lpcs
      have h6 := mOf_pk_le hkd hkn
      have h7 := Nat.mul_le_mul_right (cStartN' I.lg I.lpcs) h6
      omega)
    (by omega) (by omega) (by omega) s (by omega) (by omega)


/-- **`close_safe` with walk 1's premise roots** (`zeros1`: a mux's or a merge's other arm held at 0 on `[t0, E]`). -/
theorem close_safe_m (I : CRInst) (hI : instOKm I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates)
    (t0 τC τU τF E : Nat) (hS : I.Smax ≤ t0)
    (hU0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x I.nU t = false)
    (hU1 : ∀ t, t0 + I.KA1 + 1 ≤ t → t < τU → x I.nU t = true)
    (hUf : x I.nU τU = false)
    (hC0 : ∀ t, t0 ≤ t → t < τC → x I.nC t = false)
    (hCr : x I.nC τC = true)
    (hC1 : ∀ t, τC ≤ t → t < τF → x I.nC t = true)
    (hCf : ∀ t, τF ≤ t → t ≤ E → x I.nC t = false)
    (hord : t0 + I.KA1 + 1 ≤ τC ∧ τC < τU ∧ τU < τF)
    (hst1 : ∀ k, k < I.n → ∀ r ∈ I.store1 k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x r.gate.out t = I.val1 r.gate.out)
    (hst2 : ∀ k, k < I.n → ∀ r ∈ I.store2 k, ∀ f, r.fb = some f → ∀ t, τC + r.ao ≤ t + r.U (I.bd k) f + I.KA2 + 1 →
      t + I.KA2 + 1 < τC + r.ao → x r.gate.out t = I.val2 r.gate.out)
    (hst3 : ∀ k, k < I.n → ∀ r ∈ I.store3 k, ∀ f, r.fb = some f → ∀ t, τU + r.ao ≤ t + r.U (I.bd k) f + I.KA3 + 1 →
      t + I.KA3 + 1 < τU + r.ao → x r.gate.out t = I.val3 r.gate.out)
    (hUlong : t0 + I.KA1 + I.KA3 + 2 ≤ τU + I.UX3)
    (hz1 : ∀ q ∈ I.roots1, I.zeros1.contains q.node = true → ∀ t, t0 + q.ao ≤ t → t ≤ t0 + q.bo →
      x q.node t = false)
    (hz2 : ∀ q ∈ I.roots2, I.zeros2.contains q.node = true → ∀ t, τC + q.ao ≤ t + I.KA2 + 1 →
      t + I.KA2 + 1 ≤ τC + q.bo → x q.node t = false)
    (hh3 : ∀ q ∈ I.roots3, I.highs3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = true)
    (hz3 : ∀ q ∈ I.roots3, I.zeros3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = false)
    (hstab : ∀ q ∈ I.rootsS, ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v)
    (hE : τF + I.HhG ≤ E) :
    ∃ v : Bool, ∀ s, τF + I.aAG ≤ s → s ≤ E → x I.lg.out s = v := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOKm, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hUC⟩, hR1⟩, hU1n⟩, hZ1⟩, hR2⟩, hC2n⟩, hZ2⟩, hUX⟩, hR3⟩, hU3⟩, hH3⟩, hZ3⟩, hRS⟩, hpins⟩, hle⟩, hld⟩, hlj⟩, hed⟩, hej⟩, hdj⟩, hfbj⟩, hsrce⟩, hsrcd⟩, hpe⟩, hlatch⟩, hheld⟩, hlook⟩, hSm⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hchk1, hst1OK⟩, hC1row⟩, hC1v⟩, hao1⟩, hchk2⟩, hst2OK⟩, hU2row⟩, hU2v⟩, hao2⟩, hchk3⟩, hst3OK⟩, hC3row⟩, hC3v⟩, hao3⟩, hb1⟩, hb2⟩, hb3⟩, hchkS⟩, hDrow⟩, hpinsk⟩, hloj⟩, hAe⟩, hAd⟩, hloop⟩, hAm⟩, hmarg⟩, hWe⟩, hHh⟩, haA⟩ := hs
  obtain ⟨hτC, hCU, hUF⟩ := hord
  have hcgG : ∀ {g : Gate} {pcs : List PinChain}, g ∈ N.gates → (∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hg hch hpi => collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) _ hpi
      (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)
  have hcgSub : ∀ {g : Gate} {pcs : List PinChain}, g :: pcs.flatMap PinChain.chain ⊆ coneOf I →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hsub hpi => hcgG (hmem _ (hsub List.mem_cons_self)) (fun g hg => hmem g (hsub (List.mem_cons_of_mem _ hg))) hpi
  -- constants listed in lconst hold their INIT bit
  have hconst : ∀ g ∈ I.lconst, g.k = 0 → g.arcs.isEmpty = true → ∀ t, x g.out t = g.init.testBit 0 := by
    intro g hg hk0 ha t
    have hgN : g ∈ N.gates := hmem g (mem_cone_const hg)
    obtain ⟨F, -, hFt⟩ := hall g hgN
    have hst0 : g.start (pk I.kn I.kd) = 0 := by simp only [Gate.start]; rw [List.isEmpty_iff.mp ha]; rfl
    obtain ⟨-, hout⟩ := hFt t (by omega)
    rw [hout, hk0]; simp [addr]
  ---------------------------------------------------------------- walk 1: C stays 0 after U rises
  have hW1 := tab_mem hB hck0 hck1 (I.r1 k) I.roots1 I.val1 I.Smax t0 hchk1
    (fun r hr => hcgSub (mem_cone_r1 hk hr) (pins_of_chkM hchk1 hr)) hS
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store1 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      have h3 := hst1OK r hst
      simp only [storeOK, hf, Bool.and_eq_true, decide_eq_true_eq] at h3
      exact hst1 k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR1 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hqn, hqb⟩ | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val1 I.nU = false := by simpa [CRInst.val1] using hU1n
        rw [this]; exact hU0 t (by omega) (by omega)
      · have hz : I.val1 q.node = false := by
          have := hZ1 q.node (by simpa using hqz)
          simpa [CRInst.val1] using this
        rw [hz]; exact hz1 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτC1 : t0 + I.b1 k + 1 ≤ τC := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC1row
    have h := hW1 _ hm τC (by simp only [CRInst.b1] at *; omega) (by simp only [CRInst.b1] at *; omega)
    rw [ho] at h
    have : I.val1 I.nC = false := by simpa [CRInst.val1] using hC1v
    rw [this, hCr] at h; cases h
  ---------------------------------------------------------------- walk 2: U stays 1 after C rises
  set t2 := τC - (I.KA2 + 1) with ht2
  have ht2e : t2 + I.KA2 + 1 = τC := by omega
  have hW2 := tab_mem hB hck0 hck1 (I.r2 k) I.roots2 I.val2 I.Smax t2 hchk2
    (fun r hr => hcgSub (mem_cone_r2 hk hr) (pins_of_chkM hchk2 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store2 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst2 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR2 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hqn, hqb⟩ | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val2 I.nC = false := by simpa [CRInst.val2] using hC2n
        rw [this]; exact hC0 t (by omega) (by omega)
      · have hz : I.val2 q.node = false := by
          have := hZ2 q.node (by simpa using hqz)
          simpa [CRInst.val2] using this
        rw [hz]; exact hz2 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτU1 : t2 + I.b2 k + 1 ≤ τU := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hU2row
    have h := hW2 _ hm τU (by simp only [CRInst.b2] at *; omega) (by simp only [CRInst.b2] at *; omega)
    rw [ho] at h
    have : I.val2 I.nU = true := by simpa [CRInst.val2] using hU2v
    rw [this, hUf] at h; cases h
  ---------------------------------------------------------------- walk 3: C stays 1 after U falls
  set t3 := τU - (I.KA3 + 1) with ht3
  have ht3e : t3 + I.KA3 + 1 = τU := by omega
  have ht3U : t0 + I.KA1 + 1 ≤ t3 + I.UX3 := by omega
  have ht30 : t0 ≤ t3 := by omega
  have hW3 := tab_mem hB hck0 hck1 (I.r3 k) I.roots3 I.val3 I.Smax t3 hchk3
    (fun r hr => hcgSub (mem_cone_r3 hk hr) (pins_of_chkM hchk3 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store3 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst3 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR3 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with (⟨⟨hqn, hqb⟩, hqa⟩ | ⟨hqh, hqb⟩) | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val3 I.nU = true := by simpa [CRInst.val3] using hU3
        rw [this]; exact hU1 t (by omega) (by omega)
      · have hh : I.val3 q.node = true := by
          have := hH3 q.node (by simpa using hqh)
          simpa [CRInst.val3] using this
        rw [hh]; exact hh3 q hq (by simpa using hqh) t (by omega) (by omega)
      · have hz : I.val3 q.node = false := by
          have := hZ3 q.node (by simpa using hqz)
          simpa [CRInst.val3] using this
        rw [hz]; exact hz3 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτF1 : t3 + I.b3 k + 1 ≤ τF := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC3row
    have h := hW3 _ hm τF (by simp only [CRInst.b3] at *; omega) (by simp only [CRInst.b3] at *; omega)
    rw [ho] at h
    have : I.val3 I.nC = true := by simpa [CRInst.val3] using hC3v
    rw [this, hCf τF le_rfl (by omega)] at h; cases h
  ---------------------------------------------------------------- the data
  have hDt := tab_stable hB hck0 hck1 (I.rS k) I.rootsS I.Smax t0 E hchkS
    (fun r hr => hcgSub (mem_cone_rS hk hr) (pins_of_chkS hchkS hr)) hS
    (fun q hq t h1 h2 b hbv => by
      have := hRS q hq
      simp only [beq_iff_eq] at this
      rw [this] at hbv; cases hbv)
    (fun q hq _ => hstab q hq)
  have hDv : ∃ wD, ∀ t, t0 + aoS (I.rS k) I.rootsS I.nD ≤ t → t ≤ E → x I.nD t = wD := by
    by_cases hrow : isSRow (I.rS k) I.nD = true
    · obtain ⟨hDm, hDo⟩ := sRowOf_mem hrow
      obtain ⟨wD, hwD⟩ := hDt _ hDm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrow, if_true] at h1
      have := hwD t h1 h2
      rwa [hDo] at this
    · have hrowF : isSRow (I.rS k) I.nD = false := by simpa using hrow
      have hroot : isKRoot I.rootsS I.nD = true := by
        rw [hrowF, Bool.false_or] at hDrow; exact hDrow
      obtain ⟨hqm, hqo⟩ := kRootOf_mem hroot
      obtain ⟨wD, hwD⟩ := hstab _ hqm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrowF, Bool.false_eq_true, if_false] at h1
      have := hwD t h1 h2
      rwa [hqo] at this
  obtain ⟨wD, hwD⟩ := hDv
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
  have hchain : t0 + I.b1 k + 1 + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  have hCF : τC + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  refine ⟨wD ^^ I.pd, fun s h1 h2 => ?_⟩
  exact latch_close_pin (src := fun i => (I.lpcs.getD i ⟨0, []⟩).src) hLg hbands hle hld hlj hed hej hdj hfbj
    hloj I.pe I.pd (fun i => I.held.any fun q => q.1 == i) (fun i => (I.held.lookup i).getD false)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).1 hw)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).2 hw)
    τF E (I.We.getD k 0) (I.Wd.getD k 0) (τF + I.aA.getD k 0 - I.aM.getD k 0) (I.Hh.getD k 0) (wD ^^ I.pd)
    (fun i hi => (hpinsk i hi).2)
    (fun i hi hh t _ => by
      simp only [List.any_eq_true, beq_iff_eq] at hh
      obtain ⟨q, hq, hqi⟩ := hh
      have h3 := hheld q hq
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, beq_iff_eq] at h3
      obtain ⟨-, g, hg, ⟨⟨⟨hgo, hgk⟩, hga⟩, hgi⟩⟩ := h3
      subst hqi
      show x (I.lsrc q.1) t = _
      rw [← hgo, hconst g hg hgk hga t, hlookq q hq, hgi]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hC1 t (by omega) h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hCf t h3 h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.ld ⟨0, []⟩).src = I.nD := hsrcd
      have hhe := (hpinsk I.le hle).2
      rw [this, hwD t (by omega) (by omega)])
    (by
      have h5 := cStart_le_m hp I.lg I.lpcs
      have h6 := mOf_pk_le hkd hkn
      have h7 := Nat.mul_le_mul_right (cStartN' I.lg I.lpcs) h6
      omega)
    (by omega) (by omega) (by omega) s (by omega) (by omega)


/-- **`close_safe` without the U-high premise**: when `autoU I = true`, walks 1 and 2 keep `U` high long enough, so the premise is derived. -/
theorem close_safe_a (I : CRInst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates)
    (t0 τC τU τF E : Nat) (hS : I.Smax ≤ t0)
    (hU0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x I.nU t = false)
    (hU1 : ∀ t, t0 + I.KA1 + 1 ≤ t → t < τU → x I.nU t = true)
    (hUf : x I.nU τU = false)
    (hC0 : ∀ t, t0 ≤ t → t < τC → x I.nC t = false)
    (hCr : x I.nC τC = true)
    (hC1 : ∀ t, τC ≤ t → t < τF → x I.nC t = true)
    (hCf : ∀ t, τF ≤ t → t ≤ E → x I.nC t = false)
    (hord : t0 + I.KA1 + 1 ≤ τC ∧ τC < τU ∧ τU < τF)
    (hst1 : ∀ k, k < I.n → ∀ r ∈ I.store1 k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x r.gate.out t = I.val1 r.gate.out)
    (hst2 : ∀ k, k < I.n → ∀ r ∈ I.store2 k, ∀ f, r.fb = some f → ∀ t, τC + r.ao ≤ t + r.U (I.bd k) f + I.KA2 + 1 →
      t + I.KA2 + 1 < τC + r.ao → x r.gate.out t = I.val2 r.gate.out)
    (hst3 : ∀ k, k < I.n → ∀ r ∈ I.store3 k, ∀ f, r.fb = some f → ∀ t, τU + r.ao ≤ t + r.U (I.bd k) f + I.KA3 + 1 →
      t + I.KA3 + 1 < τU + r.ao → x r.gate.out t = I.val3 r.gate.out)
    (hA : autoU I = true)
    (hz2 : ∀ q ∈ I.roots2, I.zeros2.contains q.node = true → ∀ t, τC + q.ao ≤ t + I.KA2 + 1 →
      t + I.KA2 + 1 ≤ τC + q.bo → x q.node t = false)
    (hh3 : ∀ q ∈ I.roots3, I.highs3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = true)
    (hz3 : ∀ q ∈ I.roots3, I.zeros3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = false)
    (hstab : ∀ q ∈ I.rootsS, ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v)
    (hE : τF + I.HhG ≤ E) :
    ∃ v : Bool, ∀ s, τF + I.aAG ≤ s → s ≤ E → x I.lg.out s = v := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hUC⟩, hR1⟩, hU1n⟩, hR2⟩, hC2n⟩, hZ2⟩, hUX⟩, hR3⟩, hU3⟩, hH3⟩, hZ3⟩, hRS⟩, hpins⟩, hle⟩, hld⟩, hlj⟩, hed⟩, hej⟩, hdj⟩, hfbj⟩, hsrce⟩, hsrcd⟩, hpe⟩, hlatch⟩, hheld⟩, hlook⟩, hSm⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hchk1, hst1OK⟩, hC1row⟩, hC1v⟩, hao1⟩, hchk2⟩, hst2OK⟩, hU2row⟩, hU2v⟩, hao2⟩, hchk3⟩, hst3OK⟩, hC3row⟩, hC3v⟩, hao3⟩, hb1⟩, hb2⟩, hb3⟩, hchkS⟩, hDrow⟩, hpinsk⟩, hloj⟩, hAe⟩, hAd⟩, hloop⟩, hAm⟩, hmarg⟩, hWe⟩, hHh⟩, haA⟩ := hs
  obtain ⟨hτC, hCU, hUF⟩ := hord
  have hcgG : ∀ {g : Gate} {pcs : List PinChain}, g ∈ N.gates → (∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hg hch hpi => collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) _ hpi
      (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)
  have hcgSub : ∀ {g : Gate} {pcs : List PinChain}, g :: pcs.flatMap PinChain.chain ⊆ coneOf I →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hsub hpi => hcgG (hmem _ (hsub List.mem_cons_self)) (fun g hg => hmem g (hsub (List.mem_cons_of_mem _ hg))) hpi
  -- constants listed in lconst hold their INIT bit
  have hconst : ∀ g ∈ I.lconst, g.k = 0 → g.arcs.isEmpty = true → ∀ t, x g.out t = g.init.testBit 0 := by
    intro g hg hk0 ha t
    have hgN : g ∈ N.gates := hmem g (mem_cone_const hg)
    obtain ⟨F, -, hFt⟩ := hall g hgN
    have hst0 : g.start (pk I.kn I.kd) = 0 := by simp only [Gate.start]; rw [List.isEmpty_iff.mp ha]; rfl
    obtain ⟨-, hout⟩ := hFt t (by omega)
    rw [hout, hk0]; simp [addr]
  ---------------------------------------------------------------- walk 1: C stays 0 after U rises
  have hW1 := tab_mem hB hck0 hck1 (I.r1 k) I.roots1 I.val1 I.Smax t0 hchk1
    (fun r hr => hcgSub (mem_cone_r1 hk hr) (pins_of_chkM hchk1 hr)) hS
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store1 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      have h3 := hst1OK r hst
      simp only [storeOK, hf, Bool.and_eq_true, decide_eq_true_eq] at h3
      exact hst1 k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR1 q hq
      simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rw [hq'.1]
      have : I.val1 I.nU = false := by simpa [CRInst.val1] using hU1n
      rw [this]; exact hU0 t (by omega) (by omega))
  have hτC1 : t0 + I.b1 k + 1 ≤ τC := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC1row
    have h := hW1 _ hm τC (by simp only [CRInst.b1] at *; omega) (by simp only [CRInst.b1] at *; omega)
    rw [ho] at h
    have : I.val1 I.nC = false := by simpa [CRInst.val1] using hC1v
    rw [this, hCr] at h; cases h
  ---------------------------------------------------------------- walk 2: U stays 1 after C rises
  set t2 := τC - (I.KA2 + 1) with ht2
  have ht2e : t2 + I.KA2 + 1 = τC := by omega
  have hW2 := tab_mem hB hck0 hck1 (I.r2 k) I.roots2 I.val2 I.Smax t2 hchk2
    (fun r hr => hcgSub (mem_cone_r2 hk hr) (pins_of_chkM hchk2 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store2 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst2 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR2 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hqn, hqb⟩ | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val2 I.nC = false := by simpa [CRInst.val2] using hC2n
        rw [this]; exact hC0 t (by omega) (by omega)
      · have hz : I.val2 q.node = false := by
          have := hZ2 q.node (by simpa using hqz)
          simpa [CRInst.val2] using this
        rw [hz]; exact hz2 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτU1 : t2 + I.b2 k + 1 ≤ τU := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hU2row
    have h := hW2 _ hm τU (by simp only [CRInst.b2] at *; omega) (by simp only [CRInst.b2] at *; omega)
    rw [ho] at h
    have : I.val2 I.nU = true := by simpa [CRInst.val2] using hU2v
    rw [this, hUf] at h; cases h
  ---------------------------------------------------------------- walk 3: C stays 1 after U falls
  have hUlong : t0 + I.KA1 + I.KA3 + 2 ≤ τU + I.UX3 := by
    have := hA
    simp only [autoU, List.all_eq_true, List.mem_range, decide_eq_true_eq] at this
    have h1 := this k hk
    omega
  set t3 := τU - (I.KA3 + 1) with ht3
  have ht3e : t3 + I.KA3 + 1 = τU := by omega
  have ht3U : t0 + I.KA1 + 1 ≤ t3 + I.UX3 := by omega
  have ht30 : t0 ≤ t3 := by omega
  have hW3 := tab_mem hB hck0 hck1 (I.r3 k) I.roots3 I.val3 I.Smax t3 hchk3
    (fun r hr => hcgSub (mem_cone_r3 hk hr) (pins_of_chkM hchk3 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store3 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst3 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR3 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with (⟨⟨hqn, hqb⟩, hqa⟩ | ⟨hqh, hqb⟩) | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val3 I.nU = true := by simpa [CRInst.val3] using hU3
        rw [this]; exact hU1 t (by omega) (by omega)
      · have hh : I.val3 q.node = true := by
          have := hH3 q.node (by simpa using hqh)
          simpa [CRInst.val3] using this
        rw [hh]; exact hh3 q hq (by simpa using hqh) t (by omega) (by omega)
      · have hz : I.val3 q.node = false := by
          have := hZ3 q.node (by simpa using hqz)
          simpa [CRInst.val3] using this
        rw [hz]; exact hz3 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτF1 : t3 + I.b3 k + 1 ≤ τF := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC3row
    have h := hW3 _ hm τF (by simp only [CRInst.b3] at *; omega) (by simp only [CRInst.b3] at *; omega)
    rw [ho] at h
    have : I.val3 I.nC = true := by simpa [CRInst.val3] using hC3v
    rw [this, hCf τF le_rfl (by omega)] at h; cases h
  ---------------------------------------------------------------- the data
  have hDt := tab_stable hB hck0 hck1 (I.rS k) I.rootsS I.Smax t0 E hchkS
    (fun r hr => hcgSub (mem_cone_rS hk hr) (pins_of_chkS hchkS hr)) hS
    (fun q hq t h1 h2 b hbv => by
      have := hRS q hq
      simp only [beq_iff_eq] at this
      rw [this] at hbv; cases hbv)
    (fun q hq _ => hstab q hq)
  have hDv : ∃ wD, ∀ t, t0 + aoS (I.rS k) I.rootsS I.nD ≤ t → t ≤ E → x I.nD t = wD := by
    by_cases hrow : isSRow (I.rS k) I.nD = true
    · obtain ⟨hDm, hDo⟩ := sRowOf_mem hrow
      obtain ⟨wD, hwD⟩ := hDt _ hDm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrow, if_true] at h1
      have := hwD t h1 h2
      rwa [hDo] at this
    · have hrowF : isSRow (I.rS k) I.nD = false := by simpa using hrow
      have hroot : isKRoot I.rootsS I.nD = true := by
        rw [hrowF, Bool.false_or] at hDrow; exact hDrow
      obtain ⟨hqm, hqo⟩ := kRootOf_mem hroot
      obtain ⟨wD, hwD⟩ := hstab _ hqm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrowF, Bool.false_eq_true, if_false] at h1
      have := hwD t h1 h2
      rwa [hqo] at this
  obtain ⟨wD, hwD⟩ := hDv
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
  have hchain : t0 + I.b1 k + 1 + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  have hCF : τC + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  refine ⟨wD ^^ I.pd, fun s h1 h2 => ?_⟩
  exact latch_close_pin (src := fun i => (I.lpcs.getD i ⟨0, []⟩).src) hLg hbands hle hld hlj hed hej hdj hfbj
    hloj I.pe I.pd (fun i => I.held.any fun q => q.1 == i) (fun i => (I.held.lookup i).getD false)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).1 hw)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).2 hw)
    τF E (I.We.getD k 0) (I.Wd.getD k 0) (τF + I.aA.getD k 0 - I.aM.getD k 0) (I.Hh.getD k 0) (wD ^^ I.pd)
    (fun i hi => (hpinsk i hi).2)
    (fun i hi hh t _ => by
      simp only [List.any_eq_true, beq_iff_eq] at hh
      obtain ⟨q, hq, hqi⟩ := hh
      have h3 := hheld q hq
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, beq_iff_eq] at h3
      obtain ⟨-, g, hg, ⟨⟨⟨hgo, hgk⟩, hga⟩, hgi⟩⟩ := h3
      subst hqi
      show x (I.lsrc q.1) t = _
      rw [← hgo, hconst g hg hgk hga t, hlookq q hq, hgi]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hC1 t (by omega) h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hCf t h3 h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.ld ⟨0, []⟩).src = I.nD := hsrcd
      have hhe := (hpinsk I.le hle).2
      rw [this, hwD t (by omega) (by omega)])
    (by
      have h5 := cStart_le_m hp I.lg I.lpcs
      have h6 := mOf_pk_le hkd hkn
      have h7 := Nat.mul_le_mul_right (cStartN' I.lg I.lpcs) h6
      omega)
    (by omega) (by omega) (by omega) s (by omega) (by omega)

/-- **`close_safe_m` without the U-high premise**: when `autoU I = true`, walks 1 and 2 keep `U` high long enough, so the premise is derived. -/
theorem close_safe_ma (I : CRInst) (hI : instOKm I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates)
    (t0 τC τU τF E : Nat) (hS : I.Smax ≤ t0)
    (hU0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x I.nU t = false)
    (hU1 : ∀ t, t0 + I.KA1 + 1 ≤ t → t < τU → x I.nU t = true)
    (hUf : x I.nU τU = false)
    (hC0 : ∀ t, t0 ≤ t → t < τC → x I.nC t = false)
    (hCr : x I.nC τC = true)
    (hC1 : ∀ t, τC ≤ t → t < τF → x I.nC t = true)
    (hCf : ∀ t, τF ≤ t → t ≤ E → x I.nC t = false)
    (hord : t0 + I.KA1 + 1 ≤ τC ∧ τC < τU ∧ τU < τF)
    (hst1 : ∀ k, k < I.n → ∀ r ∈ I.store1 k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA1 → x r.gate.out t = I.val1 r.gate.out)
    (hst2 : ∀ k, k < I.n → ∀ r ∈ I.store2 k, ∀ f, r.fb = some f → ∀ t, τC + r.ao ≤ t + r.U (I.bd k) f + I.KA2 + 1 →
      t + I.KA2 + 1 < τC + r.ao → x r.gate.out t = I.val2 r.gate.out)
    (hst3 : ∀ k, k < I.n → ∀ r ∈ I.store3 k, ∀ f, r.fb = some f → ∀ t, τU + r.ao ≤ t + r.U (I.bd k) f + I.KA3 + 1 →
      t + I.KA3 + 1 < τU + r.ao → x r.gate.out t = I.val3 r.gate.out)
    (hA : autoU I = true)
    (hz1 : ∀ q ∈ I.roots1, I.zeros1.contains q.node = true → ∀ t, t0 + q.ao ≤ t → t ≤ t0 + q.bo →
      x q.node t = false)
    (hz2 : ∀ q ∈ I.roots2, I.zeros2.contains q.node = true → ∀ t, τC + q.ao ≤ t + I.KA2 + 1 →
      t + I.KA2 + 1 ≤ τC + q.bo → x q.node t = false)
    (hh3 : ∀ q ∈ I.roots3, I.highs3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = true)
    (hz3 : ∀ q ∈ I.roots3, I.zeros3.contains q.node = true → ∀ t, τU + q.ao ≤ t + I.KA3 + 1 →
      t + I.KA3 + 1 ≤ τU + q.bo → x q.node t = false)
    (hstab : ∀ q ∈ I.rootsS, ∃ v, ∀ t, t0 + q.ao ≤ t → t ≤ E → x q.node t = v)
    (hE : τF + I.HhG ≤ E) :
    ∃ v : Bool, ∀ s, τF + I.aAG ≤ s → s ≤ E → x I.lg.out s = v := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOKm, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hUC⟩, hR1⟩, hU1n⟩, hZ1⟩, hR2⟩, hC2n⟩, hZ2⟩, hUX⟩, hR3⟩, hU3⟩, hH3⟩, hZ3⟩, hRS⟩, hpins⟩, hle⟩, hld⟩, hlj⟩, hed⟩, hej⟩, hdj⟩, hfbj⟩, hsrce⟩, hsrcd⟩, hpe⟩, hlatch⟩, hheld⟩, hlook⟩, hSm⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hchk1, hst1OK⟩, hC1row⟩, hC1v⟩, hao1⟩, hchk2⟩, hst2OK⟩, hU2row⟩, hU2v⟩, hao2⟩, hchk3⟩, hst3OK⟩, hC3row⟩, hC3v⟩, hao3⟩, hb1⟩, hb2⟩, hb3⟩, hchkS⟩, hDrow⟩, hpinsk⟩, hloj⟩, hAe⟩, hAd⟩, hloop⟩, hAm⟩, hmarg⟩, hWe⟩, hHh⟩, haA⟩ := hs
  obtain ⟨hτC, hCU, hUF⟩ := hord
  have hcgG : ∀ {g : Gate} {pcs : List PinChain}, g ∈ N.gates → (∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hg hch hpi => collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) _ hpi
      (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)
  have hcgSub : ∀ {g : Gate} {pcs : List PinChain}, g :: pcs.flatMap PinChain.chain ⊆ coneOf I →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hsub hpi => hcgG (hmem _ (hsub List.mem_cons_self)) (fun g hg => hmem g (hsub (List.mem_cons_of_mem _ hg))) hpi
  -- constants listed in lconst hold their INIT bit
  have hconst : ∀ g ∈ I.lconst, g.k = 0 → g.arcs.isEmpty = true → ∀ t, x g.out t = g.init.testBit 0 := by
    intro g hg hk0 ha t
    have hgN : g ∈ N.gates := hmem g (mem_cone_const hg)
    obtain ⟨F, -, hFt⟩ := hall g hgN
    have hst0 : g.start (pk I.kn I.kd) = 0 := by simp only [Gate.start]; rw [List.isEmpty_iff.mp ha]; rfl
    obtain ⟨-, hout⟩ := hFt t (by omega)
    rw [hout, hk0]; simp [addr]
  ---------------------------------------------------------------- walk 1: C stays 0 after U rises
  have hW1 := tab_mem hB hck0 hck1 (I.r1 k) I.roots1 I.val1 I.Smax t0 hchk1
    (fun r hr => hcgSub (mem_cone_r1 hk hr) (pins_of_chkM hchk1 hr)) hS
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store1 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      have h3 := hst1OK r hst
      simp only [storeOK, hf, Bool.and_eq_true, decide_eq_true_eq] at h3
      exact hst1 k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR1 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hqn, hqb⟩ | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val1 I.nU = false := by simpa [CRInst.val1] using hU1n
        rw [this]; exact hU0 t (by omega) (by omega)
      · have hz : I.val1 q.node = false := by
          have := hZ1 q.node (by simpa using hqz)
          simpa [CRInst.val1] using this
        rw [hz]; exact hz1 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτC1 : t0 + I.b1 k + 1 ≤ τC := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC1row
    have h := hW1 _ hm τC (by simp only [CRInst.b1] at *; omega) (by simp only [CRInst.b1] at *; omega)
    rw [ho] at h
    have : I.val1 I.nC = false := by simpa [CRInst.val1] using hC1v
    rw [this, hCr] at h; cases h
  ---------------------------------------------------------------- walk 2: U stays 1 after C rises
  set t2 := τC - (I.KA2 + 1) with ht2
  have ht2e : t2 + I.KA2 + 1 = τC := by omega
  have hW2 := tab_mem hB hck0 hck1 (I.r2 k) I.roots2 I.val2 I.Smax t2 hchk2
    (fun r hr => hcgSub (mem_cone_r2 hk hr) (pins_of_chkM hchk2 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store2 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst2 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR2 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hqn, hqb⟩ | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val2 I.nC = false := by simpa [CRInst.val2] using hC2n
        rw [this]; exact hC0 t (by omega) (by omega)
      · have hz : I.val2 q.node = false := by
          have := hZ2 q.node (by simpa using hqz)
          simpa [CRInst.val2] using this
        rw [hz]; exact hz2 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτU1 : t2 + I.b2 k + 1 ≤ τU := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hU2row
    have h := hW2 _ hm τU (by simp only [CRInst.b2] at *; omega) (by simp only [CRInst.b2] at *; omega)
    rw [ho] at h
    have : I.val2 I.nU = true := by simpa [CRInst.val2] using hU2v
    rw [this, hUf] at h; cases h
  ---------------------------------------------------------------- walk 3: C stays 1 after U falls
  have hUlong : t0 + I.KA1 + I.KA3 + 2 ≤ τU + I.UX3 := by
    have := hA
    simp only [autoU, List.all_eq_true, List.mem_range, decide_eq_true_eq] at this
    have h1 := this k hk
    omega
  set t3 := τU - (I.KA3 + 1) with ht3
  have ht3e : t3 + I.KA3 + 1 = τU := by omega
  have ht3U : t0 + I.KA1 + 1 ≤ t3 + I.UX3 := by omega
  have ht30 : t0 ≤ t3 := by omega
  have hW3 := tab_mem hB hck0 hck1 (I.r3 k) I.roots3 I.val3 I.Smax t3 hchk3
    (fun r hr => hcgSub (mem_cone_r3 hk hr) (pins_of_chkM hchk3 hr)) (by omega)
    (fun r hr f hf t h1 h2 => by
      have hst : r ∈ I.store3 k := List.mem_filter.mpr ⟨hr, by simp [hf]⟩
      exact hst3 k hk r hst f hf t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hR3 q hq
      simp only [Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with (⟨⟨hqn, hqb⟩, hqa⟩ | ⟨hqh, hqb⟩) | ⟨hqz, hqb⟩
      · rw [hqn]
        have : I.val3 I.nU = true := by simpa [CRInst.val3] using hU3
        rw [this]; exact hU1 t (by omega) (by omega)
      · have hh : I.val3 q.node = true := by
          have := hH3 q.node (by simpa using hqh)
          simpa [CRInst.val3] using this
        rw [hh]; exact hh3 q hq (by simpa using hqh) t (by omega) (by omega)
      · have hz : I.val3 q.node = false := by
          have := hZ3 q.node (by simpa using hqz)
          simpa [CRInst.val3] using this
        rw [hz]; exact hz3 q hq (by simpa using hqz) t (by omega) (by omega))
  have hτF1 : t3 + I.b3 k + 1 ≤ τF := by
    by_contra hlt
    obtain ⟨hm, ho⟩ := mRowOf_mem hC3row
    have h := hW3 _ hm τF (by simp only [CRInst.b3] at *; omega) (by simp only [CRInst.b3] at *; omega)
    rw [ho] at h
    have : I.val3 I.nC = true := by simpa [CRInst.val3] using hC3v
    rw [this, hCf τF le_rfl (by omega)] at h; cases h
  ---------------------------------------------------------------- the data
  have hDt := tab_stable hB hck0 hck1 (I.rS k) I.rootsS I.Smax t0 E hchkS
    (fun r hr => hcgSub (mem_cone_rS hk hr) (pins_of_chkS hchkS hr)) hS
    (fun q hq t h1 h2 b hbv => by
      have := hRS q hq
      simp only [beq_iff_eq] at this
      rw [this] at hbv; cases hbv)
    (fun q hq _ => hstab q hq)
  have hDv : ∃ wD, ∀ t, t0 + aoS (I.rS k) I.rootsS I.nD ≤ t → t ≤ E → x I.nD t = wD := by
    by_cases hrow : isSRow (I.rS k) I.nD = true
    · obtain ⟨hDm, hDo⟩ := sRowOf_mem hrow
      obtain ⟨wD, hwD⟩ := hDt _ hDm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrow, if_true] at h1
      have := hwD t h1 h2
      rwa [hDo] at this
    · have hrowF : isSRow (I.rS k) I.nD = false := by simpa using hrow
      have hroot : isKRoot I.rootsS I.nD = true := by
        rw [hrowF, Bool.false_or] at hDrow; exact hDrow
      obtain ⟨hqm, hqo⟩ := kRootOf_mem hroot
      obtain ⟨wD, hwD⟩ := hstab _ hqm
      refine ⟨wD, fun t h1 h2 => ?_⟩
      simp only [aoS, hrowF, Bool.false_eq_true, if_false] at h1
      have := hwD t h1 h2
      rwa [hqo] at this
  obtain ⟨wD, hwD⟩ := hDv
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
  have hchain : t0 + I.b1 k + 1 + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  have hCF : τC + (I.b2 k - I.KA2) + (I.b3 k - I.KA3) ≤ τF := by omega
  refine ⟨wD ^^ I.pd, fun s h1 h2 => ?_⟩
  exact latch_close_pin (src := fun i => (I.lpcs.getD i ⟨0, []⟩).src) hLg hbands hle hld hlj hed hej hdj hfbj
    hloj I.pe I.pd (fun i => I.held.any fun q => q.1 == i) (fun i => (I.held.lookup i).getD false)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).1 hw)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).2 hw)
    τF E (I.We.getD k 0) (I.Wd.getD k 0) (τF + I.aA.getD k 0 - I.aM.getD k 0) (I.Hh.getD k 0) (wD ^^ I.pd)
    (fun i hi => (hpinsk i hi).2)
    (fun i hi hh t _ => by
      simp only [List.any_eq_true, beq_iff_eq] at hh
      obtain ⟨q, hq, hqi⟩ := hh
      have h3 := hheld q hq
      simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, beq_iff_eq] at h3
      obtain ⟨-, g, hg, ⟨⟨⟨hgo, hgk⟩, hga⟩, hgi⟩⟩ := h3
      subst hqi
      show x (I.lsrc q.1) t = _
      rw [← hgo, hconst g hg hgk hga t, hlookq q hq, hgi]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hC1 t (by omega) h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hCf t h3 h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.ld ⟨0, []⟩).src = I.nD := hsrcd
      have hhe := (hpinsk I.le hle).2
      rw [this, hwD t (by omega) (by omega)])
    (by
      have h5 := cStart_le_m hp I.lg I.lpcs
      have h6 := mOf_pk_le hkd hkn
      have h7 := Nat.mul_le_mul_right (cStartN' I.lg I.lpcs) h6
      omega)
    (by omega) (by omega) (by omega) s (by omega) (by omega)

end Formal.Band.CloseRace
