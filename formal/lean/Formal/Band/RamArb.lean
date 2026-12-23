import Formal.Band.RamSetup

/-!
# Formal.Band.RamArb -- an arbitrated RAM port's setup race, from a checked table (shard A, 2026-11-29)

**Problem, plainly.** When two of a kernel's accesses share one bd_mem port, a bd_arbiter sits in front of it. Its
state LUT computes the port's request `R0 = r1 . q + r2 . ~q`, and a second LUT computes the two grants
`g1 = r1 . q` and `g2 = r2 . ~q` from the same three wires. The RAM's clock is the OR of R0 and the host's claim,
through the port's setup delay. The payload mux (address, write enable, data) is selected by the GRANTS, not by R0.
So the grant that selects the payload rises together with the request that clocks the RAM, and every payload pin
must still settle, for the RAM's setup time, before the clock can rise. `RamSetup.ram_setup` cannot state this race:
its launch is one rising node that the payload mux reads, and its other inputs are held at 0.

This file generalises it in three ways:
- the launch node may fall (`pc = true` is its value before the launch, `!pc` after). q's fall, the arbiter turning to
  the requestor it grants at q = 0, is then a launch;
- besides nodes held at 0 (`zeros`: the host's claim, or q while it favours the store), nodes may be held at 1
  (`hones`: q while it favours the load; the requestor itself while q turns to it), and nodes may be held at 0 only
  over the clock side's window (`zerosC`: the other requestor, low until q has turned);
- besides the payload pins that carry a data value (`apin`), pins may be forced to a constant by the launch (`cpin`:
  the write enable, forced to 1 by the store's grant and to 0 by the load's).

**Proved** (`arb_setup`): in the Spec gate model at `pk kn kd` (no guard, scatter `kn / kd`, any corner in `[0, 1]`,
cut into `n` slices with one table each), suppose `instOK I = true`, the listed gates are gates of a well-formed net
`N`, and `x` is a behaviour of `N`. Suppose also:
- the launch node shows `pc` on `[t0, t0 + KA]` and `!pc` on `[t0 + KA + 1, t1]`;
- `zeros` are 0 on `[t0 + aoZ, t1]`, `zerosC` are 0 on `[t0 + aoZ, t0 + EclkC]`, `hones` are 1 on
  `[t0 + aoO, t1]`;
- payload pin `i`'s data source shows `vs i` on `[t0 + aoD i, t1]`;
- `Smax <= t0` and `t0 + Eclk <= t1`.

Then at every time `te` in `[t0 + aClkG, t1]` at which the RAM's clock pin is 1, every listed data pin `i` shows
`vs i` throughout `[te - su i, te]`, and every listed constant pin `j` shows `cval j` throughout `[te - suK j, te]`.

**Not covered:**
- the payload pins the launch leaves unswitched;
- RAM hold and clock-to-out;
- that the clock does rise;
- the premises themselves: the launch's waveform, the holds, the data sources' stability. These are the arbiter's
  and the requestors' own protocol, not this race, and so is the arbiter's metastability, which bd_arb.v says only
  hardware can measure.
-/

namespace Formal.Band.RamArb
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree
open Formal.Band.RamSetup (chain_mem cg_of pins_of_chk slice_of)

structure Inst where
  kn : Nat
  kd : Nat
  n : Nat
  rowsC : List (List Row)
  rootsC : List Root
  onesC : List Nat
  nClaim : Nat
  pc : Bool
  zeros : List Nat
  zerosC : List Nat
  hones : List Nat
  aoZ : Nat
  aoO : Nat
  KA : Nat
  nClk : Nat
  aClkG : Nat
  Smax : Nat
  Eclk : Nat
  EclkC : Nat
  su : List Nat
  rowsA : List (List (List Row))
  rootsA : List (List Root)
  onesA : List (List Nat)
  datA : List (List Nat)
  dsrc : List Nat
  aoD : List Nat
  apin : List Nat
  suK : List Nat
  rowsK : List (List (List Row))
  rootsK : List (List Root)
  onesK : List (List Nat)
  cpin : List Nat
  cval : List Bool

def Inst.nA (I : Inst) : Nat := I.apin.length
def Inst.nK (I : Inst) : Nat := I.cpin.length

/-- Slice `k`: scatter `kn / kd`, corners `[k / n, (k + 1) / n]`. -/
def bd (I : Inst) (k : Nat) : Bd := ⟨I.kn, I.kd, k, k + 1, I.n⟩

/-- Slice `k`'s clock-side table, data pin `i`'s table, constant pin `j`'s table. -/
def rC (I : Inst) (k : Nat) : List Row := I.rowsC.getD k []
def rA (I : Inst) (k i : Nat) : List Row := (I.rowsA.getD k []).getD i []
def rK (I : Inst) (k j : Nat) : List Row := (I.rowsK.getD k []).getD j []

/-- Clock side values: `onesC` are 1 (constant-1 nodes, `hones`, and the launch node when `pc`), the rest 0. -/
def valC (I : Inst) (u : Nat) : Bool := I.onesC.contains u

/-- Data pin `i`'s values with data bit `v`. -/
def valA (I : Inst) (i : Nat) (v : Bool) (u : Nat) : Bool :=
  if (I.onesA.getD i []).contains u then true else if (I.datA.getD i []).contains u then v else false

/-- Constant pin `j`'s values. -/
def valK (I : Inst) (j : Nat) (u : Nat) : Bool := (I.onesK.getD j []).contains u

def aClk (I : Inst) (k : Nat) : Nat := (rowOf (rC I k) I.nClk).ao
def bClk (I : Inst) (k : Nat) : Nat := (rowOf (rC I k) I.nClk).bo

def rootCOK (I : Inst) (q : Root) : Bool :=
  (q.node == I.nClaim && decide (q.bo ≤ I.KA)) ||
  (I.zeros.contains q.node && decide (I.aoZ ≤ q.ao) && decide (q.bo ≤ I.Eclk)) ||
  (I.zerosC.contains q.node && decide (I.aoZ ≤ q.ao) && decide (q.bo ≤ I.EclkC)) ||
  (I.hones.contains q.node && decide (I.aoO ≤ q.ao) && decide (q.bo ≤ I.Eclk))

def rootAOK (I : Inst) (i : Nat) (q : Root) : Bool :=
  (q.node == I.nClaim && decide (I.KA + 1 ≤ q.ao)) || (I.zeros.contains q.node && decide (I.aoZ ≤ q.ao)) ||
  (I.hones.contains q.node && decide (I.aoO ≤ q.ao)) ||
  (q.node == I.dsrc.getD i 0 && decide (I.aoD.getD i 0 ≤ q.ao))

def rootKOK (I : Inst) (q : Root) : Bool :=
  (q.node == I.nClaim && decide (I.KA + 1 ≤ q.ao)) || (I.zeros.contains q.node && decide (I.aoZ ≤ q.ao)) ||
  (I.hones.contains q.node && decide (I.aoO ≤ q.ao))

/-- Data pin `i`'s checks that do not depend on the slice: its roots, and the values its table gives the launch
node (`!pc`), the held nodes, the data source and the pin. -/
def pinOK (I : Inst) (i : Nat) : Bool :=
  (I.rootsA.getD i []).all (rootAOK I i) &&
  ((I.onesA.getD i []).contains I.nClaim == !I.pc) && !(I.datA.getD i []).contains I.nClaim &&
  I.zeros.all (fun u => !(I.onesA.getD i []).contains u && !(I.datA.getD i []).contains u) &&
  I.hones.all (fun u => (I.onesA.getD i []).contains u) &&
  !(I.onesA.getD i []).contains (I.dsrc.getD i 0) && (I.datA.getD i []).contains (I.dsrc.getD i 0) &&
  !(I.onesA.getD i []).contains (I.apin.getD i 0) && (I.datA.getD i []).contains (I.apin.getD i 0)

/-- Constant pin `j`'s checks that do not depend on the slice. -/
def constOK (I : Inst) (j : Nat) : Bool :=
  (I.rootsK.getD j []).all (rootKOK I) &&
  ((I.onesK.getD j []).contains I.nClaim == !I.pc) &&
  I.zeros.all (fun u => !(I.onesK.getD j []).contains u) &&
  I.hones.all (fun u => (I.onesK.getD j []).contains u) &&
  ((I.onesK.getD j []).contains (I.cpin.getD j 0) == I.cval.getD j false)

/-- Data pin `i` in slice `k`: its tree, and its setup margin against the slice's clock. -/
def tabAOK (I : Inst) (k i : Nat) : Bool :=
  chk (bd I k) (rA I k i) (I.rootsA.getD i []) (valA I i true) I.Smax &&
  chk (bd I k) (rA I k i) (I.rootsA.getD i []) (valA I i false) I.Smax &&
  isRow (rA I k i) (I.apin.getD i 0) &&
  decide ((rowOf (rA I k i) (I.apin.getD i 0)).ao + I.su.getD i 0 ≤ bClk I k + 1)

/-- Constant pin `j` in slice `k`. -/
def tabKOK (I : Inst) (k j : Nat) : Bool :=
  chk (bd I k) (rK I k j) (I.rootsK.getD j []) (valK I j) I.Smax &&
  isRow (rK I k j) (I.cpin.getD j 0) &&
  decide ((rowOf (rK I k j) (I.cpin.getD j 0)).ao + I.suK.getD j 0 ≤ bClk I k + 1)

def sliceOK (I : Inst) (k : Nat) : Bool :=
  chk (bd I k) (rC I k) I.rootsC (valC I) I.Smax && chkEnd (bd I k) (rC I k) I.rootsC &&
  isRow (rC I k) I.nClk && decide (aClk I k ≤ I.aClkG) && decide (I.aClkG ≤ bClk I k) &&
  (List.range I.nA).all (tabAOK I k) && (List.range I.nK).all (tabKOK I k)

/-- The clock side's values at the roots, and (not needed for soundness) that the premises do not contradict each
other outright: the launch node is held by none of them, and no node is held both at 0 and at 1. -/
def valsOK (I : Inst) : Bool :=
  (I.onesC.contains I.nClaim == I.pc) && I.zeros.all (fun u => !I.onesC.contains u) &&
  I.zerosC.all (fun u => !I.onesC.contains u) && I.hones.all (fun u => I.onesC.contains u) &&
  !I.onesC.contains I.nClk &&
  !I.zeros.contains I.nClaim && !I.zerosC.contains I.nClaim && !I.hones.contains I.nClaim &&
  I.hones.all (fun u => !I.zeros.contains u && !I.zerosC.contains u)

/-- Every check of the instance. -/
def instOK (I : Inst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) && I.rootsC.all (rootCOK I) && valsOK I &&
  (List.range I.nA).all (pinOK I) && (List.range I.nK).all (constOK I) && (List.range I.n).all (sliceOK I)

/-- Every row of the instance. -/
def allRows (I : Inst) : List Row :=
  (List.range I.n).flatMap fun k =>
    rC I k ++ ((List.range I.nA).flatMap fun i => rA I k i) ++ ((List.range I.nK).flatMap fun j => rK I k j)

/-- Every gate the instance uses: the rows' gates and their pins' copy chains. -/
def coneOf (I : Inst) : List Gate := (allRows I).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain

theorem valA_one {I : Inst} {i : Nat} {v : Bool} {u : Nat} (h : (I.onesA.getD i []).contains u = true) :
    valA I i v u = true := by
  simp only [valA, h, ↓reduceIte]

theorem valA_zero {I : Inst} {i : Nat} {v : Bool} {u : Nat} (h1 : (I.onesA.getD i []).contains u = false)
    (h2 : (I.datA.getD i []).contains u = false) : valA I i v u = false := by
  simp only [valA, h1, h2, Bool.false_eq_true, ↓reduceIte]

theorem valA_dat {I : Inst} {i : Nat} {v : Bool} {u : Nat} (h1 : (I.onesA.getD i []).contains u = false)
    (h2 : (I.datA.getD i []).contains u = true) : valA I i v u = v := by
  simp only [valA, h1, h2, Bool.false_eq_true, ↓reduceIte]

/-- The launch node's value in a data pin's table is its value after the launch. -/
theorem valA_claim {I : Inst} {i : Nat} {v : Bool} (h1 : (I.onesA.getD i []).contains I.nClaim = !I.pc)
    (h2 : (I.datA.getD i []).contains I.nClaim = false) : valA I i v I.nClaim = !I.pc := by
  cases hp : I.pc <;> simp only [hp, Bool.not_false, Bool.not_true] at h1 ⊢
  · exact valA_one h1
  · exact valA_zero h1 h2

theorem mem_rows_C {I : Inst} {k : Nat} (hk : k < I.n) {r : Row} (hr : r ∈ rC I k) : r ∈ allRows I :=
  List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_append_left _ (List.mem_append_left _ hr)⟩

theorem mem_rows_A {I : Inst} {k i : Nat} (hk : k < I.n) (hi : i < I.nA) {r : Row} (hr : r ∈ rA I k i) :
    r ∈ allRows I :=
  List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk,
    List.mem_append_left _ (List.mem_append_right _ (List.mem_flatMap.mpr ⟨i, List.mem_range.mpr hi, hr⟩))⟩

theorem mem_rows_K {I : Inst} {k j : Nat} (hk : k < I.n) (hj : j < I.nK) {r : Row} (hr : r ∈ rK I k j) :
    r ∈ allRows I :=
  List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk,
    List.mem_append_right _ (List.mem_flatMap.mpr ⟨j, List.mem_range.mpr hj, hr⟩)⟩

/-- **The arbitrated port's setup race, from a checked table.** -/
theorem arb_setup (I : Inst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x)
    (hmem : ∀ g ∈ coneOf I, g ∈ N.gates) (t0 t1 : Nat) (hS : I.Smax ≤ t0) (h01 : t0 + I.Eclk ≤ t1)
    (vs : Nat → Bool)
    (hcl0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x I.nClaim t = I.pc)
    (hcl1 : ∀ t, t0 + I.KA + 1 ≤ t → t ≤ t1 → x I.nClaim t = !I.pc)
    (hzero : ∀ u ∈ I.zeros, ∀ t, t0 + I.aoZ ≤ t → t ≤ t1 → x u t = false)
    (hzeroC : ∀ u ∈ I.zerosC, ∀ t, t0 + I.aoZ ≤ t → t ≤ t0 + I.EclkC → x u t = false)
    (hone : ∀ u ∈ I.hones, ∀ t, t0 + I.aoO ≤ t → t ≤ t1 → x u t = true)
    (hdat : ∀ i, i < I.nA → ∀ t, t0 + I.aoD.getD i 0 ≤ t → t ≤ t1 → x (I.dsrc.getD i 0) t = vs i)
    (te : Nat) (hte0 : t0 + I.aClkG ≤ te) (hte1 : te ≤ t1) (hclk : x I.nClk te = true) :
    (∀ i, i < I.nA → ∀ t, te - I.su.getD i 0 ≤ t → t ≤ te → x (I.apin.getD i 0) t = vs i) ∧
    (∀ j, j < I.nK → ∀ t, te - I.suK.getD j 0 ≤ t → t ≤ te → x (I.cpin.getD j 0) t = I.cval.getD j false) := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hrC⟩, hV⟩, hpin⟩, hcon⟩, hsl⟩ := hI
  simp only [valsOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, beq_iff_eq] at hV
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨hcC, hzC⟩, hzcC⟩, hoC⟩, hclk1⟩, -⟩, -⟩, -⟩, -⟩ := hV
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (bd I k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨hchkC, hendC⟩, hclkR⟩, haG⟩, -⟩, hA⟩, hK⟩ := hs
  have hmemR : ∀ r ∈ allRows I, r.gate ∈ N.gates ∧ ∀ g ∈ r.pcs.flatMap PinChain.chain, g ∈ N.gates := by
    intro r hr
    refine ⟨hmem _ (List.mem_flatMap.mpr ⟨r, hr, List.mem_cons_self⟩), fun g hg => ?_⟩
    exact hmem _ (List.mem_flatMap.mpr ⟨r, hr, List.mem_cons_of_mem _ hg⟩)
  -- clock side
  have hC := tab_tree_num hB hck0 hck1 (rC I k) I.rootsC (valC I) I.Smax t0 hchkC hendC
    (fun r hr => cg_of hp hN hc0 hc1 hall (hmemR r (mem_rows_C hk hr)).1 (hmemR r (mem_rows_C hk hr)).2
      (pins_of_chk hchkC hr)) hS
    (fun q hq t h1 h2 => by
      have hq' := hrC q hq
      simp only [rootCOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ((⟨hn', hb'⟩ | ⟨⟨hz, ha⟩, hb'⟩) | ⟨⟨hz, ha⟩, hb'⟩) | ⟨⟨ho, ha⟩, hb'⟩
      · rw [hn']
        have : valC I I.nClaim = I.pc := by simpa [valC] using hcC
        rw [this]; exact hcl0 t (by omega) (by omega)
      · have hz' : q.node ∈ I.zeros := List.contains_iff_mem.mp hz
        have : valC I q.node = false := by
          have := hzC q.node hz'
          simpa [valC] using this
        rw [this]; exact hzero _ hz' t (by omega) (by omega)
      · have hz' : q.node ∈ I.zerosC := List.contains_iff_mem.mp hz
        have : valC I q.node = false := by
          have := hzcC q.node hz'
          simpa [valC] using this
        rw [this]; exact hzeroC _ hz' t (by omega) (by omega)
      · have ho' : q.node ∈ I.hones := List.contains_iff_mem.mp ho
        have : valC I q.node = true := by
          have := hoC q.node ho'
          simpa [valC] using this
        rw [this]; exact hone _ ho' t (by omega) (by omega))
  have hclkF : ∀ t, t0 + aClk I k ≤ t → t ≤ t0 + bClk I k → x I.nClk t = false := by
    intro t h1 h2
    obtain ⟨hm, ho⟩ := rowOf_mem hclkR
    have := hC _ hm t h1 h2
    rw [ho] at this
    rw [this]; simpa [valC] using hclk1
  have hlate : t0 + bClk I k < te := by
    by_contra hnl
    have := hclkF te (by omega) (by omega)
    rw [hclk] at this; exact absurd this (by decide)
  refine ⟨?_, ?_⟩
  -- data pins
  · intro i hi t h1 h2
    have hAi := hA i hi
    simp only [tabAOK, Bool.and_eq_true, decide_eq_true_eq] at hAi
    obtain ⟨⟨⟨hT, hF⟩, hrowA⟩, hsetup⟩ := hAi
    have hPi := hpin i hi
    simp only [pinOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, beq_iff_eq] at hPi
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨hroots, hcl1'⟩, hcl2'⟩, hz⟩, ho⟩, hds1⟩, hds2⟩, hap1⟩, hap2⟩ := hPi
    have hchkA : chk (bd I k) (rA I k i) (I.rootsA.getD i []) (valA I i (vs i)) I.Smax = true := by
      cases vs i <;> assumption
    have hD := tab_tree hB hck0 hck1 (rA I k i) (I.rootsA.getD i []) (valA I i (vs i)) I.Smax t0 (fun _ => t1)
      hchkA
      (fun r hr => cg_of hp hN hc0 hc1 hall (hmemR r (mem_rows_A hk hi hr)).1 (hmemR r (mem_rows_A hk hi hr)).2
        (pins_of_chk hchkA hr)) hS
      (fun _ _ _ _ => Nat.le_add_right _ _)
      (fun q hq t h1 h2 => by
        have hq' := hroots q hq
        simp only [rootAOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
        rcases hq' with ((⟨hn', ha⟩ | ⟨hz', ha⟩) | ⟨ho', ha⟩) | ⟨hn', ha⟩
        · rw [hn', valA_claim hcl1' hcl2']; exact hcl1 t (by omega) h2
        · have hz'' : q.node ∈ I.zeros := List.contains_iff_mem.mp hz'
          have hzz := hz q.node hz''
          rw [valA_zero hzz.1 hzz.2]; exact hzero _ hz'' t (by omega) h2
        · have ho'' : q.node ∈ I.hones := List.contains_iff_mem.mp ho'
          rw [valA_one (ho q.node ho'')]; exact hone _ ho'' t (by omega) h2
        · rw [hn', valA_dat hds1 hds2]; exact hdat i hi t (by omega) h2)
    obtain ⟨hm, ho⟩ := rowOf_mem hrowA
    have := hD _ hm t (by omega) (by omega)
    rw [ho] at this
    rw [this, valA_dat hap1 hap2]
  -- constant pins
  · intro j hj t h1 h2
    have hKj := hK j hj
    simp only [tabKOK, Bool.and_eq_true, decide_eq_true_eq] at hKj
    obtain ⟨⟨hchkK, hrowK⟩, hsetup⟩ := hKj
    have hCj := hcon j hj
    simp only [constOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, beq_iff_eq] at hCj
    obtain ⟨⟨⟨⟨hroots, hclK⟩, hz⟩, ho⟩, hcv⟩ := hCj
    have hD := tab_tree hB hck0 hck1 (rK I k j) (I.rootsK.getD j []) (valK I j) I.Smax t0 (fun _ => t1)
      hchkK
      (fun r hr => cg_of hp hN hc0 hc1 hall (hmemR r (mem_rows_K hk hj hr)).1 (hmemR r (mem_rows_K hk hj hr)).2
        (pins_of_chk hchkK hr)) hS
      (fun _ _ _ _ => Nat.le_add_right _ _)
      (fun q hq t h1 h2 => by
        have hq' := hroots q hq
        simp only [rootKOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
        rcases hq' with (⟨hn', ha⟩ | ⟨hz', ha⟩) | ⟨ho', ha⟩
        · rw [hn']
          have : valK I j I.nClaim = !I.pc := by simpa [valK] using hclK
          rw [this]; exact hcl1 t (by omega) h2
        · have hz'' : q.node ∈ I.zeros := List.contains_iff_mem.mp hz'
          have : valK I j q.node = false := by simpa [valK] using hz q.node hz''
          rw [this]; exact hzero _ hz'' t (by omega) h2
        · have ho'' : q.node ∈ I.hones := List.contains_iff_mem.mp ho'
          have : valK I j q.node = true := by simpa [valK] using ho q.node ho''
          rw [this]; exact hone _ ho'' t (by omega) h2)
    obtain ⟨hm, ho'⟩ := rowOf_mem hrowK
    have := hD _ hm t (by omega) (by omega)
    rw [ho'] at this
    rw [this]; simpa [valK] using hcv

end Formal.Band.RamArb
