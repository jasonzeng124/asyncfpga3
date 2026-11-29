import Formal.Band.TabTree

/-!
# Formal.Band.RamSetup -- a RAM port's address settles before its clock can rise, from a checked table (shard A, 2026-11-29)

**Problem, plainly.** A bd_mem port clocks its RAMB18 with the OR of its claims: when a claim rises, the RAM's clock
pin rises a few ns later, and every address pin that the claim switches (through the port's address mux) must have
settled at the RAM at least the RAM's setup time before that. shard A's `ramsafe.py` bounds this race on decoded
routes by untrusted arithmetic. This file is the Lean version of that argument, for any table a generator emits:

- clock side: from the claim's low period, every gate from the claim to the RAM's clock pin is forced to 0 (by its
  chain pin, the other claims at 0 and its constant pins); so the clock pin is 0 until `t0 + bClk`;
- data side: from the claim's rise, the address mux is forced to the port's address bit (the claim at 1, the other
  claims at 0, the address bit held), and so is every routing hop to the RAM's address pin, from `t0 + ao` on;
- `instOK` checks that the address pin's `ao` plus the setup time is at most `bClk + 1`.

**Proved** (`ram_setup`): in the Spec gate model at `p5` (no guard, scatter 1/20, any corner in `[0, 1]`): if
`instOK I = true`, the listed gates are gates of a well-formed net `N`, `x` is a behaviour of `N`, and
- the claim is 0 on `[t0, t0 + KA]` and 1 on `[t0 + KA + 1, t1]`,
- every other claim of the port is 0 on `[t0 + aoZ, t1]`,
- payload pin `i`'s address source shows `vs i` on `[t0 + aoD i, t1]`,
- `Smax <= t0` (the gates' start times) and `t0 + Eclk <= t1`,

then at every time `te` in `[t0 + aClk, t1]` at which the RAM's clock pin is 1, every listed payload pin `i` shows
`vs i` throughout `[te - su, te]`: it has its new value for the whole setup window before any clock rise.

**Not covered:** the payload pins that the claim does not switch (they are not listed; ramsafe's premise is that
their sources are stable); RAM hold and clock-to-out; that the clock does rise; the premises themselves (the claim's
waveform, the other claims being 0, the address sources being stable: those are the port's own bundling and
arbitration, not this race).
-/

namespace Formal.Band.RamSetup
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree

structure Inst where
  rowsC : List Row
  rootsC : List Root
  onesC : List Nat
  nClaim : Nat
  zeros : List Nat
  aoZ : Nat
  KA : Nat
  nClk : Nat
  Smax : Nat
  Eclk : Nat
  su : Nat
  rowsA : List (List Row)
  rootsA : List (List Root)
  onesA : List (List Nat)
  datA : List (List Nat)
  dsrc : List Nat
  aoD : List Nat
  apin : List Nat

def Inst.nA (I : Inst) : Nat := I.apin.length

/-- Clock side values: the constant-1 nodes are 1, everything else (the claim, the other claims, the chain) 0. -/
def valC (I : Inst) (u : Nat) : Bool := I.onesC.contains u

/-- Data side values for payload pin `i` with address bit `v`. -/
def valA (I : Inst) (i : Nat) (v : Bool) (u : Nat) : Bool :=
  if (I.onesA.getD i []).contains u then true else if (I.datA.getD i []).contains u then v else false

def aClk (I : Inst) : Nat := (rowOf I.rowsC I.nClk).ao
def bClk (I : Inst) : Nat := (rowOf I.rowsC I.nClk).bo

def rootCOK (I : Inst) (q : Root) : Bool :=
  (q.node == I.nClaim && decide (q.bo ≤ I.KA)) ||
  (I.zeros.contains q.node && decide (I.aoZ ≤ q.ao) && decide (q.bo ≤ I.Eclk))

def rootAOK (I : Inst) (i : Nat) (q : Root) : Bool :=
  (q.node == I.nClaim && decide (I.KA + 1 ≤ q.ao)) || (I.zeros.contains q.node && decide (I.aoZ ≤ q.ao)) ||
  (q.node == I.dsrc.getD i 0 && decide (I.aoD.getD i 0 ≤ q.ao))

def tabAOK (I : Inst) (i : Nat) : Bool :=
  chk (I.rowsA.getD i []) (I.rootsA.getD i []) (valA I i true) I.Smax &&
  chk (I.rowsA.getD i []) (I.rootsA.getD i []) (valA I i false) I.Smax &&
  (I.rootsA.getD i []).all (rootAOK I i) &&
  (I.onesA.getD i []).contains I.nClaim &&
  I.zeros.all (fun u => !(I.onesA.getD i []).contains u && !(I.datA.getD i []).contains u) &&
  !(I.onesA.getD i []).contains (I.dsrc.getD i 0) && (I.datA.getD i []).contains (I.dsrc.getD i 0) &&
  isRow (I.rowsA.getD i []) (I.apin.getD i 0) &&
  !(I.onesA.getD i []).contains (I.apin.getD i 0) && (I.datA.getD i []).contains (I.apin.getD i 0) &&
  decide ((rowOf (I.rowsA.getD i []) (I.apin.getD i 0)).ao + I.su ≤ bClk I + 1)

/-- Every check of the instance. -/
def instOK (I : Inst) : Bool :=
  chk I.rowsC I.rootsC (valC I) I.Smax && chkEnd I.rowsC I.rootsC && I.rootsC.all (rootCOK I) &&
  !I.onesC.contains I.nClaim && I.zeros.all (fun u => !I.onesC.contains u) &&
  isRow I.rowsC I.nClk && !I.onesC.contains I.nClk &&
  (List.range I.nA).all (tabAOK I)

/-- Every row of the instance. -/
def allRows (I : Inst) : List Row := I.rowsC ++ (List.range I.nA).flatMap fun i => I.rowsA.getD i []

/-- Every gate the instance uses: the rows' gates and their pins' copy chains. -/
def coneOf (I : Inst) : List Gate := (allRows I).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain

theorem chain_mem {pcs : List PinChain} {i : Nat} {g : Gate} (h : g ∈ (pcs.getD i ⟨0, []⟩).chain) :
    g ∈ pcs.flatMap PinChain.chain := by
  rw [List.mem_flatMap]
  by_cases hi : i < pcs.length
  · refine ⟨pcs[i], List.getElem_mem hi, ?_⟩
    simpa only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some] using h
  · simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega : pcs.length ≤ i),
      Option.getD_none] at h
    simp at h

