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
  | fork | join | steer | other
  deriving DecidableEq, Repr

/-- One node of bdc's graph at the token level. A steer (cond_br) has `ins = [condition, data]` and
`outs = [true side, false side]`. -/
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
    SteerOut (ch t) true (ch c) (ch d) ∧ SteerOut (ch f) false (ch c) (ch d))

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
  obtain ⟨hOrd, hFork, hJoin, hSteer⟩ := hS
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

/-- **=2's nests, on bdc's graph.** The exit join (`ctrlEnd'` here names its output, `join(x, c_exit)` in x's place):
its m-th token is offered after completions 0..e of every store, e being the m-th exit. -/
theorem exitjoin_after_stores_g (g : List Node) (ch : Nat → Ch) (hS : Sem g ch) (w : WitD) (hw : shapeD g w = true)
    {m : Nat} (hm : (ch w.ctrlEnd').ex m) {e : Nat} (he : side (ch w.cond) w.xb e = true)
    (hc : cnt (side (ch w.cond) w.xb) e = m) (s : Fin w.comps.length) {j : Nat} (hj : j ≤ e) :
    (ch (w.comps.get s)).ex j ∧ (ch (w.comps.get s)).t j < (ch w.ctrlEnd').t m := by
  obtain ⟨hR, hE⟩ := ringOK_of g ch hS w hw
  exact exitjoin_after_stores (ringOf ch w) hR (ch w.ctrlEnd') hE hm he hc s hj

end Formal.Rewrite.StoreGraph
