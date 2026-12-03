import Formal.Rewrite.StoreToken

/-!
# Formal.Rewrite.StoreGraph -- the store token's pattern read off bdc's graph, in Lean (shard A, 2026-11-29)

**Problem, plainly.** `StoreToken.lean` proves that memEnd comes after every store completion for any ring whose
channels satisfy `Ring.OK` and `ExitD.OK`. Until now the step from bdc's actual graph to those premises was taken by
`tools-A/storetoken/ptcheck.py` (Python). This file makes that step Lean-checked for one kernel at a time:
- a graph is a list of bdc nodes (kind, input channels, output channels), extracted from bdc's final graph;
- `Sem g ch`: the token semantics of every listed node (the trusted cell semantics StoreToken.lean's header names:
  a fork output copies its input, a join's output waits for each input, a cond_br's two outputs are its condition's
  two sides) and every channel four-phase;
- `shapeD g w = true` (decided): the listed nodes form the ring and the direct exit (the tap fork, the completion join,
  the ring steer, the exit join), as the witness `w` names them;
- `memEnd_after_stores_g`: then memEnd's k-th token comes after completions 0..e of every store.

The memEnd join itself (`u<mc>_uend` reads the exit join's request) is in bdc's Verilog, not its graph: it stays a
premise (`hmem`), as in ptcheck.
-/

namespace Formal.Rewrite.StoreGraph
open Formal.Rewrite.StoreToken

inductive Kind where
  | fork | join | steer | mux | other
  deriving DecidableEq, Repr

/-- One node of bdc's graph at the token level. A steer (cond_br) has `ins = [condition, data]` and
`outs = [true side, false side]`; a mux has `ins = select :: data inputs` and one output. -/
structure Node where
  kind : Kind
  ins : List Nat
  outs : List Nat
  deriving DecidableEq, Repr

/-- The token semantics of the listed nodes under a behaviour `ch` (channel id -> channel). -/
def Sem (g : List Node) (ch : Nat → Ch) : Prop :=
  (∀ n ∈ g, ∀ c ∈ n.ins ++ n.outs, (ch c).Ord) ∧
  (∀ n ∈ g, n.kind = .fork → ∀ i ∈ n.ins, ∀ o ∈ n.outs, Copies (ch o) (ch i)) ∧
  (∀ n ∈ g, n.kind = .join → ∀ o ∈ n.outs, ∀ i ∈ n.ins, Waits (ch o) (ch i)) ∧
  (∀ n ∈ g, n.kind = .steer → ∀ c d t f, n.ins = [c, d] → n.outs = [t, f] →
    SteerOut (ch t) true (ch c) (ch d) ∧ SteerOut (ch f) false (ch c) (ch d)) ∧
  (∀ n ∈ g, n.kind = .mux → ∀ sl zs o, n.ins = sl :: zs → n.outs = [o] →
    Mux (ch o) (ch sl) (fun p => ch (zs.getD p 0)))

/-- The witness ptcheck finds: channel ids and node positions. -/
structure WitD where
  cond : Nat
  condT : Nat
  condS : Nat
  comps : List Nat
  cNext : Nat
  cExit : Nat
  other : Nat
  xb : Bool
  ctrlEnd' : Nat
  tap : Nat
  jn : Nat
  st : Nat
  ej : Nat

/-- The steer's output on side `b`. -/
def sideOut (t f : Nat) (b : Bool) : Nat := if b then t else f

/-- The shape, decided: the tap fork reads `cond` and offers `condT`, `condS`; the completion join offers `cNext` and
reads every completion; the ring steer reads `condS` and `cNext` and offers `cExit` on side `xb`; the exit join offers
`ctrlEnd'` and reads `cExit`. -/
def shapeD (g : List Node) (w : WitD) : Bool :=
  (match g[w.tap]? with
   | some n => n.kind == .fork && n.ins == [w.cond] && n.outs.contains w.condS
   | none => false) &&
  (match g[w.jn]? with
   | some n => n.kind == .join && n.outs == [w.cNext] && w.comps.all (fun c => n.ins.contains c)
   | none => false) &&
  (g[w.st]? == some ⟨.steer, [w.condS, w.cNext], if w.xb then [w.cExit, w.other] else [w.other, w.cExit]⟩) &&
  (match g[w.ej]? with
   | some n => n.kind == .join && n.outs == [w.ctrlEnd'] && n.ins.contains w.cExit
   | none => false)

/-- The ring the witness names. -/
def ringOf (ch : Nat → Ch) (w : WitD) : Ring (Fin w.comps.length) where
  comp s := ch (w.comps.get s)
  cond := ch w.cond
  condT := ch w.condT
  condS := ch w.condS
  ctl := ch w.other
  x := ch w.other
  cNext := ch w.cNext
  cExit := ch w.cExit
  xb := w.xb

theorem getElem?_mem {g : List Node} {i : Nat} {n : Node} (h : g[i]? = some n) : n ∈ g := by
  rcases List.getElem?_eq_some_iff.mp h with ⟨hi, he⟩
  rw [← he]; exact List.getElem_mem hi

/-- **The ring and the direct exit, from the graph.** -/
theorem ringOK_of (g : List Node) (ch : Nat → Ch) (hS : Sem g ch) (w : WitD) (hw : shapeD g w = true) :
    (ringOf ch w).OK ∧ Waits (ch w.ctrlEnd') (ch w.cExit) := by
  obtain ⟨hOrd, hFork, hJoin, hSteer, -⟩ := hS
  simp only [shapeD, Bool.and_eq_true, beq_iff_eq] at hw
  obtain ⟨⟨⟨htap, hjn⟩, hst⟩, hej⟩ := hw
  -- the nodes
  have mst := getElem?_mem hst
  cases htv : g[w.tap]? with
  | none => simp [htv] at htap
  | some nt =>
  rw [htv] at htap
  simp only [Bool.and_eq_true, beq_iff_eq] at htap
  obtain ⟨⟨htk, hti⟩, hto⟩ := htap
  have mtap := getElem?_mem htv
  cases hjv : g[w.jn]? with
  | none => simp [hjv] at hjn
  | some nj =>
  cases hev : g[w.ej]? with
  | none => simp [hev] at hej
  | some ne =>
  rw [hjv] at hjn; rw [hev] at hej
  simp only [Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at hjn hej
  obtain ⟨⟨hjk, hjo⟩, hjc⟩ := hjn
  obtain ⟨⟨hek, heo⟩, hec⟩ := hej
  have mjn := getElem?_mem hjv
  have mej := getElem?_mem hev
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · -- tapS: condS copies cond
    exact hFork _ mtap htk w.cond (by rw [hti]; simp) w.condS (List.contains_iff_mem.mp hto)
  · -- ordS
    exact hOrd _ mtap w.condS (List.mem_append_right _ (List.contains_iff_mem.mp hto))
  · -- ordC: every completion is four-phase (it is an input of the completion join)
    intro s
    exact hOrd _ mjn _ (List.mem_append_left _ (List.contains_iff_mem.mp (hjc _ (List.get_mem _ _))))
  · -- joinS
    intro s
    have hout : w.cNext ∈ nj.outs := by rw [hjo]; simp
    exact hJoin _ mjn hjk _ hout _ (List.contains_iff_mem.mp (hjc _ (List.get_mem _ _)))
  · -- steer: the exit side
    have h := hSteer _ mst rfl w.condS w.cNext (if w.xb then w.cExit else w.other)
      (if w.xb then w.other else w.cExit) rfl (by cases w.xb <;> rfl)
    cases hx : w.xb
    · simpa [ringOf, hx] using h.2
    · simpa [ringOf, hx] using h.1
  · -- the exit join waits for the ring's exit
    have hout : w.ctrlEnd' ∈ ne.outs := by rw [heo]; simp
    exact hJoin _ mej hek _ hout _ (List.contains_iff_mem.mp hec)

/-- **memEnd after every store, on bdc's graph.** For the direct exit (ExitD): with the node semantics, the shape
decided on the listed nodes, and the memEnd join reading the exit join (`hmem`, bdc's Verilog), memEnd's k-th token is
offered after completions 0..e of every store, e being the k-th exit in the loop test. -/
theorem memEnd_after_stores_g (g : List Node) (ch : Nat → Ch) (hS : Sem g ch) (w : WitD) (hw : shapeD g w = true)
    (memEnd : Ch) (hmem : Waits memEnd (ch w.ctrlEnd'))
    {k : Nat} (hk : memEnd.ex k) {e : Nat} (he : side (ch w.cond) w.xb e = true)
    (hc : cnt (side (ch w.cond) w.xb) e = k) (s : Fin w.comps.length) {j : Nat} (hj : j ≤ e) :
    (ch (w.comps.get s)).ex j ∧ (ch (w.comps.get s)).t j < memEnd.t k := by
  obtain ⟨hR, hE⟩ := ringOK_of g ch hS w hw
  exact memEnd_after_stores_d (ringOf ch w) ⟨ch w.ctrlEnd', memEnd⟩ hR ⟨hE, hmem⟩ hk he hc s hj

/-- The merge exit (fill, test_memory_1 / 2): the loop's exit x is one operand (position `px`) of a control_merge M;
a fork of M's index selects a mux whose input `px` is the ring's exit; the exit join reads the mux. -/
structure WitM where
  d : WitD
  idx : Nat
  idx1 : Nat
  zs : List Nat
  px : Nat
  cFin : Nat
  itap : Nat
  mx : Nat

def shapeM (g : List Node) (w : WitM) : Bool :=
  -- the ring as in shapeD, with the exit join reading c_fin instead of the ring's exit
  (match g[w.d.tap]? with
   | some n => n.kind == .fork && n.ins == [w.d.cond] && n.outs.contains w.d.condS
   | none => false) &&
  (match g[w.d.jn]? with
   | some n => n.kind == .join && n.outs == [w.d.cNext] && w.d.comps.all (fun c => n.ins.contains c)
   | none => false) &&
  (g[w.d.st]? == some ⟨.steer, [w.d.condS, w.d.cNext], if w.d.xb then [w.d.cExit, w.d.other] else [w.d.other, w.d.cExit]⟩) &&
  (match g[w.d.ej]? with
   | some n => n.kind == .join && n.outs == [w.d.ctrlEnd'] && n.ins.contains w.cFin
   | none => false) &&
  (match g[w.itap]? with
   | some n => n.kind == .fork && n.ins == [w.idx] && n.outs.contains w.idx1
   | none => false) &&
  (g[w.mx]? == some ⟨.mux, w.idx1 :: w.zs, [w.cFin]⟩) && decide (w.px < w.zs.length) && (w.zs.getD w.px 0 == w.d.cExit)

/-- **memEnd after every store, merge exit, on bdc's graph.** With the node semantics, the shape decided, the memEnd
join reading the exit join and memEnd four-phase (`hmem`, `hordM`: bdc's Verilog): for every call k' <= k that left
through the loop (M's index at k' is x's position), memEnd's k-th token is offered after completions 0..e of every
store, e being that run's last execution. -/
theorem memEnd_after_stores_gM (g : List Node) (ch : Nat → Ch) (hS : Sem g ch) (w : WitM) (hw : shapeM g w = true)
    (memEnd : Ch) (hmem : Waits memEnd (ch w.d.ctrlEnd')) (hordM : memEnd.Ord)
    {k : Nat} (hk : memEnd.ex k) {k' : Nat} (hk' : k' ≤ k) (hx : (ch w.idx).v k' = w.px)
    {e : Nat} (he : side (ch w.d.cond) w.d.xb e = true)
    (hc : cnt (side (ch w.d.cond) w.d.xb) e = cnt (isP (ch w.idx) w.px) k')
    (s : Fin w.d.comps.length) {j : Nat} (hj : j ≤ e) :
    (ch (w.d.comps.get s)).ex j ∧ (ch (w.d.comps.get s)).t j < memEnd.t k := by
  obtain ⟨hOrd, hFork, hJoin, hSteer, hMux⟩ := hS
  simp only [shapeM, Bool.and_eq_true, beq_iff_eq] at hw
  obtain ⟨⟨⟨⟨⟨⟨⟨htap, hjn⟩, hst⟩, hej⟩, hit⟩, hmx⟩, -⟩, hzx⟩ := hw
  -- the ring's premises: as in ringOK_of, from the same four nodes (the exit join's input is c_fin here)
  have mst := getElem?_mem hst
  cases htv : g[w.d.tap]? with
  | none => simp [htv] at htap
  | some nt =>
  rw [htv] at htap
  simp only [Bool.and_eq_true, beq_iff_eq] at htap
  obtain ⟨⟨htk, hti⟩, hto⟩ := htap
  have mtap := getElem?_mem htv
  cases hjv : g[w.d.jn]? with
  | none => simp [hjv] at hjn
  | some nj =>
  rw [hjv] at hjn
  simp only [Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at hjn
  obtain ⟨⟨hjk, hjo⟩, hjc⟩ := hjn
  have mjn := getElem?_mem hjv
  cases hev : g[w.d.ej]? with
  | none => simp [hev] at hej
  | some ne =>
  rw [hev] at hej
  simp only [Bool.and_eq_true, beq_iff_eq] at hej
  obtain ⟨⟨hek, heo⟩, hec⟩ := hej
  have mej := getElem?_mem hev
  cases hiv : g[w.itap]? with
  | none => simp [hiv] at hit
  | some ni =>
  rw [hiv] at hit
  simp only [Bool.and_eq_true, beq_iff_eq] at hit
  obtain ⟨⟨hik, hii⟩, hio⟩ := hit
  have mit := getElem?_mem hiv
  have mmx := getElem?_mem hmx
  have hR : (ringOf ch w.d).OK := by
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · exact hFork _ mtap htk w.d.cond (by rw [hti]; simp) w.d.condS (List.contains_iff_mem.mp hto)
    · exact hOrd _ mtap w.d.condS (List.mem_append_right _ (List.contains_iff_mem.mp hto))
    · intro s
      exact hOrd _ mjn _ (List.mem_append_left _ (List.contains_iff_mem.mp (hjc _ (List.get_mem _ _))))
    · intro s
      have hout : w.d.cNext ∈ nj.outs := by rw [hjo]; simp
      exact hJoin _ mjn hjk _ hout _ (List.contains_iff_mem.mp (hjc _ (List.get_mem _ _)))
    · have h := hSteer _ mst rfl w.d.condS w.d.cNext (if w.d.xb then w.d.cExit else w.d.other)
        (if w.d.xb then w.d.other else w.d.cExit) rfl (by cases w.d.xb <;> rfl)
      cases hx : w.d.xb
      · simpa [ringOf, hx] using h.2
      · simpa [ringOf, hx] using h.1
  have hE : ExitM.OK (ringOf ch w.d)
      -- (M's operands, `ins`, are not used by ExitM.OK)
      ⟨ch w.idx, ch w.idx1, fun _ => ch 0, fun p => ch (w.zs.getD p 0), w.px, ch w.cFin, ch w.d.ctrlEnd', memEnd⟩ := by
    refine ⟨?_, ?_, ?_, ?_, ?_, hmem, hordM⟩
    · exact hFork _ mit hik w.idx (by rw [hii]; simp) w.idx1 (List.contains_iff_mem.mp hio)
    · exact hOrd _ mit w.idx1 (List.mem_append_right _ (List.contains_iff_mem.mp hio))
    · show ch (w.zs.getD w.px 0) = ch w.d.cExit
      rw [hzx]
    · exact hMux _ mmx rfl w.idx1 w.zs w.cFin rfl rfl
    · have hout : w.d.ctrlEnd' ∈ ne.outs := by rw [heo]; simp
      exact hJoin _ mej hek _ hout _ (List.contains_iff_mem.mp hec)
  exact memEnd_after_stores (ringOf ch w.d) _ hR hE hk hk' hx he hc s hj

/-- **=2's nests, on bdc's graph.** The exit join (`ctrlEnd'` here names its output, `join(x, c_exit)` in x's place):
its m-th token is offered after completions 0..e of every store, e being the m-th exit. -/
theorem exitjoin_after_stores_g (g : List Node) (ch : Nat → Ch) (hS : Sem g ch) (w : WitD) (hw : shapeD g w = true)
    {m : Nat} (hm : (ch w.ctrlEnd').ex m) {e : Nat} (he : side (ch w.cond) w.xb e = true)
    (hc : cnt (side (ch w.cond) w.xb) e = m) (s : Fin w.comps.length) {j : Nat} (hj : j ≤ e) :
    (ch (w.comps.get s)).ex j ∧ (ch (w.comps.get s)).t j < (ch w.ctrlEnd').t m := by
  obtain ⟨hR, hE⟩ := ringOK_of g ch hS w hw
  exact exitjoin_after_stores (ringOf ch w) hR (ch w.ctrlEnd') hE hm he hc s hj

end Formal.Rewrite.StoreGraph