theorem cg_of {c : ℚ} {x : Beh} {N : Net} (hN : N.WF) (hc0 : 0 ≤ c) (hc1 : c ≤ 1)
    (hall : ∀ g ∈ N.gates, GateOK p5 c g x) {r : Row} (hg : r.gate ∈ N.gates)
    (hch : ∀ g ∈ r.pcs.flatMap PinChain.chain, g ∈ N.gates) (hp : pinsOK r.gate r.pcs = true) :
    CGateOK p5 c r.gate (fun i => (r.pcs.getD i ⟨0, []⟩).src) (pinArcs r.gate r.pcs) (cStart p5 r.gate r.pcs) x :=
  collapse sane_p5 hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) r.pcs hp
    (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)

theorem pins_of_chk {rows : List Row} {roots : List Root} {val : Nat → Bool} {S : Nat}
    (h : chk rows roots val S = true) {r : Row} (hr : r ∈ rows) : pinsOK r.gate r.pcs = true := by
  simp only [chk, Bool.and_eq_true, List.all_eq_true] at h
  have := h.2 r hr
  simp only [rowOK, Bool.and_eq_true] at this
  exact this.1.1.1.1

theorem valA_one {I : Inst} {i : Nat} {v : Bool} {u : Nat} (h : (I.onesA.getD i []).contains u = true) :
    valA I i v u = true := by
  simp only [valA, h, ↓reduceIte]

theorem valA_zero {I : Inst} {i : Nat} {v : Bool} {u : Nat} (h1 : (I.onesA.getD i []).contains u = false)
    (h2 : (I.datA.getD i []).contains u = false) : valA I i v u = false := by
  simp only [valA, h1, h2, Bool.false_eq_true, ↓reduceIte]

theorem valA_dat {I : Inst} {i : Nat} {v : Bool} {u : Nat} (h1 : (I.onesA.getD i []).contains u = false)
    (h2 : (I.datA.getD i []).contains u = true) : valA I i v u = v := by
  simp only [valA, h1, h2, Bool.false_eq_true, ↓reduceIte]

