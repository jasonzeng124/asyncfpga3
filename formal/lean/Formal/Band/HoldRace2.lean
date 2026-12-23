import Formal.Band.HoldRace
import Formal.Band.TabStable

/-!
# Formal.Band.HoldRace2 -- a link latch fed through a compute holds through its close, from checked tables (shard A, 2026-11-29)

**Problem, plainly.** Research's rule H for a latch `L` whose data pin reads a compute (a cone of LUTs / carries) over
several sender latches `S_i`: when the stage's controller `C` falls, `L` closes; each sender releases its next value
only after the ack walk lets its controller `C'_i` rise. Does the compute's output stay put until `L` has closed?

- ack side (`TabMem`, as `HoldRace`): while `C` is 1 the walks hold every `C'_i` at 0 (C-elements: premise 0 before);
- senders (B's `CtlChain.hold_mem` per sender): `S_i`, closed by `C'_i`, keeps its bit (premise: it holds some value
  before), until `C'_i` can rise plus its enable read;
- the compute (`TabStable`): once the senders hold, every gate of the cone holds a constant;
- the latch (`HoldRace.latch_close_pin`): the cone's output holds until every read can see the close, so `L` holds
  a constant from its close on.

**Proved** (`hold2_safe`): if `instOK I = true` and the premises (C's waveform; every `C'_i` 0 and every `S_i`
constant on `[t0, t0 + KA]`; `Smax <= t0`), then `L`'s output is constant on `[t0 + aLG, E]`.

**Not covered:** senders the walk cannot tie (rule H's own premise would be needed); which value; the premises.
-/

namespace Formal.Band.HoldRace2
open Formal.Target Formal.Timing.SpecSettle Formal.Timing.SpecChain Formal.Band.TabTree Formal.Band.TabMem
  Formal.Band.TabStable Formal.Band.RamSetup Formal.Band.HoldRace Formal.Cells.SpecFbChain Formal.Cells.StartBound
  Formal.Timing.Island

/-- A sender latch: its gate, pin chains, enable pin (reading `cp`, its controller), feedback pin, constant pins. -/
structure Sender where
  sg : Gate
  spcs : List PinChain
  en : Nat
  fb : Nat
  cp : Nat
  held : List (Nat × Bool)
  deriving Inhabited

def Sender.src (s : Sender) (i : Nat) : Nat := (s.spcs.getD i ⟨0, []⟩).src

structure H2Inst where
  kn : Nat
  kd : Nat
  n : Nat
  rowsA : List (List MRow)
  rootsA : List Root
  onesA : List Nat
  nC : Nat
  KA : Nat
  senders : List Sender
  aoS : List (List Nat)
  boS : List (List Nat)
  rowsS : List (List SRow)
  rootsS : List KRoot
  Ec : List Nat
  lg : Gate
  lpcs : List PinChain
  le : Nat
  ld : Nat
  lj : Nat
  pe : Bool
  pd : Bool
  held : List (Nat × Bool)
  lconst : List Gate
  nD : Nat
  Smax : Nat
  aL : List Nat
  We : List Nat
  Wd : List Nat
  Hh : List Nat
  aLG : Nat

def H2Inst.bd (I : H2Inst) (k : Nat) : Bd := ⟨I.kn, I.kd, k, k + 1, I.n⟩
def H2Inst.rA (I : H2Inst) (k : Nat) : List MRow := I.rowsA.getD k []
def H2Inst.rS (I : H2Inst) (k : Nat) : List SRow := I.rowsS.getD k []
def H2Inst.valA (I : H2Inst) (u : Nat) : Bool := I.onesA.contains u
def H2Inst.lsrc (I : H2Inst) (i : Nat) : Nat := (I.lpcs.getD i ⟨0, []⟩).src
def H2Inst.lo (I : H2Inst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).lo).sum
def H2Inst.hi (I : H2Inst) (k i : Nat) : Nat := ((pinArcs I.lg I.lpcs i).map (I.bd k).hi).sum
def H2Inst.slo (I : H2Inst) (k : Nat) (s : Sender) (i : Nat) : Nat := ((pinArcs s.sg s.spcs i).map (I.bd k).lo).sum
def H2Inst.shi (I : H2Inst) (k : Nat) (s : Sender) (i : Nat) : Nat := ((pinArcs s.sg s.spcs i).map (I.bd k).hi).sum
def H2Inst.storeA (I : H2Inst) (k : Nat) : List MRow := (I.rA k).filter fun r => r.fb.isSome

/-- A sender holds: enable at 0 and feedback at `w` force `w` (both `w`), with its constant pins. -/
def senderB (s : Sender) : Bool :=
  [true, false].all fun w => ForcesP s.sg.k s.sg.init ((s.en, false) :: (s.fb, w) :: s.held) w

def senderOK (I : H2Inst) (k : Nat) (i : Nat) (s : Sender) : Bool :=
  pinsOK s.sg s.spcs && decide (s.en < s.sg.k) && decide (s.fb < s.sg.k) && decide (s.en ≠ s.fb) &&
  s.src s.fb == s.sg.out && s.src s.en == s.cp && senderB s &&
  s.held.all (fun h => decide (h.1 < s.sg.k) && I.lconst.any fun g => g.out == s.src h.1 && g.k == 0 &&
    g.arcs.isEmpty && g.init.testBit 0 == h.2) &&
  (List.range s.sg.k).all (fun j => ordB (pinArcs s.sg s.spcs j)) &&
  decide (1 ≤ I.slo k s s.fb) && decide (2 * cStartN' s.sg s.spcs ≤ I.Smax) &&
  isMRow (I.rA k) s.cp && !I.onesA.contains s.cp &&
  -- hold_mem's windows: s = t0 + aoS, premise window inside [t0, t0 + KA], C' = 0 covering the enable reads
  decide (I.shi k s s.fb ≤ (I.aoS.getD k []).getD i 0) && decide ((I.aoS.getD k []).getD i 0 ≤ I.KA) &&
  decide ((mRowOf (I.rA k) s.cp).ao + I.shi k s s.en ≤ (I.aoS.getD k []).getD i 0) &&
  decide ((I.boS.getD k []).getD i 0 ≤ (mRowOf (I.rA k) s.cp).bo + I.slo k s s.en) &&
  -- the sender is a stable root of the cone from its window start, and its window covers the cone's end
  I.rootsS.all (fun q => q.node != s.sg.out || decide ((I.aoS.getD k []).getD i 0 ≤ q.ao)) &&
  decide (I.Ec.getD k 0 ≤ (I.boS.getD k []).getD i 0)

def rootSOK2 (I : H2Inst) (q : KRoot) : Bool :=
  q.val == none && I.senders.any (fun s => s.sg.out == q.node)

def sliceOK (I : H2Inst) (k : Nat) : Bool :=
  chkM (I.bd k) (I.rA k) I.rootsA I.valA I.Smax &&
  (I.storeA k).all (fun r => !I.onesA.contains r.gate.out && match r.fb with
    | some f => decide (r.U (I.bd k) f ≤ r.ao) && decide (r.ao ≤ I.KA)
    | none => true) &&
  (List.range I.senders.length).all (fun i => senderOK I k i (I.senders.getD i default)) &&
  chkS (I.bd k) (I.rS k) I.rootsS I.Smax && isSRow (I.rS k) I.nD &&
  (List.range I.lg.k).all (fun i => ordB (pinArcs I.lg I.lpcs i) && decide (I.hi k i ≤ I.Hh.getD k 0)) &&
  decide (1 ≤ I.lo k I.lj) &&
  decide (I.KA + 1 + I.hi k I.le ≤ I.aL.getD k 0 + I.We.getD k 0) &&
  decide (I.KA + 1 + I.hi k I.ld ≤ I.aL.getD k 0 + I.Wd.getD k 0) &&
  decide (I.aL.getD k 0 + I.hi k I.lj ≤ I.KA + 1 + I.lo k I.le) &&
  decide (I.We.getD k 0 ≤ I.KA + 1) &&
  decide ((sRowOf (I.rS k) I.nD).ao + I.Wd.getD k 0 ≤ I.KA + 1) &&
  decide (I.KA + 1 + I.hi k I.le ≤ I.Ec.getD k 0 + I.lo k I.ld + 1) &&
  decide (I.aL.getD k 0 ≤ I.aLG)

def instOK (I : H2Inst) : Bool :=
  decide (0 < I.kd) && decide (I.kn ≤ I.kd) && decide (0 < I.n) &&
  I.rootsA.all (fun q => q.node == I.nC && decide (q.bo ≤ I.KA)) && I.onesA.contains I.nC &&
  I.rootsS.all (rootSOK2 I) &&
  pinsOK I.lg I.lpcs && decide (I.le < I.lg.k) && decide (I.ld < I.lg.k) && decide (I.lj < I.lg.k) &&
  decide (I.le ≠ I.ld) && decide (I.le ≠ I.lj) && decide (I.ld ≠ I.lj) &&
  decide (I.lsrc I.lj = I.lg.out) && decide (I.lsrc I.le = I.nC) && decide (I.lsrc I.ld = I.nD) &&
  decide (I.pe = false) &&
  latchB I.lg.k I.lg.init I.le I.ld I.lj I.pe I.pd I.held &&
  I.held.all (fun h => decide (h.1 < I.lg.k) && I.lconst.any fun g => g.out == I.lsrc h.1 && g.k == 0 &&
    g.arcs.isEmpty && g.init.testBit 0 == h.2) &&
  I.held.all (fun q => I.held.lookup q.1 == some q.2) &&
  I.senders.all (fun s => s.held.all fun q => s.held.lookup q.1 == some q.2) &&
  decide (2 * cStartN' I.lg I.lpcs ≤ I.Smax) &&
  (List.range I.n).all (sliceOK I)

def coneOf (I : H2Inst) : List Gate :=
  (I.lg :: I.lpcs.flatMap PinChain.chain) ++ I.lconst ++
  (I.senders.flatMap fun s => s.sg :: s.spcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.rA k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain) ++
  ((List.range I.n).flatMap fun k => (I.rS k).flatMap fun r => r.gate :: r.pcs.flatMap PinChain.chain)


theorem senderB_sound {s : Sender} (h : senderB s = true) (w : Bool) :
    ForcesP s.sg.k s.sg.init ((s.en, false) :: (s.fb, w) :: s.held) w = true := by
  simp only [senderB, List.all_cons, List.all_nil, Bool.and_true, Bool.and_eq_true] at h
  cases w
  · exact h.2
  · exact h.1

/-- **A link latch fed through a compute holds a constant through its close, from checked tables.** -/
theorem hold2_safe (I : H2Inst) (hI : instOK I = true) (N : Net) (x : Beh) (hN : N.WF)
    (hb : Behaves (pk I.kn I.kd) N x) (hmem : ∀ g ∈ coneOf I, g ∈ N.gates) (t0 E : Nat) (hS : I.Smax ≤ t0)
    (hC1 : ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x I.nC t = true)
    (hC0 : ∀ t, t0 + I.KA + 1 ≤ t → t ≤ E → x I.nC t = false)
    (hstore : ∀ k, k < I.n → ∀ r ∈ I.storeA k, ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x r.gate.out t = I.valA r.gate.out)
    (hsender : ∀ s ∈ I.senders, ∃ w, ∀ t, t0 ≤ t → t ≤ t0 + I.KA → x s.sg.out t = w) :
    ∃ w : Bool, ∀ s, t0 + I.aLG ≤ s → s ≤ E → x I.lg.out s = w := by
  obtain ⟨c, hc0, hc1, hall⟩ := hb
  simp only [instOK, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at hI
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hkd, hkn⟩, hn⟩, hrA⟩, hCone⟩, hrS⟩, hpins⟩, hle⟩, hld⟩, hlj⟩, hed⟩, hej⟩, hdj⟩, hfbj⟩, hsrce⟩, hsrcd⟩, hpe⟩, hlatch⟩, hheld⟩, hlook⟩, hslook⟩, hSm⟩, hsl⟩ := hI
  have hp : Sane (pk I.kn I.kd) := sane_pk hkd hkn
  obtain ⟨k, hk, hck0, hck1⟩ := slice_of I.n hn hc0 hc1
  have hB : (I.bd k).OK := ⟨hkd, hkn, hn⟩
  have hs := hsl k hk
  simp only [sliceOK, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hs
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hchk, hstOK⟩, hsend⟩, hchkS⟩, hDrow⟩, hpinsk⟩, hloj⟩, hAe⟩, hAd⟩, hloop⟩, hWe⟩, hWd⟩, hmarg⟩, haLG⟩ := hs
  have hcgG : ∀ {g : Gate} {pcs : List PinChain}, g ∈ N.gates → (∀ g' ∈ pcs.flatMap PinChain.chain, g' ∈ N.gates) →
      pinsOK g pcs = true →
      CGateOK (pk I.kn I.kd) c g (fun i => (pcs.getD i ⟨0, []⟩).src) (pinArcs g pcs) (cStart (pk I.kn I.kd) g pcs) x :=
    fun hg hch hpi => collapse hp hc0 hc1 (hall _ hg) (arcsOK_of_wf hN hg) _ hpi
      (fun _ _ g' hg' => ⟨hall g' (hch g' (chain_mem hg')), arcsOK_of_wf hN (hch g' (chain_mem hg'))⟩)
  have hmemC : ∀ {l : List Gate}, l ⊆ coneOf I → ∀ g ∈ l, g ∈ N.gates := fun hl g hg => hmem g (hl hg)
  -- constants listed in lconst hold their INIT bit
  have hconst : ∀ g ∈ I.lconst, g.k = 0 → g.arcs.isEmpty = true → ∀ t, x g.out t = g.init.testBit 0 := by
    intro g hg hk0 ha t
    have hgN : g ∈ N.gates := hmem g (List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _
      (List.mem_append_right _ hg))))
    obtain ⟨F, -, hFt⟩ := hall g hgN
    have hst0 : g.start (pk I.kn I.kd) = 0 := by simp only [Gate.start]; rw [List.isEmpty_iff.mp ha]; rfl
    obtain ⟨-, hout⟩ := hFt t (by omega)
    rw [hout, hk0]; simp [addr]
  -- the ack side
  have hT := tab_mem hB hck0 hck1 (I.rA k) I.rootsA I.valA I.Smax t0 hchk
    (fun r hr => by
      have h1 : r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := by
        intro g hg
        apply List.mem_append_left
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
      simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h3
      exact hstore k hk r hst t (by omega) (by omega))
    (fun q hq t h1 h2 => by
      have hq' := hrA q hq
      simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hq'
      rw [hq'.1]
      have : I.valA I.nC = true := hCone
      rw [this]; exact hC1 t (by omega) (by omega))
  -- each sender holds its bit on its window
  have hSd : ∀ i, i < I.senders.length → ∃ w, ∀ t, t0 + (I.aoS.getD k []).getD i 0 ≤ t →
      t ≤ t0 + (I.boS.getD k []).getD i 0 → x (I.senders.getD i default).sg.out t = w := by
    intro i hi
    set s := I.senders.getD i default with hsdef
    have hsm : s ∈ I.senders := by rw [hsdef, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]; exact List.getElem_mem hi
    have hso := hsend i hi
    rw [← hsdef] at hso
    simp only [senderOK, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range, beq_iff_eq,
      Bool.not_eq_true'] at hso
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨sp, sen⟩, sfbk⟩, sne⟩, sfb⟩, scp⟩, sB⟩, sheld⟩, sord⟩, slo1⟩, sSm⟩, scpr⟩, scp1⟩, s1⟩, s2⟩, s3⟩, s4⟩, sroot⟩, sEc⟩ := hso
    obtain ⟨w, hw⟩ := hsender s hsm
    have hsl0 : s.sg :: s.spcs.flatMap PinChain.chain ⊆ coneOf I := by
      intro g hg
      apply List.mem_append_left; apply List.mem_append_left; apply List.mem_append_right
      exact List.mem_flatMap.mpr ⟨s, hsm, hg⟩
    have hcg := hcgG (hmem _ (hsl0 List.mem_cons_self)) (fun g hg => hmem g (hsl0 (List.mem_cons_of_mem _ hg))) sp
    have hbs : CBands (pk I.kn I.kd) c s.sg.k (pinArcs s.sg s.spcs) (I.slo k s) (I.shi k s) := by
      intro j hj D hD
      exact sumAdm_slice hB hck0 hck1 _ D (sord j hj) hD
    have hcpz : ∀ u, t0 + (mRowOf (I.rA k) s.cp).ao ≤ u → u ≤ t0 + (mRowOf (I.rA k) s.cp).bo → x s.cp u = false := by
      intro u h1 h2
      obtain ⟨hm, ho⟩ := mRowOf_mem scpr
      have := hT _ hm u h1 h2
      rw [ho] at this
      rw [this]; simpa [H2Inst.valA] using scp1
    have hslook : ∀ q ∈ s.held, s.held.lookup q.1 = some q.2 := by
      intro q hq
      have := hslook s hsm q hq
      simpa using this
    refine ⟨w, fun t h1 h2 => ?_⟩
    exact Formal.Cells.CtlChain.hold_mem (g := s.sg) (src := fun j => (s.spcs.getD j ⟨0, []⟩).src) hcg hbs [s.en]
      (fun j hj => by simp at hj; rw [hj]; exact sen) sfbk (by exact sfb) slo1 (fun _ => false) w
      (fun j => s.held.any fun q => q.1 == j) (fun j => (s.held.lookup j).getD false)
      (fun v hh hP hv => by
        apply forcesP_sound (senderB_sound sB w)
        intro e he
        simp only [List.mem_cons] at he
        rcases he with rfl | rfl | he
        · exact ⟨sen, hP s.en (by simp)⟩
        · exact ⟨sfbk, hv⟩
        · have hq1 : e.1 < s.sg.k := (sheld e he).1
          refine ⟨hq1, ?_⟩
          have h3 := hh e.1 hq1 (by simp only [List.any_eq_true, beq_iff_eq]; exact ⟨e, he, rfl⟩)
          rw [h3, hslook e he]; rfl)
      (fun j hj hh t' => by
        simp only [List.any_eq_true, beq_iff_eq] at hh
        obtain ⟨q, hq, hqj⟩ := hh
        have h3 := sheld q hq
        simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, beq_iff_eq] at h3
        obtain ⟨-, g, hg, ⟨⟨⟨hgo, hgk⟩, hga⟩, hgi⟩⟩ := h3
        subst hqj
        show x (s.src q.1) t' = _
        rw [← hgo, hconst g hg hgk hga t', hslook q hq, hgi]; rfl)
      (s := t0 + (I.aoS.getD k []).getD i 0) (E := t0 + (I.boS.getD k []).getD i 0)
      (by
        have h5 := cStart_le_m hp s.sg s.spcs
        have h6 := mOf_pk_le hkd hkn
        have h7 := Nat.mul_le_mul_right (cStartN' s.sg s.spcs) h6
        omega)
      (fun u h3 h4 => hw u (by omega) (by omega))
      (fun j hj u h3 h4 => by
        simp at hj; subst hj
        show x (s.src s.en) u = false
        rw [scp]; exact hcpz u (by omega) (by omega)) t h1 h2
  -- the compute cone
  have hC := tab_stable hB hck0 hck1 (I.rS k) I.rootsS I.Smax t0 (t0 + I.Ec.getD k 0) hchkS
    (fun r hr => by
      have h1 : r.gate :: r.pcs.flatMap PinChain.chain ⊆ coneOf I := by
        intro g hg
        apply List.mem_append_right
        exact List.mem_flatMap.mpr ⟨k, List.mem_range.mpr hk, List.mem_flatMap.mpr ⟨r, hr, hg⟩⟩
      exact hcgG (hmem _ (h1 List.mem_cons_self)) (fun g hg => hmem g (h1 (List.mem_cons_of_mem _ hg))) (by
        have := hchkS
        simp only [chkS, Bool.and_eq_true, List.all_eq_true] at this
        have h2 := this.2 r hr
        simp only [sRowOK, Bool.and_eq_true] at h2
        exact h2.1.1.1.1.1)) hS
    (fun q hq t h1 h2 b hbv => by
      have := hrS q hq
      simp only [rootSOK2, Bool.and_eq_true, beq_iff_eq] at this
      rw [this.1] at hbv; cases hbv)
    (fun q hq hv => by
      have h := hrS q hq
      simp only [rootSOK2, Bool.and_eq_true, beq_iff_eq, List.any_eq_true] at h
      obtain ⟨-, s, hsm, hso⟩ := h
      obtain ⟨i, hi, hsi⟩ := List.getElem_of_mem hsm
      have hgi : I.senders.getD i default = s := by
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]; exact hsi
      have hso2 := hsend i hi
      rw [hgi] at hso2
      simp only [senderOK, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, bne_iff_ne, ne_eq,
        Bool.or_eq_true] at hso2
      have hq1 : (I.aoS.getD k []).getD i 0 ≤ q.ao := by
        rcases hso2.1.2 q hq with h1 | h1
        · exact absurd hso.symm h1
        · exact h1
      have hEc := hso2.2
      obtain ⟨w, hw⟩ := hSd i hi
      rw [hgi] at hw
      refine ⟨w, fun t h1 h2 => ?_⟩
      rw [← hso]
      exact hw t (by omega) (by omega))
  obtain ⟨hDm, hDo⟩ := sRowOf_mem hDrow
  obtain ⟨wD, hwD⟩ := hC _ hDm
  rw [hDo] at hwD
  -- the latch
  have hmemL : ∀ g, g ∈ I.lg :: I.lpcs.flatMap PinChain.chain → g ∈ N.gates :=
    fun g hg => hmem g (List.mem_append_left _ (List.mem_append_left _ (List.mem_append_left _
      (List.mem_append_left _ hg))))
  have hLg := hcgG (hmemL _ List.mem_cons_self) (fun g hg => hmemL g (List.mem_cons_of_mem _ hg)) hpins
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
  refine ⟨wD ^^ I.pd, fun s h1 h2 => ?_⟩
  exact latch_close_pin (src := fun i => (I.lpcs.getD i ⟨0, []⟩).src) hLg hbands hle hld hlj hed hej hdj hfbj
    hloj I.pe I.pd (fun i => I.held.any fun q => q.1 == i) (fun i => (I.held.lookup i).getD false)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).1 hw)
    (fun w hw hh => (latchB_sound hlatch hle hld hlj hheldk w (hcons w hh)).2 hw)
    (t0 + I.KA + 1) E (I.We.getD k 0) (I.Wd.getD k 0) (t0 + I.aL.getD k 0) (I.Hh.getD k 0) (wD ^^ I.pd)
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
      rw [this, hC1 t (by omega) (by omega), hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.le ⟨0, []⟩).src = I.nC := hsrce
      rw [this, hC0 t (by omega) h4, hpe]; rfl)
    (fun t h3 h4 => by
      have : (I.lpcs.getD I.ld ⟨0, []⟩).src = I.nD := hsrcd
      rw [this, hwD t (by omega) (by omega)])
    (by
      have h5 := cStart_le_m hp I.lg I.lpcs
      have h6 := mOf_pk_le hkd hkn
      have h7 := Nat.mul_le_mul_right (cStartN' I.lg I.lpcs) h6
      omega)
    (by omega) (by omega) (by omega) s (by omega) (by omega)

end Formal.Band.HoldRace2
