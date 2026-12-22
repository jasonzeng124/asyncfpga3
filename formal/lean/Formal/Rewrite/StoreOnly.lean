import Formal.Rewrite.StoreToken

/-!
# Formal.Rewrite.StoreOnly — a store-only controller's one store with operand links (research/data/storeonly,
bdc/emit.py `so_link`; shard A, 2026-12-22, research's on-call ask of 13:41 UTC)

**Problem, plainly.** A memory controller whose only kernel accessor is ONE store S (plus the bench's host slot) used
to take S's address and data straight from their producers. The station acknowledges its operands only at its own
port-quiet, so the loop's index fork waited for every store's whole RAM access. Research's patch puts a bd_pipe link
of `max(2, BDC_STORE_OPLINK)` stages on S's address channel and on its data channel. Nothing else changes: the
station, its completion `z = done` and the completion's whole path to memEnd (the BDC_STORE_LOOPTOKEN ring) are the
same text. Research asks:
1. ORDER: does the station still perform the writes in program order, paired (address k with data k), so that the
   array is the sequential one, for links of any depth?
2. THE END: is memEnd still after every write of the call, with nothing pending in the links or the station?
3. THE HOST: at that point, is the station's port claim down, and can no kernel request reach the port before the
   next call?
4. LIVENESS: can the links create a deadlock with the ring's FIFO taps?

**Proved here** (token level; every premise is a named field below):
* `link_follows`: a link of any depth n (n bd_pipe stages, each a `Copies`: its k-th token is its input's k-th, later,
  same value) hands on the k-th token of its input, unchanged, no earlier. `copies_link`: a fork output followed by
  such a link is still a copy, so the ring's FIFO taps meet A70's premise `tapS`.
* `writes_paired` / `writes_in_order`: the station's j-th write goes to the address producer's j-th value with the
  data producer's j-th value, for any depths of the two links (they need not be equal), and the writes land in
  index order. `array_program_order`: the word left at every address is the program's last write to it, with that
  write's data (one store: no other writer). [Q1]
* `end_after_writes` (single_loop, loop_path, if_convert: A70's direct exit shape) / `exitjoin_after_writes`
  (nested_loop: the inner exit's join): memEnd's k-th token (the joined exit token's m-th) comes after every write
  0..e has LANDED (the RAM answered), e the k-th (m-th) exit in the loop test. This is A70's `memEnd_after_stores_d`
  / `exitjoin_after_stores` (unchanged ring, unchanged premises) composed with the station's completion and the
  completion's FIFO link. [Q2]
* `pending_none`: at a step τ after writes 0..e have landed, with every later execution's operands offered after τ
  (the next call has not started), the operand tokens that have ENTERED the links by τ are exactly the writes that
  have LANDED by τ (research's monitor, as a theorem), for the address and for the data, and the station's claim is
  down at τ. `memEnd_nothing_pending` is it at τ = memEnd. [Q2, Q3]
* `host_window`: every kernel claim interval [join, answer] of the station lies before a host window that opens
  after memEnd and closes before the next call's first operand. [Q3]
* Liveness [Q4], for a marked-graph abstraction with FIFO capacities (`MG`): `fire_valid` (an enabled node may fire),
  `progress` (a graph whose initially-empty places are ranked upward and whose initially-full places are ranked
  downward — i.e. every directed cycle, capacity places included, carries a token — always has an enabled node that
  has fired fewer than N times, until every node has fired N times) and `stuck_done`. Then the store-only shape
  `soG`: the loop, the address and data links, the station, the completion link, the select and condition taps and
  the ring (mux, join, steer, back link holding the entry token), with ANY lengths of all six chains and ANY
  capacities >= 1: `so_ranked`, `so_init_valid`, `so_live` — every maximal run fires every node N times, so all N
  writes land and the ring passes N times and leaves.

**Negative controls** (each drops one premise and gets the failure research's mutants show):
* `ctl_end_nojoin` (research's `mut_end`): the ring's join does not wait for the completion. Every other premise
  holds, and at memEnd an address has entered that has not landed, and the station still claims the port.
* `ctl_order_unpaired` (research's `mut_order`): the station's address is not the link's output. Every other station
  premise holds, and the word the program writes at address 0 is never written.
* `ctl_cycle_no_token`: a completion fed back to its own producer with no token: stuck at once.
* `ctl_zero_cap`: a link that holds nothing: stuck at once.
* `nonvacuous_end`: a two-execution trace meeting every premise of `memEnd_nothing_pending`.

**What this does not show:**
* That bdc's cells behave as the premises say: `Station.OK` is bdc/mem.py's store station (a C-element over the
  operand requests, one `hold` acknowledging both, `done` after `p_ack`, `p_req = joined & ~done`); `Copies` is a
  bd_pipe stage; the ring's premises are A70's (checked on bdc's graph by formal/tools-A/storetoken/ptcheck.py).
* That the producers' j-th tokens are execution j's values (Dynamatic's block semantics and Kahn determinacy; since
  nothing in the kernel reads the array, those values do not depend on when the store happens).
* The premise `later` (the next call's operands come after this call's memEnd): the bench starts call k+1 after its
  completion join, which waits for memEnd, and execution j of call k+1 descends from that start token.
* The marked-graph abstraction itself: each node fires once per trip (the store is in the loop's single block; the
  taps and the ring's nodes fire once per trip), the loop's own control makes trip k+1 whenever its outputs have room
  (it waits for nothing of the store's: the completions are off its control), a fork is one transition. The nest
  (nested_loop) is this shape once per outer trip; the outer control then waits for the ring's exit (`slt_exit`), a
  cycle that carries the outer loop's token. Not modelled in Lean.
* The RAM's own return to zero after the last write (`p_ack` falling after `p_req`) against the host's first request:
  a timing race on the completion path, which the patch does not change. Nothing below the token level.
-/

namespace Formal.Rewrite.StoreOnly

open Formal.Rewrite.StoreToken

/-! ## 1. Links of any depth -/

/-- `o` hands on `i` token by token: same index, no earlier, same value. -/
def Follows (o i : Ch) : Prop := ∀ k, o.ex k → i.ex k ∧ i.t k ≤ o.t k ∧ o.v k = i.v k

/-- A link of `n` bd_pipe stages from `i` to `o` (n = 0: the producer drives the pin itself). -/
def Link : Nat → Ch → Ch → Prop
  | 0, o, i => Follows o i
  | n + 1, o, i => ∃ m, Copies o m ∧ Link n m i

theorem link_follows : ∀ (n : Nat) (o i : Ch), Link n o i → Follows o i
  | 0, _, _, h => h
  | n + 1, o, i, ⟨m, hom, hmi⟩ => by
    intro k hk
    obtain ⟨h1, h2, h3⟩ := hom k hk
    obtain ⟨h4, h5, h6⟩ := link_follows n m i hmi k h1
    exact ⟨h4, by omega, by rw [h3, h6]⟩

/-- A fork output followed by a link of any depth is still a copy of the fork's input: so the BDC_STORE_LOOPTOKEN_FIFO
taps (the ring steer's condition through a fork and a 3-stage bd_pipe) meet A70's `Ring.OK.tapS`. -/
theorem copies_link (n : Nat) (o m i : Ch) (hl : Link n o m) (hc : Copies m i) : Copies o i := by
  intro k hk
  obtain ⟨h1, h2, h3⟩ := link_follows n o m hl k hk
  obtain ⟨h4, h5, h6⟩ := hc k h1
  exact ⟨h4, by omega, by rw [h3, h6]⟩

/-! ## 2. The store station -/

/-- One store station (bdc/mem.py `bdc_store_*`). Access k: `tj k`, the step its operands are joined and its claim
`p_req` rises; `tw k`, the step the RAM answers (`p_ack`): the word has been written, `done` rises and the claim drops;
it writes word `wa k` with `wd k`. `a`, `d`: the operand channels at the station's pins; `z`: its completion. -/
structure Station where
  a   : Ch
  d   : Ch
  z   : Ch
  acc : Nat → Prop
  tj  : Nat → Nat
  tw  : Nat → Nat
  wa  : Nat → Nat
  wd  : Nat → Nat

/-- What the station keeps (bdc/mem.py). -/
structure Station.OK (S : Station) : Prop where
  /-- access k joins the k-th token of each operand (a C-element over both requests, both acknowledged by one `hold`,
  so each access consumes exactly one token of each) and writes their values -/
  join  : ∀ k, S.acc k → S.a.ex k ∧ S.d.ex k ∧ S.a.t k ≤ S.tj k ∧ S.d.t k ≤ S.tj k ∧
            S.wa k = S.a.v k ∧ S.wd k = S.d.v k
  /-- the claim is up before the RAM answers -/
  claim : ∀ k, S.acc k → S.tj k < S.tw k
  /-- one access at a time: access k + 1 joins only after access k's answer (`hold` waits for `p_ack` low) -/
  seq   : ∀ k, S.acc (k + 1) → S.acc k ∧ S.tw k < S.tj (k + 1)
  /-- the completion `z_req = done` rises after the RAM's answer -/
  comp  : ∀ k, S.z.ex k → S.acc k ∧ S.tw k ≤ S.z.t k

theorem acc_down (S : Station) (hS : S.OK) : ∀ {j k : Nat}, j ≤ k → S.acc k → S.acc j := by
  intro j k hjk hk
  induction k with
  | zero => have : j = 0 := by omega
            subst this; exact hk
  | succ k ih =>
    rcases Nat.lt_or_eq_of_le hjk with h | h
    · exact ih (by omega) (hS.seq k hk).1
    · subst h; exact hk

/-- **The writes land in index order.** -/
theorem writes_in_order (S : Station) (hS : S.OK) : ∀ {j k : Nat}, j < k → S.acc k → S.acc j ∧ S.tw j < S.tw k := by
  intro j k hjk hk
  induction k with
  | zero => omega
  | succ k ih =>
    obtain ⟨hk1, hk2⟩ := hS.seq k hk
    have hc := hS.claim (k + 1) hk
    rcases Nat.lt_or_eq_of_le (show j ≤ k by omega) with h | h
    · obtain ⟨a, b⟩ := ih h hk1; exact ⟨a, by omega⟩
    · subst h; exact ⟨hk1, by omega⟩

/-- **The writes are paired.** With the producers' address and data channels `pa`, `pd` reaching the station through
links of any depths `na`, `nd`, the station's j-th write goes to `pa`'s j-th value with `pd`'s j-th value. -/
theorem writes_paired (S : Station) (hS : S.OK) (pa pd : Ch) (na nd : Nat) (ha : Link na S.a pa)
    (hd : Link nd S.d pd) {j : Nat} (hj : S.acc j) :
    S.wa j = pa.v j ∧ S.wd j = pd.v j ∧ pa.ex j ∧ pd.ex j ∧ pa.t j ≤ S.tj j ∧ pd.t j ≤ S.tj j := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hS.join j hj
  obtain ⟨a1, a2, a3⟩ := link_follows na S.a pa ha j h1
  obtain ⟨d1, d2, d3⟩ := link_follows nd S.d pd hd j h2
  exact ⟨by rw [h5, a3], by rw [h6, d3], a1, d1, by omega, by omega⟩

/-- Write j is what the RAM holds at its address once writes 0..n-1 have landed: none of them to that address lands
later. -/
def Survives (S : Station) (n j : Nat) : Prop :=
  j < n ∧ ∀ j', j' < n → S.wa j' = S.wa j → S.tw j' ≤ S.tw j

/-- Program order's survivor: the last of executions 0..n-1 that writes that address. -/
def Last (S : Station) (n j : Nat) : Prop :=
  j < n ∧ ∀ j', j' < n → S.wa j' = S.wa j → j' ≤ j

/-- **The array is program order's.** After writes 0..n-1, the word left at each address is the program's last write
to it, and (`writes_paired`) that write carries the data producer's value of that execution. -/
theorem array_program_order (S : Station) (hS : S.OK) {n : Nat} (hn : ∀ j, j < n → S.acc j) (j : Nat) :
    Survives S n j ↔ Last S n j := by
  constructor
  · rintro ⟨hj, h⟩
    refine ⟨hj, fun j' hj' ha => ?_⟩
    have := h j' hj' ha
    rcases Nat.lt_or_ge j j' with hlt | hge
    · have := (writes_in_order S hS hlt (hn j' hj')).2; omega
    · exact hge
  · rintro ⟨hj, h⟩
    refine ⟨hj, fun j' hj' ha => ?_⟩
    rcases Nat.lt_or_eq_of_le (h j' hj' ha) with hlt | heq
    · exact Nat.le_of_lt (writes_in_order S hS hlt (hn j hj)).2
    · subst heq; exact Nat.le_refl _

/-! ## 3. The end -/

/-- **memEnd after every write landed** (single_loop, loop_path, if_convert: the ring's exit goes straight into
ctrlEnd'). The ring reads the completion through a link of any depth `nz` (BDC_STORE_LOOPTOKEN_FIFO). -/
theorem end_after_writes (R : Ring Unit) (E : ExitD) (hR : R.OK) (hE : ExitD.OK R E) (S : Station) (hS : S.OK)
    (nz : Nat) (hz : Link nz (R.comp ()) S.z) {k e : Nat} (hk : E.memEnd.ex k)
    (he : side R.cond R.xb e = true) (hc : cnt (side R.cond R.xb) e = k) {j : Nat} (hj : j ≤ e) :
    S.acc j ∧ S.tw j < E.memEnd.t k := by
  obtain ⟨c1, c2⟩ := memEnd_after_stores_d R E hR hE hk he hc () hj
  obtain ⟨z1, z2, _⟩ := link_follows nz (R.comp ()) S.z hz j c1
  obtain ⟨s1, s2⟩ := hS.comp j z1
  exact ⟨s1, by omega⟩

/-- **The nest's joined exit token after every write landed** (nested_loop: the inner exit is replaced by
`join(x, ring exit)` at its reader, `slt_exit`). -/
theorem exitjoin_after_writes (R : Ring Unit) (hR : R.OK) (xj : Ch) (hj0 : Waits xj R.cExit) (S : Station)
    (hS : S.OK) (nz : Nat) (hz : Link nz (R.comp ()) S.z) {m e : Nat} (hm : xj.ex m)
    (he : side R.cond R.xb e = true) (hc : cnt (side R.cond R.xb) e = m) {j : Nat} (hj : j ≤ e) :
    S.acc j ∧ S.tw j < xj.t m := by
  obtain ⟨c1, c2⟩ := exitjoin_after_stores R hR xj hj0 hm he hc () hj
  obtain ⟨z1, z2, _⟩ := link_follows nz (R.comp ()) S.z hz j c1
  obtain ⟨s1, s2⟩ := hS.comp j z1
  exact ⟨s1, by omega⟩

/-- **Nothing pending.** At a step τ by which writes 0..e have landed, and before any later execution's operands are
offered (the next call has not started): the operand tokens that have entered the links by τ are exactly the writes
that have landed by τ, for the address and for the data; and the station's claim is down at τ (every access has
answered before τ or joins after it). -/
theorem pending_none (S : Station) (hS : S.OK) (pa pd : Ch) (na nd : Nat) (ha : Link na S.a pa)
    (hd : Link nd S.d pd) (τ e : Nat) (hall : ∀ j, j ≤ e → S.acc j ∧ S.tw j < τ)
    (later : ∀ j, e < j → (pa.ex j → τ < pa.t j) ∧ (pd.ex j → τ < pd.t j)) :
    (∀ j, (pa.ex j ∧ pa.t j ≤ τ) ↔ (S.acc j ∧ S.tw j ≤ τ)) ∧
    (∀ j, (pd.ex j ∧ pd.t j ≤ τ) ↔ (S.acc j ∧ S.tw j ≤ τ)) ∧
    (∀ j, S.acc j → S.tw j < τ ∨ τ < S.tj j) := by
  refine ⟨fun j => ⟨fun ⟨h1, h2⟩ => ?_, fun ⟨h1, h2⟩ => ?_⟩, fun j => ⟨fun ⟨h1, h2⟩ => ?_, fun ⟨h1, h2⟩ => ?_⟩,
    fun j hj => ?_⟩
  · rcases Nat.lt_or_ge e j with h | h
    · have := (later j h).1 h1; omega
    · obtain ⟨a, b⟩ := hall j h; exact ⟨a, by omega⟩
  · obtain ⟨_, _, p1, _, p3, _⟩ := writes_paired S hS pa pd na nd ha hd h1
    have := hS.claim j h1; exact ⟨p1, by omega⟩
  · rcases Nat.lt_or_ge e j with h | h
    · have := (later j h).2 h1; omega
    · obtain ⟨a, b⟩ := hall j h; exact ⟨a, by omega⟩
  · obtain ⟨_, _, _, p2, _, p4⟩ := writes_paired S hS pa pd na nd ha hd h1
    have := hS.claim j h1; exact ⟨p2, by omega⟩
  · rcases Nat.lt_or_ge e j with h | h
    · obtain ⟨_, _, p1, _, p3, _⟩ := writes_paired S hS pa pd na nd ha hd hj
      have := (later j h).1 p1; exact Or.inr (by omega)
    · exact Or.inl (hall j h).2

/-- **At memEnd** (the direct exit shape): research's monitor (entered = landed, `p_req` = 0), as a theorem. -/
theorem memEnd_nothing_pending (R : Ring Unit) (E : ExitD) (hR : R.OK) (hE : ExitD.OK R E) (S : Station)
    (hS : S.OK) (nz : Nat) (hz : Link nz (R.comp ()) S.z) (pa pd : Ch) (na nd : Nat) (ha : Link na S.a pa)
    (hd : Link nd S.d pd) {k e : Nat} (hk : E.memEnd.ex k) (he : side R.cond R.xb e = true)
    (hc : cnt (side R.cond R.xb) e = k)
    (later : ∀ j, e < j → (pa.ex j → E.memEnd.t k < pa.t j) ∧ (pd.ex j → E.memEnd.t k < pd.t j)) :
    (∀ j, (pa.ex j ∧ pa.t j ≤ E.memEnd.t k) ↔ (S.acc j ∧ S.tw j ≤ E.memEnd.t k)) ∧
    (∀ j, (pd.ex j ∧ pd.t j ≤ E.memEnd.t k) ↔ (S.acc j ∧ S.tw j ≤ E.memEnd.t k)) ∧
    (∀ j, S.acc j → S.tw j < E.memEnd.t k ∨ E.memEnd.t k < S.tj j) :=
  pending_none S hS pa pd na nd ha hd _ e
    (fun _ hj => end_after_writes R E hR hE S hS nz hz hk he hc hj) later

/-- **The host window.** If the host accesses the port during [h0, h1], after memEnd of call k and before the first
operand of any later execution, no kernel claim interval [tj j, tw j] meets it. -/
theorem host_window (R : Ring Unit) (E : ExitD) (hR : R.OK) (hE : ExitD.OK R E) (S : Station) (hS : S.OK)
    (nz : Nat) (hz : Link nz (R.comp ()) S.z) (pa pd : Ch) (na nd : Nat) (ha : Link na S.a pa)
    (hd : Link nd S.d pd) {k e : Nat} (hk : E.memEnd.ex k) (he : side R.cond R.xb e = true)
    (hc : cnt (side R.cond R.xb) e = k) (h0 h1 : Nat) (hh0 : E.memEnd.t k < h0)
    (hh1 : ∀ j, e < j → pa.ex j → h1 < pa.t j) :
    ∀ j, S.acc j → S.tw j < h0 ∨ h1 < S.tj j := by
  intro j hj
  rcases Nat.lt_or_ge e j with h | h
  · obtain ⟨_, _, p1, _, p3, _⟩ := writes_paired S hS pa pd na nd ha hd hj
    have := hh1 j h p1; exact Or.inr (by omega)
  · have := (end_after_writes R E hR hE S hS nz hz hk he hc h).2; exact Or.inl (by omega)

/-! ## 4. Liveness: a marked graph with FIFO capacities -/

/-- A marked graph: nodes `V` (each fires once per trip), places `P` (a channel or a link stage's slot) from `src` to
`dst` holding `m0` tokens at the start, at most `cap`. -/
structure MG where
  V   : Type
  P   : Type
  src : P → V
  dst : P → V
  m0  : P → Nat
  cap : P → Nat

/-- The tokens in place e once each node t has fired `f t` times. -/
def MG.tok (G : MG) (f : G.V → Nat) (e : G.P) : Int := (G.m0 e : Int) + (f (G.src e) : Int) - (f (G.dst e) : Int)

def MG.Valid (G : MG) (f : G.V → Nat) : Prop := ∀ e, 0 ≤ G.tok f e ∧ G.tok f e ≤ G.cap e

/-- t may fire: a token in each input place, room in each output place (a self-loop is t's own state). -/
def MG.Enabled (G : MG) (f : G.V → Nat) (t : G.V) : Prop :=
  (∀ e, G.dst e = t → 1 ≤ G.tok f e) ∧ (∀ e, G.src e = t → G.dst e ≠ t → G.tok f e + 1 ≤ G.cap e)

def MG.fire (G : MG) [DecidableEq G.V] (f : G.V → Nat) (t : G.V) : G.V → Nat :=
  fun u => if u = t then f u + 1 else f u

/-- The condition: no place starts over full, the initially-empty places go up a rank `r`, the initially-full ones
(whose free room is empty) go down. Equivalently every directed cycle, room included, carries a token. -/
def MG.Ranked (G : MG) (r : G.V → Nat) : Prop :=
  (∀ e, G.m0 e ≤ G.cap e) ∧
  (∀ e, G.m0 e = 0 → r (G.src e) < r (G.dst e)) ∧
  (∀ e, G.m0 e = G.cap e → G.src e ≠ G.dst e → r (G.dst e) < r (G.src e))

/-- Firing an enabled node keeps every place within [0, cap]. -/
theorem fire_valid (G : MG) [DecidableEq G.V] (f : G.V → Nat) (hv : G.Valid f) (t : G.V) (ht : G.Enabled f t) :
    G.Valid (G.fire f t) := by
  intro e
  have h0 := hv e
  unfold MG.tok MG.fire at *
  by_cases h1 : G.src e = t <;> by_cases h2 : G.dst e = t
  · simp only [h1, h2, ite_true]; rw [h1] at h0; rw [h2] at h0; omega
  · have := ht.2 e h1 h2
    unfold MG.tok at this
    simp only [h1, h2, ite_true, ite_false]; rw [h1] at h0 this; omega
  · have := ht.1 e h2
    unfold MG.tok at this
    simp only [h1, h2, ite_true, ite_false]; rw [h2] at h0 this; omega
  · simp only [h1, h2, ite_false]; omega

/-- **Progress.** In a ranked graph, from any state within the capacities in which some node has fired fewer than N
times, some node that has fired fewer than N times may fire. -/
theorem progress (G : MG) (r : G.V → Nat) (hr : G.Ranked r) (N : Nat) (f : G.V → Nat) (hv : G.Valid f) :
    ∀ t, f t < N → ∃ t', f t' < N ∧ G.Enabled f t' := by
  suffices H : ∀ a b t, f t = a → r t = b → f t < N → ∃ t', f t' < N ∧ G.Enabled f t' by
    intro t ht; exact H _ _ t rfl rfl ht
  intro a
  induction a using Nat.strongRecOn with
  | _ a iha =>
    intro b
    induction b using Nat.strongRecOn with
    | _ b ihb =>
      intro t hfa hrb hN
      by_cases hen : G.Enabled f t
      · exact ⟨t, hN, hen⟩
      · have hblk : (∃ e, G.dst e = t ∧ G.tok f e < 1) ∨
            (∃ e, G.src e = t ∧ G.dst e ≠ t ∧ G.cap e < G.tok f e + 1) := by
          refine Classical.byContradiction fun hno => hen ⟨fun e he => ?_, fun e he1 he2 => ?_⟩
          · exact Classical.byContradiction fun h => hno (Or.inl ⟨e, he, by omega⟩)
          · exact Classical.byContradiction fun h => hno (Or.inr ⟨e, he1, he2, by omega⟩)
        rcases hblk with ⟨e, he1, he2⟩ | ⟨e, he1, he2, he3⟩
        · -- an empty input place: its producer has fired no more often than t
          have h0 := (hv e).1
          unfold MG.tok at he2 h0
          rw [he1] at he2 h0
          by_cases hm : G.m0 e = 0
          · have hrs := hr.2.1 e hm
            rw [he1] at hrs
            exact ihb (r (G.src e)) (by omega) (G.src e) (by omega) rfl (by omega)
          · exact iha (f (G.src e)) (by omega) (r (G.src e)) (G.src e) rfl rfl (by omega)
        · -- a full output place: its consumer has fired no more often than t
          have h0 := (hv e).2
          have hcap := hr.1 e
          unfold MG.tok at he3 h0
          rw [he1] at he3 h0
          by_cases hm : G.m0 e = G.cap e
          · have hrs := hr.2.2 e hm (by rw [he1]; exact fun h => he2 h.symm)
            rw [he1] at hrs
            exact ihb (r (G.dst e)) (by omega) (G.dst e) (by omega) rfl (by omega)
          · exact iha (f (G.dst e)) (by omega) (r (G.dst e)) (G.dst e) rfl rfl (by omega)

/-- **A run that stops has finished**: if no node below N firings may fire, every node has fired N times. -/
theorem stuck_done (G : MG) (r : G.V → Nat) (hr : G.Ranked r) (N : Nat) (f : G.V → Nat) (hv : G.Valid f)
    (hstuck : ∀ t, f t < N → ¬ G.Enabled f t) : ∀ t, N ≤ f t := by
  intro t
  refine Classical.byContradiction fun h => ?_
  obtain ⟨t', h1, h2⟩ := progress G r hr N f hv t (by omega)
  exact hstuck t' h1 h2

/-! ### The store-only shape, any chain lengths -/

/-- The six chains: `a` the address link (loop → station), `d` the data link (loop → station), `s` the select tap
(loop → the ring's mux), `cnd` the condition tap (loop → the ring's steer), `z` the completion link (station → the
ring's join), `b` the ring's back link (steer → mux). -/
inductive Chn where
  | a | d | s | cnd | z | b
deriving DecidableEq

inductive SN (len : Chn → Nat) where
  | L | St | Mx | Jn | Sr
  | stg (c : Chn) (i : Fin (len c))
deriving DecidableEq

/-- Places: chain c's place i (i = 0: from its head; i = len c: into its tail), and the ring's mux → join, join →
steer. -/
inductive SP (len : Chn → Nat) where
  | pl (c : Chn) (i : Fin (len c + 1))
  | mj | js

def head {len : Chn → Nat} : Chn → SN len
  | .a => .L | .d => .L | .s => .L | .cnd => .L | .z => .St | .b => .Sr

def tail {len : Chn → Nat} : Chn → SN len
  | .a => .St | .d => .St | .s => .Mx | .cnd => .Sr | .z => .Jn | .b => .Mx

def soSrc {len : Chn → Nat} : SP len → SN len
  | .pl c i => if h : i.val = 0 then head c else .stg c ⟨i.val - 1, by have := i.isLt; omega⟩
  | .mj => .Mx
  | .js => .Jn

def soDst {len : Chn → Nat} : SP len → SN len
  | .pl c i => if h : i.val < len c then .stg c ⟨i.val, h⟩ else tail c
  | .mj => .Jn
  | .js => .Sr

/-- The entry token: the back link's last place (into the mux) holds one token at the start of the run. -/
def soM0 {len : Chn → Nat} : SP len → Nat
  | .pl c i => if c = .b ∧ i.val = len c then 1 else 0
  | _ => 0

def soG (len : Chn → Nat) (cap : SP len → Nat) : MG :=
  { V := SN len, P := SP len, src := soSrc, dst := soDst, m0 := soM0, cap := cap }

/-- The ranks: the loop 0, stage i of chains a, d, s, c at 1 + i, the station W, its completion link W + 1 + i, the
mux 2W, the join 3W, the steer 4W, the back link 4W + 1 + i. -/
def soW (len : Chn → Nat) : Nat := len .a + len .d + len .s + len .cnd + len .z + len .b + 1

def soBase (len : Chn → Nat) : Chn → Nat
  | .z => soW len | .b => 4 * soW len | _ => 0

def soR (len : Chn → Nat) : SN len → Nat
  | .L => 0 | .St => soW len | .Mx => 2 * soW len | .Jn => 3 * soW len | .Sr => 4 * soW len
  | .stg c i => soBase len c + 1 + i.val

theorem so_head_le (len : Chn → Nat) (c : Chn) : soR len (head c) ≤ soBase len c := by
  cases c <;> simp [head, soR, soBase]

theorem so_tail_gt (len : Chn → Nat) (c : Chn) (hc : c ≠ .b) : soBase len c + len c < soR len (tail c) := by
  have hW : soW len = len .a + len .d + len .s + len .cnd + len .z + len .b + 1 := rfl
  cases c <;> simp [tail, soR, soBase] at hc ⊢ <;> omega

/-- **The store-only shape is ranked**, for any chain lengths and any capacities >= 1. -/
theorem so_ranked (len : Chn → Nat) (cap : SP len → Nat) (hcap : ∀ e, 1 ≤ cap e) :
    (soG len cap).Ranked (soR len) := by
  have hW : soW len = len .a + len .d + len .s + len .cnd + len .z + len .b + 1 := rfl
  refine ⟨fun e => ?_, fun e he => ?_, fun e he hne => ?_⟩
  · have := hcap e
    show soM0 e ≤ cap e
    cases e with
    | pl c i => simp only [soM0]; split <;> omega
    | mj => simp [soM0]
    | js => simp [soM0]
  · show soR len (soSrc e) < soR len (soDst e)
    cases e with
    | mj => simp [soSrc, soDst, soR]; omega
    | js => simp [soSrc, soDst, soR]; omega
    | pl c i =>
      have hi := i.isLt
      have hb := so_head_le len c
      simp only [soSrc, soDst]
      by_cases h0 : i.val = 0 <;> by_cases h1 : i.val < len c
      · rw [dite_eq_left h0, dite_eq_left h1]
        show soR len (head c) < soBase len c + 1 + i.val; omega
      · -- len c = 0: the chain is one place from head to tail
        rw [dite_eq_left h0, dite_eq_right h1]
        by_cases h5 : c = .b
        · subst h5; simp [soG, soM0] at he; omega
        · have := so_tail_gt len c h5; omega
      · rw [dite_eq_right h0, dite_eq_left h1]
        show soBase len c + 1 + (i.val - 1) < soBase len c + 1 + i.val; omega
      · rw [dite_eq_right h0, dite_eq_right h1]
        by_cases h5 : c = .b
        · subst h5; simp [soG, soM0] at he; omega
        · have := so_tail_gt len c h5
          show soBase len c + 1 + (i.val - 1) < soR len (tail c); omega
  · have h1 := hcap e
    show soR len (soDst e) < soR len (soSrc e)
    cases e with
    | mj => simp [soG, soM0] at he; omega
    | js => simp [soG, soM0] at he; omega
    | pl c i =>
      simp only [soG] at he h1
      by_cases h5 : c = .b ∧ i.val = len c
      · obtain ⟨hc5, hil⟩ := h5
        subst hc5
        simp only [soSrc, soDst]
        have hnl : ¬ i.val < len .b := by omega
        rw [dite_eq_right hnl]
        have hW' : soW len = len .a + len .d + len .s + len .cnd + len .z + len .b + 1 := rfl
        by_cases h0 : i.val = 0
        · rw [dite_eq_left h0]; simp only [tail, head, soR]; omega
        · rw [dite_eq_right h0]; simp only [tail, soR, soBase]; omega
      · simp only [soM0, h5, ite_false] at he; omega

theorem so_init_valid (len : Chn → Nat) (cap : SP len → Nat) (hcap : ∀ e, 1 ≤ cap e) :
    (soG len cap).Valid (fun _ => 0) := by
  intro e
  have := (so_ranked len cap hcap).1 e
  dsimp only [MG.tok]
  omega

/-- **The store-only shape cannot deadlock**, for any lengths of the address and data links (the patch: 2), the taps
and the completion link (3), the back link, and any capacities >= 1: a run of N trips that stops has fired every
node N times — every write has landed and the ring has passed N times. -/
theorem so_live (len : Chn → Nat) (cap : SP len → Nat) (hcap : ∀ e, 1 ≤ cap e) (N : Nat)
    (f : SN len → Nat) (hv : (soG len cap).Valid f) (hstuck : ∀ t, f t < N → ¬ (soG len cap).Enabled f t) :
    ∀ t, N ≤ f t :=
  stuck_done (soG len cap) (soR len) (so_ranked len cap hcap) N f hv hstuck

/-! ## 5. Negative controls -/

/-- Two nodes in a cycle with no token (a completion fed back into its own producer without a token). -/
def gCyc : MG := { V := Bool, P := Bool, src := id, dst := (! ·), m0 := fun _ => 0, cap := fun _ => 1 }

theorem ctl_cycle_no_token :
    gCyc.Valid (fun _ => 0) ∧ (∀ t, ¬ gCyc.Enabled (fun _ => 0) t) ∧ ¬ (∃ r, gCyc.Ranked r) := by
  refine ⟨fun e => by simp [MG.tok, gCyc], fun t ht => ?_, fun ⟨r, hr⟩ => ?_⟩
  · have := ht.1 (! t) (by cases t <;> rfl)
    simp [MG.tok, gCyc] at this
  · have a := hr.2.1 true rfl
    have b := hr.2.1 false rfl
    simp [gCyc] at a b; omega

/-- One link that holds nothing (capacity 0) from the loop to the station. -/
def gZero : MG :=
  { V := Bool, P := Unit, src := (fun _ => false), dst := (fun _ => true), m0 := (fun _ => 0), cap := (fun _ => 0) }

theorem ctl_zero_cap :
    gZero.Valid (fun _ => 0) ∧ (∀ t, ¬ gZero.Enabled (fun _ => 0) t) ∧ ¬ (∃ r, gZero.Ranked r) := by
  refine ⟨fun e => by simp [MG.tok, gZero], fun t ht => ?_, fun ⟨r, hr⟩ => ?_⟩
  · cases t
    · have := ht.2 () rfl (by simp [gZero]); simp [MG.tok, gZero] at this
    · have := ht.1 () rfl; simp [MG.tok, gZero] at this
  · have a := hr.2.1 () rfl
    have b := hr.2.2 () rfl (by simp [gZero])
    simp [gZero] at a b; omega

/-! Traces for the end: A70's base trace (two executions, the loop test continue then exit, memEnd at 17). -/

/-- The operand channels: execution j's token offered at 10 j, address j, data 5 + 2 j. -/
def tA : Ch := ⟨fun k => k < 2, fun k => 10 * k, fun k => k⟩
def tD : Ch := ⟨fun k => k < 2, fun k => 10 * k, fun k => 5 + 2 * k⟩

/-- The station of the base trace: joins at 10 j + 1, the RAM answers at 10 j + 2, completion at 10 j + 3. -/
def sBase : Station :=
  { a := tA, d := tD, z := tComp, acc := fun k => k < 2, tj := fun k => 10 * k + 1, tw := fun k => 10 * k + 2,
    wa := fun k => k, wd := fun k => 5 + 2 * k }

theorem follows_self (c : Ch) : Follows c c := fun _ hk => ⟨hk, Nat.le_refl _, rfl⟩

theorem sBase_ok : sBase.OK := by
  refine ⟨fun k hk => ?_, fun k hk => ?_, fun k hk => ?_, fun k hk => ?_⟩
  · exact ⟨hk, hk, show 10 * k ≤ 10 * k + 1 by omega, show 10 * k ≤ 10 * k + 1 by omega, rfl, rfl⟩
  · simp only [sBase]; omega
  · simp only [sBase] at hk ⊢; exact ⟨by omega, by omega⟩
  · simp only [sBase, tComp] at hk ⊢; exact ⟨hk, by omega⟩

/-- **Non-vacuous**: the base trace meets every premise of `memEnd_nothing_pending` (links of depth 0, the next
call's operands after step 17). -/
theorem nonvacuous_end :
    RBase.OK ∧ ExitD.OK RBase EBase ∧ sBase.OK ∧ Link 0 (RBase.comp ()) sBase.z ∧ Link 0 sBase.a tA ∧
    Link 0 sBase.d tD ∧ EBase.memEnd.ex 0 ∧ side RBase.cond RBase.xb 1 = true ∧
    cnt (side RBase.cond RBase.xb) 1 = 0 ∧
    (∀ j, 1 < j → (tA.ex j → EBase.memEnd.t 0 < tA.t j) ∧ (tD.ex j → EBase.memEnd.t 0 < tD.t j)) := by
  obtain ⟨h1, h2⟩ := ok_trace
  refine ⟨h1, h2, sBase_ok, follows_self _, follows_self _, follows_self _, by tsimp, by decide, by decide,
    fun j hj => ⟨fun h => ?_, fun h => ?_⟩⟩
  · simp [tA] at h; omega
  · simp [tD] at h; omega

/-- research's `mut_end`: the second write lands at step 29, its completion at 30 (A70's `cLate`); the ring's join does
not wait for it. -/
def sLate : Station := { sBase with z := cLate, tw := fun k => if k = 0 then 2 else 29 }

theorem sLate_ok : sLate.OK := by
  refine ⟨fun k hk => ?_, fun k hk => ?_, fun k hk => ?_, fun k hk => ?_⟩
  · exact ⟨hk, hk, show 10 * k ≤ 10 * k + 1 by omega, show 10 * k ≤ 10 * k + 1 by omega, rfl, rfl⟩
  · simp only [sLate, sBase] at hk ⊢; split <;> omega
  · simp only [sLate, sBase] at hk ⊢; exact ⟨by omega, by split <;> omega⟩
  · simp only [sLate, sBase, cLate] at hk ⊢; refine ⟨hk, ?_⟩; split <;> omega

/-- **Control: the end does not wait for the store** (research's `mut_end`). Every premise but the ring's join on the
completion holds; at memEnd (step 17) the second address has entered (step 10) and not landed (29), and the station
still claims the port (joined at 11, answered at 29). -/
theorem ctl_end_nojoin :
    sLate.OK ∧ Link 0 (RNoJoin.comp ()) sLate.z ∧ Link 0 sLate.a tA ∧ Link 0 sLate.d tD ∧
    Copies RNoJoin.condS RNoJoin.cond ∧ RNoJoin.condS.Ord ∧
    SteerOut RNoJoin.cExit RNoJoin.xb RNoJoin.condS RNoJoin.cNext ∧ ExitD.OK RNoJoin EBase ∧
    EBase.memEnd.ex 0 ∧ side RNoJoin.cond RNoJoin.xb 1 = true ∧ cnt (side RNoJoin.cond RNoJoin.xb) 1 = 0 ∧
    ¬ (∀ s, Waits RNoJoin.cNext (RNoJoin.comp s)) ∧
    (tA.ex 1 ∧ tA.t 1 ≤ EBase.memEnd.t 0) ∧ ¬ (sLate.acc 1 ∧ sLate.tw 1 ≤ EBase.memEnd.t 0) ∧
    (sLate.tj 1 ≤ EBase.memEnd.t 0 ∧ EBase.memEnd.t 0 < sLate.tw 1) := by
  obtain ⟨c1, c2, _, c4, c5, _, _, _, c9, _⟩ := ctl_nojoin
  refine ⟨sLate_ok, follows_self _, follows_self _, follows_self _, c1, c2, c4, c5, by tsimp, by decide, by decide,
    c9, ?_, ?_, ?_⟩
  · simp [tA, EBase, tOne]
  · simp [sLate, sBase, EBase, tOne]
  · simp [sLate, sBase, EBase, tOne]

/-- research's `mut_order`: the station takes its address from the link's input, which the loop has already moved on
(it always holds the latest index, 1), not from the link's output. -/
def sUnpaired : Station := { sBase with a := ⟨tA.ex, tA.t, fun _ => 1⟩, wa := fun _ => 1 }

/-- **Control: the pairing dropped** (research's `mut_order`). Every station premise holds, the address pin does not
follow the producer, and the program's write to address 0 (execution 0, data 5) is never performed: no write of the
station goes to address 0. -/
theorem ctl_order_unpaired :
    sUnpaired.OK ∧ ¬ Follows sUnpaired.a tA ∧ tA.v 0 = 0 ∧ tD.v 0 = 5 ∧
    (∀ j, sUnpaired.acc j → sUnpaired.wa j ≠ 0) := by
  refine ⟨⟨fun k hk => ?_, fun k hk => ?_, fun k hk => ?_, fun k hk => ?_⟩, fun h => ?_, rfl, rfl, fun j _ => ?_⟩
  · exact ⟨hk, hk, show 10 * k ≤ 10 * k + 1 by omega, show 10 * k ≤ 10 * k + 1 by omega, rfl, rfl⟩
  · simp only [sUnpaired, sBase]; omega
  · simp only [sUnpaired, sBase] at hk ⊢; exact ⟨by omega, by omega⟩
  · simp only [sUnpaired, sBase, tComp] at hk ⊢; exact ⟨hk, by omega⟩
  · have := (h 0 (by simp [sUnpaired, tA])).2.2; simp [sUnpaired, tA] at this
  · simp [sUnpaired]

end Formal.Rewrite.StoreOnly
