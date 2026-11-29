/-!
# Formal.Rewrite.StoreToken — research's BDC_STORE_LOOPTOKEN: memEnd still comes after every store (shard A, 2026-11-29)

**Problem, plainly.** bdc has joined each store's completion (the RAM has answered) into the control token that
leaves the store's block. So the call's end, the memory controller's `memEnd`, could not come before any store had
landed, and neither could `out0`, which bdc's `end` joins with `memEnd`.

Research's knob `BDC_STORE_LOOPTOKEN=1` (`bdc/emit.py` `_store_looptoken`, research head ee03663254) takes the
completions off the loop's own control. They feed a separate token `c`:
* a fork of the loop's entry control starts `c`;
* the loop's merge index muxes it;
* each execution makes `c' = join(c, its completions)`;
* a copy of the loop test steers `c'` back round the loop or out of it;
* the controller's `ctrlEnd` becomes `join(ctrlEnd, the c that leaves)`. Where the exit block has a merge M with several
  inputs (a zero-trip path), a mux on M's index picks between `c` and a copy of M's other inputs.

Does `memEnd` still come after every store completion of the call? It has to, for every input, trip count, schedule
and number of calls, including calls that skip the loop.

**Proved** (token level, for every graph the knob rewrites; nothing outside the pattern below is assumed):
* `exit_after`: the ring's m-th exit token is offered after completions 0..e of every store. Here e is the index of the
  m-th exit in the loop test's stream, i.e. the last execution of the m-th run of the loop.
* `memEnd_after_stores` (exit through a merge M with several inputs: fill): take any call k' ≤ k that left through
  the loop, and let e be the last execution of that run. Then memEnd's k-th token is offered after completions 0..e of
  every store.
* `memEnd_after_stores_d` (the loop's exit is M's only input, or is ctrlEnd itself: single_loop, loop_path,
  if_convert): memEnd's k-th token is after completions 0..e, where e is the k-th exit.
* `exitjoin_after_stores` (`=2`'s nests, where the loop's exit token waits for `c`): the same for that join's tokens.
  `orig_exit_after` gives the per-block join's exit token exactly the same conclusion, so the reader of a nest's inner
  exit is no worse off than before.
* `out_after_stores`: anything that waits for memEnd (bdc's `end`, which joins out0 with memEnd) inherits this.
* `merge_took_T_exit`: M's k'-th firing took the exit token that the loop's own terminator T offered at execution e,
  the same e. The e in the statements above is therefore the execution whose exit ended call k''s loop.

**Property 1, the array** (`Writes`, a model of when each write lands). The per-block join kept every write of an
execution before every write of a later one (`BlockOrder`). The knob keeps only each store's own order (`PortOrder`).
* `port_order_last` / `one_store_last`: with one store on the controller, or more generally when no address is written
  by two different stores, the array the call leaves is program order's (the last execution's write at every
  address), as with the per-block join (`block_order_last`).
* `two_stores_reorder`: two stores writing one address in different executions can leave the earlier execution's
  value. This is a side condition the knob's shape test does not check for a store-only controller.

**The pattern** is these node semantics, all at the token level, all strictly causal:
* `Copies`, a fork output: its k-th token is after the input's k-th and carries the same value.
* `Waits`, a join input.
* `SteerOut`, a cond_br output: its m-th token comes from the firing that read the m-th condition with that side's value.
* `Mux`: its k-th firing reads select p and input p's next unread token.
* `CMerge`, a control_merge: its index k says which input's next token it took.
* `Ch.Ord`: a channel offers its tokens in order.

Not used, so the ordering holds whatever they do: the ring's own mux, the entry fork, and the tap on the loop merge's
index. They matter for liveness only.

**Negative controls** (each premise can fail the conclusion): `ctl_nojoin`, `ctl_steer_other_test` and
`ctl_end_no_ring` each break one piece of the construction and give a concrete trace with an early memEnd:
* drop the completion from the ring's join (research's `BDC_STORE_NOJOIN`);
* let the ring's steer read a test other than T's;
* let ctrlEnd not wait for the ring.

`nonvacuous_fill` is a two-call trace of fill's shape (one call through the loop, one through the zero-trip path) that
meets every premise.

**What this does not show:**
* That bdc builds this pattern. `formal/tools-A/storetoken/ptcheck.py` checks it on bdc's own rewritten graph and
  Verilog (trusted Python).
* That the j-th completion of a store belongs to the loop block's j-th execution. This is Dynamatic's block semantics,
  "every op in a block fires once per execution", which bdc's per-block join and its count check rest on too.