/-- **The setup race, from a checked table.** -/
theorem ram_setup (I : Inst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF) (hb : Behaves p5 N x)
    (hmem : ∀ g ∈ coneOf I, g ∈ N.gates) (t0 t1 : Nat) (hS : I.Smax ≤ t0) (h01 : t0 + I.Eclk ≤ t1)
    (vs : Nat → Bool)
    (hcl0 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x I.nClaim t = false)
    (hcl1 : ∀ t, t0 + I.KA + 1 ≤ t → t ≤ t1 → x I.nClaim t = true)
    (hzero : ∀ u ∈ I.zeros, ∀ t, t0 + I.aoZ ≤ t → t ≤ t1 → x u t = false)
    (hdat : ∀ i, i < I.nA → ∀ t, t0 + I.aoD.getD i 0 ≤ t → t ≤ t1 → x (I.dsrc.getD i 0) t = vs i)
    (te : Nat) (hte0 : t0 + aClk I ≤ te) (hte1 : te ≤ t1) (hclk : x I.nClk te = true) :
    ∀ i, i < I.nA → ∀ t, te - I.su ≤ t → t ≤ te → x (I.apin.getD i 0) t = vs i := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨hchkC, hendC⟩, hrC⟩, hnC1⟩, hzC⟩, hclkR⟩, hclk1⟩, hA⟩ := hI
  have hmemR : ∀ r ∈ allRows I, r.gate ∈ N.gates ∧ ∀ g ∈ r.pcs.flatMap PinChain.chain, g ∈ N.gates := by
    intro r hr
    refine ⟨hmem _ (List.mem_flatMap.mpr ⟨r, hr, List.mem_cons_self⟩), fun g hg => ?_⟩
    exact hmem _ (List.mem_flatMap.mpr ⟨r, hr, List.mem_cons_of_mem _ hg⟩)
  -- clock side
  have hC := tab_tree_num hc0 hc1 I.rowsC I.rootsC (valC I) I.Smax t0 hchkC hendC
    (fun r hr => by
      have hr' : r ∈ allRows I := List.mem_append_left _ hr
      exact cg_of hN hc0 hc1 hall (hmemR r hr').1 (hmemR r hr').2 (pins_of_chk hchkC hr)) hS
    (fun q hq t h1 h2 => by
      have hq' := hrC q hq
      simp only [rootCOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with ⟨hn, hb⟩ | ⟨⟨hz, ha⟩, hb⟩
      · rw [hn]
        have : valC I I.nClaim = false := by simpa [valC] using hnC1
        rw [this]; exact hcl0 t (by omega) (by omega)
      · have hz' : q.node ∈ I.zeros := List.contains_iff_mem.mp hz
        have : valC I q.node = false := by
          have := hzC q.node hz'
          simpa [valC] using this
        rw [this]; exact hzero _ hz' t (by omega) (by omega))
  have hclkF : ∀ t, t0 + aClk I ≤ t → t ≤ t0 + bClk I → x I.nClk t = false := by
    intro t h1 h2
    obtain ⟨hm, ho⟩ := rowOf_mem hclkR
    have := hC _ hm t h1 h2
    rw [ho] at this
    rw [this]; simpa [valC] using hclk1
  have hlate : t0 + bClk I < te := by
    by_contra hn
    have := hclkF te hte0 (by omega)
    rw [hclk] at this; exact absurd this (by decide)
  -- data side
  intro i hi t h1 h2
  have hAi := hA i hi
  simp only [tabAOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, decide_eq_true_eq] at hAi
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hT, hF⟩, hroots⟩, hcl⟩, hz⟩, hds1⟩, hds2⟩, hrowA⟩, hap1⟩, hap2⟩, hsetup⟩ := hAi
  have hchkA : chk (I.rowsA.getD i []) (I.rootsA.getD i []) (valA I i (vs i)) I.Smax = true := by
    cases vs i <;> assumption
  have hD := tab_tree hc0 hc1 (I.rowsA.getD i []) (I.rootsA.getD i []) (valA I i (vs i)) I.Smax t0 (fun _ => t1)
    hchkA
    (fun r hr => by
      have hr' : r ∈ allRows I :=
        List.mem_append_right _ (List.mem_flatMap.mpr ⟨i, List.mem_range.mpr hi, hr⟩)
      exact cg_of hN hc0 hc1 hall (hmemR r hr').1 (hmemR r hr').2 (pins_of_chk hchkA hr)) hS
    (fun _ _ _ _ => Nat.le_add_right _ _)
    (fun q hq t h1 h2 => by
      have hq' := hroots q hq
      simp only [rootAOK, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rcases hq' with (⟨hn, ha⟩ | ⟨hz', ha⟩) | ⟨hn, ha⟩
      · rw [hn]
        rw [valA_one hcl]; exact hcl1 t (by omega) h2
      · have hz'' : q.node ∈ I.zeros := List.contains_iff_mem.mp hz'
        have hzz := hz q.node hz''
        rw [valA_zero hzz.1 hzz.2]; exact hzero _ hz'' t (by omega) h2
      · rw [hn]
        rw [valA_dat hds1 hds2]; exact hdat i hi t (by omega) h2)
  obtain ⟨hm, ho⟩ := rowOf_mem hrowA
  have := hD _ hm t (by omega) (by omega)
  rw [ho] at this
  rw [this, valA_dat hap1 hap2]

end Formal.Band.RamSetup