* That a completion means the RAM has answered (bdc/mem.py, the station's z).
* Liveness: that the new token keeps up, so that the call ends at all. Research's RTL benches are the evidence.
* That the return value is unchanged. The rewrite adds forks (copies) and changes only control-only edges, so the data
  path's streams are the same. That is an argument, not a theorem here.
* Loads: `=2`'s in-place controllers also need that no load of a later execution reads what an earlier execution's
  store writes (the analysis's MC marking with no `deps` says so). Not modelled.
* For `=2`'s nests, the chain from the joined exit token to ctrlEnd (control passes block to block). That is the same
  premise as the per-block join's.
* Nothing below the token level: no gates, no delays.
-/

namespace Formal.Rewrite.StoreToken

/-- A channel at the token level. `ex k`: its k-th token (from 0) is offered; `t k`: the step at which it is
offered; `v k`: its value (a condition, a merge index, a mux select; anything on a control channel). -/
structure Ch where
  ex : Nat → Prop
  t  : Nat → Nat
  v  : Nat → Nat

/-- A four-phase channel offers its tokens one after another. -/
def Ch.Ord (c : Ch) : Prop := ∀ j k, j < k → c.ex k → c.ex j ∧ c.t j < c.t k

/-- `o` waits for `i` token by token: `o`'s k-th token is offered after `i`'s k-th (one input of a join). -/
def Waits (o i : Ch) : Prop := ∀ k, o.ex k → i.ex k ∧ i.t k < o.t k

/-- A fork output: waits for its input and carries its value. -/
def Copies (o i : Ch) : Prop := ∀ k, o.ex k → i.ex k ∧ i.t k < o.t k ∧ o.v k = i.v k

/-- The number of `i < k` with `p i`. -/
def cnt (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | k + 1 => cnt p k + (if p k then 1 else 0)

/-- `c`'s k-th token sends a steer to its `b` side (a condition is true iff it is not 0). -/
def side (c : Ch) (b : Bool) (k : Nat) : Bool := (c.v k != 0) == b

/-- One output of a steer (`cond_br`) with condition `c` and data `d`, on the side taken when the condition is `b`:
its m-th token comes from the firing that read the m-th condition with value `b`, and is offered after both inputs
of that firing. -/
def SteerOut (o : Ch) (b : Bool) (c d : Ch) : Prop :=
  ∀ m, o.ex m → ∃ k, side c b k = true ∧ cnt (side c b) k = m ∧
    c.ex k ∧ d.ex k ∧ c.t k < o.t m ∧ d.t k < o.t m

/-- `c`'s k-th token has value `p`. -/
def isP (c : Ch) (p : Nat) (k : Nat) : Bool := c.v k == p

/-- A mux with select `s`: its k-th firing reads the k-th select `p` and input `p`'s next unread token, number
`cnt (isP s p) k`. -/
def Mux (o s : Ch) (ins : Nat → Ch) : Prop :=
  ∀ k p, o.ex k → s.v k = p → s.ex k ∧ s.t k < o.t k ∧
    (ins p).ex (cnt (isP s p) k) ∧ (ins p).t (cnt (isP s p) k) < o.t k

/-- A control_merge seen at its index output: its k-th firing took input `p = index k`'s next unread token. -/
def CMerge (idx : Ch) (ins : Nat → Ch) : Prop :=
  ∀ k p, idx.ex k → idx.v k = p → (ins p).ex (cnt (isP idx p) k) ∧ (ins p).t (cnt (isP idx p) k) < idx.t k

/-! ## Counting -/

theorem cnt_congr {p q : Nat → Bool} : ∀ {k : Nat}, (∀ i, i < k → p i = q i) → cnt p k = cnt q k
  | 0, _ => rfl
  | k + 1, h => by
    simp only [cnt]
    rw [cnt_congr (fun i hi => h i (by omega)), h k (by omega)]

theorem cnt_le_add (p : Nat → Bool) (a : Nat) : ∀ d, cnt p a ≤ cnt p (a + d)
  | 0 => Nat.le_refl _
  | d + 1 => by
    have ih := cnt_le_add p a d
    show cnt p a ≤ cnt p (a + d) + (if p (a + d) then 1 else 0)
    omega

theorem cnt_mono (p : Nat → Bool) {a b : Nat} (h : a ≤ b) : cnt p a ≤ cnt p b := by
  have := cnt_le_add p a (b - a)
  rwa [show a + (b - a) = b by omega] at this

theorem cnt_lt (p : Nat → Bool) {a b : Nat} (h : a < b) (ha : p a = true) : cnt p a < cnt p b := by
  have h1 : cnt p (a + 1) = cnt p a + 1 := by simp [cnt, ha]
  have h2 := cnt_mono p (show a + 1 ≤ b by omega)
  omega

/-- The index of the m-th `p` is unique. -/
theorem nth_unique {p : Nat → Bool} {a b : Nat} (ha : p a = true) (hb : p b = true)
    (h : cnt p a = cnt p b) : a = b := by
  rcases Nat.lt_trichotomy a b with hab | hab | hab
  · have := cnt_lt p hab ha; omega
  · exact hab
  · have := cnt_lt p hab hb; omega

/-- A copy that has offered token `n` agrees with its source on every token up to `n`. -/
theorem copies_val {o i : Ch} (hc : Copies o i) (ho : o.Ord) {n : Nat} (hn : o.ex n) :
    ∀ j, j ≤ n → o.v j = i.v j := by
  intro j hj
  rcases Nat.lt_or_eq_of_le hj with h | h
  · exact (hc j (ho j n h hn).1).2.2
  · subst h; exact (hc j hn).2.2

theorem side_copy {o i : Ch} (hc : Copies o i) (ho : o.Ord) {n : Nat} (hn : o.ex n) (b : Bool) :
    ∀ j, j ≤ n → side o b j = side i b j := by
  intro j hj; simp only [side, copies_val hc ho hn j hj]

theorem isP_copy {o i : Ch} (hc : Copies o i) (ho : o.Ord) {n : Nat} (hn : o.ex n) (p : Nat) :
    ∀ j, j ≤ n → isP o p j = isP i p j := by
  intro j hj; simp only [isP, copies_val hc ho hn j hj]

/-- If the copy `o` has a b-valued token at `k` that is its m-th, then the source has its m-th b-valued token at `k`. -/
theorem nth_of_copy {o i : Ch} (hc : Copies o i) (ho : o.Ord) {k : Nat} (hk : o.ex k) (b : Bool)
    (hs : side o b k = true) : side i b k = true ∧ cnt (side i b) k = cnt (side o b) k := by
  refine ⟨?_, ?_⟩
  · rw [← side_copy hc ho hk b k (Nat.le_refl k)]; exact hs
  · exact cnt_congr (fun j hj => (side_copy hc ho hk b j (by omega)).symm)

/-! ## The ring -/

/-- The loop-carried completion token of one controller, as `_store_looptoken` builds it, with the loop block's
terminator T. `S` indexes the controller's stores. -/
structure Ring (S : Type) where
  /-- each store's completion (`<store>_stdone`) -/
  comp  : S → Ch
  /-- T's condition as Dynamatic built it (the tap's input) -/
  cond  : Ch
  /-- the tap's output 0, read by T -/
  condT : Ch
  /-- the tap's output 1, read by the ring's steer -/
  condS : Ch
  /-- T's control operand -/
  ctl   : Ch
  /-- T's exit output (`x`) -/
  x     : Ch
  /-- `join(c, completions)` -/
  cNext : Ch
  /-- the ring steer's exit output -/
  cExit : Ch
  /-- the condition value that sends T to its exit -/
  xb    : Bool

/-- The ring's premises: the ones the ordering uses. -/
structure Ring.OK {S : Type} (R : Ring S) : Prop where
  tapS  : Copies R.condS R.cond
  ordS  : R.condS.Ord
  ordC  : ∀ s, (R.comp s).Ord
  joinS : ∀ s, Waits R.cNext (R.comp s)
  steer : SteerOut R.cExit (!R.xb) R.condS R.cNext

/-- T, the loop block's own terminator, reads the tap's other output. -/
structure Ring.TermOK {S : Type} (R : Ring S) : Prop where
  tapT : Copies R.condT R.cond
  ordT : R.condT.Ord
  term : SteerOut R.x R.xb R.condT R.ctl

/-- **The ring.** The ring's m-th exit token is offered after completions 0..e of every store, where e is the m-th
exit in the loop test's stream (the last execution of the m-th run of the loop). -/
theorem exit_after {S : Type} (R : Ring S) (hR : R.OK) {m : Nat} (hm : R.cExit.ex m)
    {e : Nat} (he : side R.cond R.xb e = true) (hc : cnt (side R.cond R.xb) e = m)
    (s : S) {j : Nat} (hj : j ≤ e) : (R.comp s).ex j ∧ (R.comp s).t j < R.cExit.t m := by
  obtain ⟨k, hk1, hk2, hk3, hk4, _hk5, hk6⟩ := hR.steer m hm
  obtain ⟨hi1, hi2⟩ := nth_of_copy hR.tapS hR.ordS hk3 R.xb hk1
  have hke : k = e := nth_unique hi1 he (by omega)
  subst hke
  obtain ⟨hc1, hc2⟩ := hR.joinS s k hk4
  rcases Nat.lt_or_eq_of_le hj with h | h
  · obtain ⟨hj1, hj2⟩ := hR.ordC s j k h hc1
    exact ⟨hj1, by omega⟩
  · subst h; exact ⟨hc1, by omega⟩

/-! ## The exit side -/

/-- The exit side when the loop's exit `x` is one operand of a control_merge M with several (fill: the zero-trip path
and the loop's exit). c_fin = mux(a copy of M's index, ins'), with the ring's exit at x's position; ctrlEnd' =
join(ctrlEnd, c_fin); memEnd = join(memStart held, ctrlEnd'). -/
structure ExitM where
  /-- M's index output -/
  idx  : Ch
  /-- its tap's output 1, the mux's select -/
  idx1 : Ch
  /-- M's operands -/
  ins  : Nat → Ch
  /-- the mux's inputs -/
  zins : Nat → Ch
  /-- x's position among M's operands -/
  px   : Nat
  cFin : Ch
  ctrlEnd' : Ch
  memEnd : Ch

structure ExitM.OK {S : Type} (R : Ring S) (E : ExitM) : Prop where
  tapI : Copies E.idx1 E.idx
  ordI : E.idx1.Ord
  zx   : E.zins E.px = R.cExit
  mux  : Mux E.cFin E.idx1 E.zins
  endJ : Waits E.ctrlEnd' E.cFin
  memJ : Waits E.memEnd E.ctrlEnd'
  ordM : E.memEnd.Ord

/-- **fill's shape.** For every call k' ≤ k that left through the loop (M took x at its k'-th firing), let e be the
last execution of that run of the loop: the m-th exit in the loop test, with m the number of earlier calls that left
through the loop. Every completion 0..e of every store is offered before memEnd's k-th token. -/
theorem memEnd_after_stores {S : Type} (R : Ring S) (E : ExitM) (hR : R.OK) (hE : ExitM.OK R E)
    {k : Nat} (hk : E.memEnd.ex k) {k' : Nat} (hk' : k' ≤ k) (hx : E.idx.v k' = E.px)
    {e : Nat} (he : side R.cond R.xb e = true)
    (hc : cnt (side R.cond R.xb) e = cnt (isP E.idx E.px) k')
    (s : S) {j : Nat} (hj : j ≤ e) : (R.comp s).ex j ∧ (R.comp s).t j < E.memEnd.t k := by
  -- memEnd's k'-th token, no later than its k-th
  have hk'' : E.memEnd.ex k' ∧ E.memEnd.t k' ≤ E.memEnd.t k := by
    rcases Nat.lt_or_eq_of_le hk' with h | h
    · obtain ⟨a, b⟩ := hE.ordM k' k h hk; exact ⟨a, by omega⟩
    · subst h; exact ⟨hk, Nat.le_refl _⟩
  obtain ⟨hm1, hm2⟩ := hE.memJ k' hk''.1
  obtain ⟨hf1, hf2⟩ := hE.endJ k' hm1
  -- the mux's k'-th firing: its select copies M's index, so it reads x's position
  have hsel0 : (E.idx1).ex k' := (hE.mux k' (E.idx1.v k') hf1 rfl).1
  have hsel : E.idx1.v k' = E.px := by
    rw [copies_val hE.tapI hE.ordI hsel0 k' (Nat.le_refl _)]; exact hx
  obtain ⟨_, _, hz1, hz2⟩ := hE.mux k' E.px hf1 hsel
  rw [hE.zx] at hz1 hz2
  have hcnt : cnt (isP E.idx1 E.px) k' = cnt (isP E.idx E.px) k' :=
    cnt_congr (fun i hi => isP_copy hE.tapI hE.ordI hsel0 E.px i (by omega))
  rw [hcnt] at hz1 hz2
  obtain ⟨r1, r2⟩ := exit_after R hR hz1 he hc s hj
  exact ⟨r1, by omega⟩

/-- The exit side when the ring's exit goes straight into ctrlEnd' (the loop's exit is M's only operand, or is ctrlEnd
itself): single_loop, loop_path, if_convert. -/
structure ExitD where
  ctrlEnd' : Ch
  memEnd : Ch

structure ExitD.OK {S : Type} (R : Ring S) (E : ExitD) : Prop where
  endJ : Waits E.ctrlEnd' R.cExit
  memJ : Waits E.memEnd E.ctrlEnd'

/-- **single_loop's shape.** memEnd's k-th token is offered after completions 0..e of every store, e being the k-th
exit in the loop test (every call leaves through the loop). -/
theorem memEnd_after_stores_d {S : Type} (R : Ring S) (E : ExitD) (hR : R.OK) (hE : ExitD.OK R E)
    {k : Nat} (hk : E.memEnd.ex k) {e : Nat} (he : side R.cond R.xb e = true)
    (hc : cnt (side R.cond R.xb) e = k) (s : S) {j : Nat} (hj : j ≤ e) :
    (R.comp s).ex j ∧ (R.comp s).t j < E.memEnd.t k := by
  obtain ⟨h1, h2⟩ := hE.memJ k hk
  obtain ⟨h3, h4⟩ := hE.endJ k h1
  obtain ⟨r1, r2⟩ := exit_after R hR h3 he hc s hj
  exact ⟨r1, by omega⟩

/-- **=2's nests.** The loop's exit token is replaced by `join(x, c_exit)` at its reader. That join's m-th token is
offered after completions 0..e of every store, e being the m-th exit. -/
theorem exitjoin_after_stores {S : Type} (R : Ring S) (hR : R.OK) (xj : Ch) (hj0 : Waits xj R.cExit)
    {m : Nat} (hm : xj.ex m) {e : Nat} (he : side R.cond R.xb e = true)
    (hc : cnt (side R.cond R.xb) e = m) (s : S) {j : Nat} (hj : j ≤ e) :
    (R.comp s).ex j ∧ (R.comp s).t j < xj.t m := by
  obtain ⟨h1, h2⟩ := hj0 m hm
  obtain ⟨r1, r2⟩ := exit_after R hR h1 he hc s hj
  exact ⟨r1, by omega⟩

/-- **What the per-block join gave** (the lowering without the knob): T's control operand is
`join(ctl, the execution's completions)`, so T's m-th exit token is offered after completions 0..e. This is the same
conclusion `exitjoin_after_stores` gives the knob's joined exit token. In a nest, therefore, the reader of the inner
loop's exit gets the guarantee it had before, and whatever the per-block join's correctness argument derived from it
downstream (ctrlEnd after the control has passed every block) carries over unchanged. -/
theorem orig_exit_after {S : Type} (comp : S → Ch) (cond ctlJ x : Ch) (xb : Bool)
    (hord : ∀ s, (comp s).Ord) (hj : ∀ s, Waits ctlJ (comp s)) (hT : SteerOut x xb cond ctlJ)
    {m : Nat} (hm : x.ex m) {e : Nat} (he : side cond xb e = true) (hc : cnt (side cond xb) e = m)
    (s : S) {j : Nat} (hjle : j ≤ e) : (comp s).ex j ∧ (comp s).t j < x.t m := by
  obtain ⟨k, hk1, hk2, _, hk4, _, hk6⟩ := hT m hm
  have hke : k = e := nth_unique hk1 he (by omega)
  subst hke
  obtain ⟨hc1, hc2⟩ := hj s k hk4
  rcases Nat.lt_or_eq_of_le hjle with h | h
  · obtain ⟨hj1, hj2⟩ := hord s j k h hc1
    exact ⟨hj1, by omega⟩
  · subst h; exact ⟨hc1, by omega⟩

/-- Anything that waits for memEnd (bdc's `end`, which joins out0 with memEnd for a function with a store) inherits
the order. -/
theorem out_after_stores {S : Type} (R : Ring S) (E : ExitM) (hR : R.OK) (hE : ExitM.OK R E)
    (out : Ch) (hout : Waits out E.memEnd)
    {k : Nat} (hk : out.ex k) {k' : Nat} (hk' : k' ≤ k) (hx : E.idx.v k' = E.px)
    {e : Nat} (he : side R.cond R.xb e = true)
    (hc : cnt (side R.cond R.xb) e = cnt (isP E.idx E.px) k')
    (s : S) {j : Nat} (hj : j ≤ e) : (R.comp s).ex j ∧ (R.comp s).t j < out.t k := by
  obtain ⟨h1, h2⟩ := hout k hk
  obtain ⟨r1, r2⟩ := memEnd_after_stores R E hR hE h1 hk' hx he hc s hj
  exact ⟨r1, by omega⟩

/-- **Which e.** M's k'-th firing (index = x's position) took x's m-th token, with m = the number of earlier calls that
left through the loop. T offered that token at its firing e, the m-th exit of the loop test, i.e. the e of
`memEnd_after_stores`. So e is the execution whose exit ended call k''s loop. -/
theorem merge_took_T_exit {S : Type} (R : Ring S) (E : ExitM) (hT : R.TermOK) (hM : CMerge E.idx E.ins)
    (hxin : E.ins E.px = R.x) {k' : Nat} (hk' : E.idx.ex k') (hx : E.idx.v k' = E.px) :
    ∃ e, side R.cond R.xb e = true ∧ cnt (side R.cond R.xb) e = cnt (isP E.idx E.px) k' ∧
      R.ctl.ex e ∧ R.ctl.t e < R.x.t (cnt (isP E.idx E.px) k') ∧
      R.x.t (cnt (isP E.idx E.px) k') < E.idx.t k' := by
  obtain ⟨h1, h2⟩ := hM k' E.px hk' hx
  rw [hxin] at h1 h2
  obtain ⟨e, he1, he2, he3, he4, _, he6⟩ := hT.term _ h1
  obtain ⟨hi1, hi2⟩ := nth_of_copy hT.tapT hT.ordT he3 R.xb he1
  exact ⟨e, hi1, by omega, he4, he6, h2⟩

/-! ## Property 1, the array: which order the knob gives up

The per-block join put every store of execution j before every operation of execution j + 1 that waits for the loop
merge, its stores included. The knob keeps only what one store station gives: its own writes land one after another.
For a controller with ONE store, that is all the final array depends on. With two stores that can write the same
address in different executions, it is not. -/

/-- The writes of a store-only controller: store `p`'s j-th write (execution j) goes to address `ad p j` and lands at
step `τ p j`. -/
structure Writes (P : Type) where
  ad : P → Nat → Nat
  τ  : P → Nat → Nat

/-- Write (p, j) is what the array holds at its address after the first n executions: no write to that address
lands later. -/
def Writes.Survives {P : Type} (W : Writes P) (n : Nat) (p : P) (j : Nat) : Prop :=
  j < n ∧ ∀ p' j', j' < n → W.ad p' j' = W.ad p j → W.τ p' j' ≤ W.τ p j

/-- Program order's survivor: the last execution that writes the address. -/
def Writes.Last {P : Type} (W : Writes P) (n : Nat) (p : P) (j : Nat) : Prop :=
  j < n ∧ ∀ p' j', j' < n → W.ad p' j' = W.ad p j → j' ≤ j

/-- The per-block join's order: every write of an execution lands before every write of a later one. -/
def Writes.BlockOrder {P : Type} (W : Writes P) : Prop := ∀ p p' j j', j < j' → W.τ p j < W.τ p' j'

/-- What the knob keeps: each store's own writes land in order (bdc/mem.py: a station serves one request at a time). -/
def Writes.PortOrder {P : Type} (W : Writes P) : Prop := ∀ p j j', j < j' → W.τ p j < W.τ p j'

/-- With the per-block join, and no two stores writing one address in one execution, the array is program order's. -/
theorem block_order_last {P : Type} (W : Writes P) (hB : W.BlockOrder)
    (hx : ∀ p p' j, W.ad p j = W.ad p' j → p = p') (n : Nat) (p : P) (j : Nat) :
    W.Survives n p j ↔ W.Last n p j := by
  constructor
  · rintro ⟨hj, h⟩
    refine ⟨hj, fun p' j' hj' ha => ?_⟩
    have := h p' j' hj' ha
    rcases Nat.lt_or_ge j j' with hlt | hge
    · have := hB p p' j j' hlt; omega
    · exact hge
  · rintro ⟨hj, h⟩
    refine ⟨hj, fun p' j' hj' ha => ?_⟩
    have hle := h p' j' hj' ha
    rcases Nat.lt_or_eq_of_le hle with hlt | heq
    · exact Nat.le_of_lt (hB p' p j' j hlt)
    · subst heq; rw [hx p' p j' ha]; exact Nat.le_refl _

/-- **The knob, when no address is written by two different stores** (in particular: ONE store on the controller, as
in fill, single_loop, loop_path, if_convert): the array is program order's, as before. -/
theorem port_order_last {P : Type} (W : Writes P) (hP : W.PortOrder)
    (hx : ∀ p p' j j', W.ad p j = W.ad p' j' → p = p') (n : Nat) (p : P) (j : Nat) :
    W.Survives n p j ↔ W.Last n p j := by
  constructor
  · rintro ⟨hj, h⟩
    refine ⟨hj, fun p' j' hj' ha => ?_⟩
    have hpp := hx p' p j' j ha
    subst hpp
    have := h p' j' hj' ha
    rcases Nat.lt_or_ge j j' with hlt | hge
    · have := hP p' j j' hlt; omega
    · exact hge
  · rintro ⟨hj, h⟩
    refine ⟨hj, fun p' j' hj' ha => ?_⟩
    have hpp := hx p' p j' j ha
    subst hpp
    rcases Nat.lt_or_eq_of_le (h p' j' hj' ha) with hlt | heq
    · exact Nat.le_of_lt (hP p' j' j hlt)
    · subst heq; exact Nat.le_refl _

theorem one_store_last (W : Writes Unit) (hP : W.PortOrder) (n j : Nat) :
    W.Survives n () j ↔ W.Last n () j :=
  port_order_last W hP (fun _ _ _ _ _ => rfl) n () j

/-- **Counterexample: two stores, one address, different executions.** Store `true` writes address 0 in execution 1,
store `false` in execution 0; no address is written twice within an execution. Each store's writes land in order,
which is all the knob keeps. Program order's last write (true, 1) is overwritten by the earlier execution's write,
which lands later (step 7 against 5). The per-block join would have forbidden this landing order. -/
def wCe : Writes Bool :=
  ⟨fun p j => if p then (if j = 0 then 1 else 0) else (if j = 0 then 0 else 2),
   fun p j => if p then 4 * j + 1 else 4 * j + 7⟩

theorem two_stores_reorder :
    wCe.PortOrder ∧ (∀ p p' j, wCe.ad p j = wCe.ad p' j → p = p') ∧ wCe.Last 2 true 1 ∧
    ¬ wCe.Survives 2 true 1 ∧ ¬ wCe.BlockOrder := by
  refine ⟨?_, ?_, ⟨by decide, ?_⟩, ?_, ?_⟩
  · intro p j j' h
    cases p <;> simp [wCe] <;> omega
  · intro p p' j h
    cases p <;> cases p' <;> simp [wCe] at h ⊢ <;> split at h <;> omega
  · intro p' j' hj' ha
    omega
  · rintro ⟨_, h⟩
    have := h false 0 (by decide) (by decide)
    revert this; decide
  · intro h
    have := h false true 0 1 (by decide)
    revert this; decide

/-! ## Negative controls: each piece of the construction is needed

One call; the loop runs two executions (the test continues at execution 0 and exits at 1); one store, completing at
steps 3 and 13. Each control keeps every other premise and breaks one, and the store's second completion (j = 1 ≤ e =
1) then lands after memEnd. -/

/-- The loop test: continue (1), then exit (0). The exit is the false side. -/
def tCond : Ch := ⟨fun k => k < 2, fun k => 10 * k + 1, fun k => if k = 0 then 1 else 0⟩
def tCondS : Ch := ⟨fun k => k < 2, fun k => 10 * k + 2, fun k => if k = 0 then 1 else 0⟩
def tComp : Ch := ⟨fun k => k < 2, fun k => 10 * k + 3, fun _ => 0⟩
def tNext : Ch := ⟨fun k => k < 2, fun k => 10 * k + 4, fun _ => 0⟩
def tOne (s : Nat) : Ch := ⟨fun k => k < 1, fun _ => s, fun _ => 0⟩
def tExit : Ch := tOne 15

def tRing (comp condS cExit : Ch) : Ring Unit :=
  { comp := fun _ => comp, cond := tCond, condT := tCondS, condS := condS, ctl := tNext, x := tExit,
    cNext := tNext, cExit := cExit, xb := false }

/-- The base trace: the loop's exit leaves the ring at step 15; ctrlEnd' at 16, memEnd at 17. -/
def RBase : Ring Unit := tRing tComp tCondS tExit
def EBase : ExitD := ⟨tOne 16, tOne 17⟩
/-- Control 1: the store's second completion lands at step 30. -/
def cLate : Ch := ⟨fun k => k < 2, fun k => if k = 0 then 3 else 30, fun _ => 0⟩
def RNoJoin : Ring Unit := tRing cLate tCondS tExit
/-- Control 2: the ring's steer reads a test that exits at once; the ring leaves at step 5. -/
def cOther : Ch := ⟨fun k => k < 1, fun _ => 2, fun _ => 0⟩
def ROther : Ring Unit := tRing tComp cOther (tOne 5)
def EOther : ExitD := ⟨tOne 6, tOne 7⟩
/-- Control 3: ctrlEnd' at step 1, memEnd at 2. -/
def ENoRing : ExitD := ⟨tOne 1, tOne 2⟩

/-- Unfold the concrete traces. -/
macro "tsimp" : tactic =>
  `(tactic| simp [RBase, EBase, RNoJoin, cLate, ROther, cOther, EOther, ENoRing, tRing, tCond, tCondS, tComp, tNext,
    tExit, tOne])

theorem ord_lt (n : Nat) (f : Nat → Nat) (hf : ∀ a b, a < b → f a < f b) (v : Nat → Nat) :
    Ch.Ord ⟨fun k => k < n, f, v⟩ := by
  intro j k hjk hk; exact ⟨show j < n from Nat.lt_trans hjk hk, hf j k hjk⟩

theorem ord_one (s : Nat) : (tOne s).Ord := by
  intro j k hjk hk; exact absurd (show k < 1 from hk) (by omega)

/-- The full premises hold on the base trace, and memEnd (step 17) comes after both completions. -/
theorem ok_trace : RBase.OK ∧ ExitD.OK RBase EBase := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro k hk; exact ⟨hk, show 10 * k + 1 < 10 * k + 2 by omega, rfl⟩
  · exact ord_lt 2 _ (fun a b h => by omega) _
  · intro _; exact ord_lt 2 _ (fun a b h => by omega) _
  · intro _ k hk; exact ⟨hk, show 10 * k + 3 < 10 * k + 4 by omega⟩
  · intro m hm
    have : m = 0 := by simp [RBase, tRing, tExit, tOne] at hm; omega
    subst this
    exact ⟨1, by decide, by decide, by tsimp, by tsimp, by tsimp, by tsimp⟩
  · intro k hk
    have : k = 0 := by simp [EBase, tOne] at hk; omega
    subst this; exact ⟨by tsimp, by tsimp⟩
  · intro k hk
    have : k = 0 := by simp [EBase, tOne] at hk; omega
    subst this; exact ⟨by tsimp, by tsimp⟩

theorem base_e : side RBase.cond RBase.xb 1 = true ∧ cnt (side RBase.cond RBase.xb) 1 = 0 := by
  constructor <;> decide

/-- **Control 1, the completion left out of the ring's join** (research's `BDC_STORE_NOJOIN`). The store's second
completion lands at step 30. Every other premise holds, and memEnd (step 17) comes before it. -/
theorem ctl_nojoin :
    Copies RNoJoin.condS RNoJoin.cond ∧ RNoJoin.condS.Ord ∧ (∀ s, (RNoJoin.comp s).Ord) ∧
    SteerOut RNoJoin.cExit RNoJoin.xb RNoJoin.condS RNoJoin.cNext ∧ ExitD.OK RNoJoin EBase ∧
    EBase.memEnd.ex 0 ∧ side RNoJoin.cond RNoJoin.xb 1 = true ∧ cnt (side RNoJoin.cond RNoJoin.xb) 1 = 0 ∧
    ¬ (∀ s, Waits RNoJoin.cNext (RNoJoin.comp s)) ∧ ¬ ((RNoJoin.comp ()).t 1 < EBase.memEnd.t 0) := by
  obtain ⟨⟨h1, h2, _, _, h5⟩, h6⟩ := ok_trace
  refine ⟨h1, h2, ?_, h5, ⟨h6.1, h6.2⟩, by tsimp, by decide, by decide, ?_, by tsimp⟩
  · intro _ j k hjk hk
    have hk' : k < 2 := hk
    have : k = 1 := by omega
    subst this
    have : j = 0 := by omega
    subst this
    exact ⟨by tsimp, by tsimp⟩
  · intro h; have := (h () 1 (by tsimp)).2; revert this; tsimp

/-- **Control 2, the ring's steer reading a test other than T's** (here: exit at once). The ring leaves after the
first execution, and memEnd (step 7) comes before the second completion (step 13). -/
theorem ctl_steer_other_test :
    ROther.condS.Ord ∧ (∀ s, (ROther.comp s).Ord) ∧ (∀ s, Waits ROther.cNext (ROther.comp s)) ∧
    SteerOut ROther.cExit ROther.xb ROther.condS ROther.cNext ∧ ExitD.OK ROther EOther ∧ EOther.memEnd.ex 0 ∧
    side ROther.cond ROther.xb 1 = true ∧ cnt (side ROther.cond ROther.xb) 1 = 0 ∧
    ¬ Copies ROther.condS ROther.cond ∧ ¬ ((ROther.comp ()).t 1 < EOther.memEnd.t 0) := by
  obtain ⟨⟨_, _, h3, h4, _⟩, _⟩ := ok_trace
  refine ⟨?_, h3, h4, ?_, ⟨?_, ?_⟩, by tsimp, by decide, by decide, ?_, by tsimp⟩
  · intro j k hjk hk; exact absurd (show k < 1 from hk) (by omega)
  · intro m hm
    have : m = 0 := by simp [ROther, tRing, tOne] at hm; omega
    subst this
    exact ⟨0, by decide, by decide, by tsimp, by tsimp, by tsimp, by tsimp⟩
  · intro k hk
    have : k = 0 := by simp [EOther, tOne] at hk; omega
    subst this; exact ⟨by tsimp, by tsimp⟩
  · intro k hk
    have : k = 0 := by simp [EOther, tOne] at hk; omega
    subst this; exact ⟨by tsimp, by tsimp⟩
  · intro h; have := (h 0 (by tsimp)).2.2; revert this; decide

/-- **Control 3, ctrlEnd not waiting for the ring.** ctrlEnd' at step 1, memEnd at step 2: before both completions. -/
theorem ctl_end_no_ring :
    RBase.OK ∧ Waits ENoRing.memEnd ENoRing.ctrlEnd' ∧ ENoRing.memEnd.ex 0 ∧ side RBase.cond RBase.xb 1 = true ∧
    cnt (side RBase.cond RBase.xb) 1 = 0 ∧ ¬ Waits ENoRing.ctrlEnd' RBase.cExit ∧
    ¬ ((RBase.comp ()).t 0 < ENoRing.memEnd.t 0) := by
  refine ⟨ok_trace.1, ?_, by tsimp, by decide, by decide, ?_, by tsimp⟩
  · intro k hk
    have : k = 0 := by simp [ENoRing, tOne] at hk; omega
    subst this; exact ⟨by tsimp, by tsimp⟩
  · intro h; have := (h 0 (by tsimp)).2; revert this; tsimp

/-! ## Non-vacuity on fill's shape

Two calls. Call 0 runs the loop twice: its exit is M's input 1 (x), taken at M's firing 0. Call 1 takes the zero-trip
path, M's input 0, at firing 1. All premises of `memEnd_after_stores` hold, and memEnd's second token (call 1, step 40)
is after both of call 0's completions. -/

def fIdx : Ch := ⟨fun k => k < 2, fun k => 20 * k + 16, fun k => if k = 0 then 1 else 0⟩
def fIdx1 : Ch := ⟨fun k => k < 2, fun k => 20 * k + 17, fun k => if k = 0 then 1 else 0⟩
def fZins (p : Nat) : Ch := if p = 1 then tExit else tOne 25
def fFin : Ch := ⟨fun k => k < 2, fun k => 20 * k + 18, fun _ => 0⟩
def fEnd' : Ch := ⟨fun k => k < 2, fun k => 20 * k + 19, fun _ => 0⟩
def fMem : Ch := ⟨fun k => k < 2, fun k => 20 * k + 20, fun _ => 0⟩
def fE : ExitM := ⟨fIdx, fIdx1, fZins, fZins, 1, fFin, fEnd', fMem⟩

theorem nonvacuous_fill :
    RBase.OK ∧ ExitM.OK RBase fE ∧ fE.memEnd.ex 1 ∧ fE.idx.v 0 = fE.px ∧
    side RBase.cond RBase.xb 1 = true ∧ cnt (side RBase.cond RBase.xb) 1 = cnt (isP fE.idx fE.px) 0 := by
  refine ⟨ok_trace.1, ⟨?_, ?_, rfl, ?_, ?_, ?_, ?_⟩, by simp [fE, fMem], rfl, by decide, by decide⟩
  · intro k hk; exact ⟨hk, show 20 * k + 16 < 20 * k + 17 by omega, rfl⟩
  · exact ord_lt 2 _ (fun a b h => by omega) _
  · intro k p hk hp
    have hk2 : k < 2 := hk
    rcases (show k = 0 ∨ k = 1 by omega) with h | h
    · subst h
      have : p = 1 := by rw [← hp]; rfl
      subst this
      refine ⟨by simp [fE, fIdx1], by simp [fE, fIdx1, fFin], ?_, ?_⟩
      · show (fZins 1).ex (cnt (isP fIdx1 1) 0); simp [fZins, tExit, tOne, cnt]
      · show (fZins 1).t (cnt (isP fIdx1 1) 0) < fFin.t 0; simp [fZins, tExit, tOne, cnt, fFin]
    · subst h
      have : p = 0 := by rw [← hp]; rfl
      subst this
      refine ⟨by simp [fE, fIdx1], by simp [fE, fIdx1, fFin], ?_, ?_⟩
      · show (fZins 0).ex (cnt (isP fIdx1 0) 1); simp [fZins, tOne, cnt, isP, fIdx1]
      · show (fZins 0).t (cnt (isP fIdx1 0) 1) < fFin.t 1; simp [fZins, tOne, cnt, isP, fIdx1, fFin]
  · intro k hk; exact ⟨hk, show 20 * k + 18 < 20 * k + 19 by omega⟩
  · intro k hk; exact ⟨hk, show 20 * k + 19 < 20 * k + 20 by omega⟩
  · exact ord_lt 2 _ (fun a b h => by omega) _

/-- The ordering at that trace, read off the theorem (not computed): call 0's second completion precedes memEnd's
token for call 1. -/
example : tComp.t 1 < fMem.t 1 := by
  obtain ⟨hR, hE, hk, hx, he, hc⟩ := nonvacuous_fill
  exact (memEnd_after_stores RBase fE hR hE hk (Nat.zero_le 1) hx he hc () (Nat.le_refl 1)).2

end Formal.Rewrite.StoreToken
