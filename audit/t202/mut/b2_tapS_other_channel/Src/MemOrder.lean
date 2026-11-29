/-!
# Formal.Rewrite.MemOrder — in-place controllers under BDC_STORE_LOOPTOKEN=2 and BDC_MEM_TOKLINK: the only access the
port may take out of program order is a later iteration's load before an earlier iteration's store (shard A, 2026-11-29)

**Problem, plainly.** An in-place controller has one load and one store on one array, in one loop block. Program order
is L0 S0 L1 S1 ...: in each iteration the load comes first, then the store.

Before research's two knobs, the next iteration's load could not reach the port until this iteration's store had
landed. The store station held the load station's completion acknowledge until its own port-quiet, and the per-block
join held the loop. With `BDC_STORE_LOOPTOKEN=2` (completions off the loop's control) and `BDC_MEM_TOKLINK` (a latch on
the load-to-store token), neither holds any more. Research's FOR-FORMAL (15:20 UTC) asks two things:
* is the only order given up "store of iteration j before load of iteration k > j"?
* does a kernel with no read-after-write across iterations still read and write what the sequential program does?

**What the stations keep** (`Acc.Kept`; bdc/mem.py, and the wiring `ptcheck.py --inplace` checks in bdc's Verilog):
* the load station serves its iterations in order, and so does the store station;
* the store station's program-order token is the load's completion (through TOKLINK's latch when it is set), so the
  store of iteration k reaches the port after the load of iteration k;
* the port's arbiter grants one access at a time (`distinct`).

**Proved** (any number of iterations, any addresses and data, any times meeting `Kept`):
* `only_reorder`: if two accesses are served out of program order, the earlier one in program order is a store of
  iteration j and the later one a load of iteration k > j. No other pair can swap.
* `loads_sequential`: with no read-after-write across iterations (no load reads an address an earlier iteration's store
  wrote), every load reads what it reads in the sequential program: the array's value before the call.
* `stores_sequential`: the store station's writes land in program order, so the array the call leaves is program
  order's at every address (one store per controller).
* Negative control `raw_reorders`: with one read-after-write across iterations, `Kept` allows a schedule in which the
  load reads the old value, while the sequential program reads the stored one. The side condition is needed, and the
  model does permit the reorder.

**Not shown:**
* That bdc's stations behave as `Kept` says. This is bdc/mem.py's design: a station takes its next request only after
  finishing the current one, and the store station joins its token.
* That Dynamatic's analysis is right when it marks the accessors MC with no `deps`. `=2` refuses the shape otherwise.
* Nothing about timing or gates; the token level only.
-/

namespace Formal.Rewrite.MemOrder

/-- An in-place controller's accesses: iteration k's load `L k` (address `aL k`) and store `S k` (address `aS k`, value
`dS k`), served by the port at steps `tL k` and `tS k`. -/
structure Acc where
  tL : Nat → Nat
  tS : Nat → Nat
  aL : Nat → Nat
  aS : Nat → Nat
  dS : Nat → Nat

/-- What the stations keep: each station in order, the store after its iteration's load, one access at a time. -/
structure Acc.Kept (A : Acc) : Prop where
  loads    : ∀ j k, j < k → A.tL j < A.tL k
  stores   : ∀ j k, j < k → A.tS j < A.tS k
  chain    : ∀ k, A.tL k < A.tS k
  distinct : ∀ j k, A.tS j ≠ A.tL k

/-- An access: the load or the store of an iteration. -/
inductive Ac where
  | L : Nat → Ac
  | S : Nat → Ac

/-- Program order: L0 S0 L1 S1 ... -/
def Ac.pos : Ac → Nat
  | .L k => 2 * k
  | .S k => 2 * k + 1

/-- When the port serves it. -/
def Ac.time (A : Acc) : Ac → Nat
  | .L k => A.tL k
  | .S k => A.tS k

/-- **The only reorder.** If `a` comes before `b` in program order but the port serves `b` first, then `a` is the store
of some iteration j and `b` the load of a later iteration k. -/
theorem only_reorder (A : Acc) (h : A.Kept) (a b : Ac) (hp : a.pos < b.pos) (ht : b.time A < a.time A) :
    ∃ j k, j < k ∧ a = .S j ∧ b = .L k := by
  cases a with
  | L j =>
    cases b with
    | L k =>
      simp only [Ac.pos, Ac.time] at hp ht
      have := h.loads j k (by omega); omega
    | S k =>
      simp only [Ac.pos, Ac.time] at hp ht
      have h1 := h.chain k
      rcases Nat.lt_or_eq_of_le (show j ≤ k by omega) with hjk | hjk
      · have := h.loads j k hjk; omega
      · subst hjk; omega
  | S j =>
    cases b with
    | L k =>
      simp only [Ac.pos] at hp
      exact ⟨j, k, by omega, rfl, rfl⟩
    | S k =>
      simp only [Ac.pos, Ac.time] at hp ht
      have := h.stores j k (by omega); omega

/-- What load `L k` reads when the port serves accesses at the times of `A`: the value of the store to its address
served last before it, or the array's value before the call (`init`). -/
def Reads (A : Acc) (init : Nat → Nat) (k v : Nat) : Prop :=
  (∃ j, A.aS j = A.aL k ∧ A.tS j < A.tL k ∧
      (∀ j', A.aS j' = A.aL k → A.tS j' < A.tL k → A.tS j' ≤ A.tS j) ∧ v = A.dS j) ∨
  ((∀ j, A.aS j = A.aL k → ¬ A.tS j < A.tL k) ∧ v = init (A.aL k))

/-- What `L k` reads in the sequential program: the value of the last store to its address in an earlier iteration,
or `init`. -/
def SeqReads (A : Acc) (init : Nat → Nat) (k v : Nat) : Prop :=
  (∃ j, j < k ∧ A.aS j = A.aL k ∧ (∀ j', j' < k → A.aS j' = A.aL k → j' ≤ j) ∧ v = A.dS j) ∨
  ((∀ j, j < k → A.aS j ≠ A.aL k) ∧ v = init (A.aL k))

/-- No read-after-write across iterations: no load reads an address that an earlier iteration's store writes. -/
def NoRAW (A : Acc) : Prop := ∀ j k, j < k → A.aS j ≠ A.aL k

/-- **Loads read the sequential values.** Without a read-after-write across iterations, whatever schedule the stations
allow, each load reads exactly what it reads in the sequential program. -/
theorem loads_sequential (A : Acc) (h : A.Kept) (hr : NoRAW A) (init : Nat → Nat) (k v : Nat) :
    Reads A init k v ↔ SeqReads A init k v := by
  -- in both, no store to L k's address comes first, so both read `init`
  have hnone : ∀ j, A.aS j = A.aL k → ¬ A.tS j < A.tL k := by
    intro j ha hlt
    rcases Nat.lt_or_ge j k with hjk | hjk
    · exact hr j k hjk ha
    · rcases Nat.lt_or_eq_of_le hjk with hkj | hkj
      · have := h.stores k j hkj; have := h.chain k; omega
      · have hc := h.chain k; rw [hkj] at hc hlt; omega
  constructor
  · rintro (⟨j, ha, hlt, _, _⟩ | ⟨_, hv⟩)
    · exact absurd hlt (hnone j ha)
    · exact Or.inr ⟨fun j hj => hr j k hj, hv⟩
  · rintro (⟨j, hj, ha, _, _⟩ | ⟨_, hv⟩)
    · exact absurd ha (hr j k hj)
    · exact Or.inr ⟨hnone, hv⟩

/-- What the array holds at address `a` after the first n iterations' stores, by landing time: the store to `a` served
last, or `init a`. -/
def Final (A : Acc) (init : Nat → Nat) (n a v : Nat) : Prop :=
  (∃ j, j < n ∧ A.aS j = a ∧ (∀ j', j' < n → A.aS j' = a → A.tS j' ≤ A.tS j) ∧ v = A.dS j) ∨
  ((∀ j, j < n → A.aS j ≠ a) ∧ v = init a)

/-- ... and in the sequential program: the last iteration's store to `a`. -/
def SeqFinal (A : Acc) (init : Nat → Nat) (n a v : Nat) : Prop :=
  (∃ j, j < n ∧ A.aS j = a ∧ (∀ j', j' < n → A.aS j' = a → j' ≤ j) ∧ v = A.dS j) ∨
  ((∀ j, j < n → A.aS j ≠ a) ∧ v = init a)

/-- **The array is program order's.** The store station's writes land in program order. -/
theorem stores_sequential (A : Acc) (h : A.Kept) (init : Nat → Nat) (n a v : Nat) :
    Final A init n a v ↔ SeqFinal A init n a v := by
  have key : ∀ j j', j' < n → (A.tS j' ≤ A.tS j ↔ j' ≤ j) := by
    intro j j' _
    constructor
    · intro hle
      rcases Nat.lt_or_ge j j' with hlt | hge
      · have := h.stores j j' hlt; omega
      · exact hge
    · intro hle
      rcases Nat.lt_or_eq_of_le hle with hlt | heq
      · exact Nat.le_of_lt (h.stores j' j hlt)
      · subst heq; exact Nat.le_refl _
  constructor
  · rintro (⟨j, hj, ha, hm, hv⟩ | hz)
    · exact Or.inl ⟨j, hj, ha, fun j' hj' ha' => (key j j' hj').1 (hm j' hj' ha'), hv⟩
    · exact Or.inr hz
  · rintro (⟨j, hj, ha, hm, hv⟩ | hz)
    · exact Or.inl ⟨j, hj, ha, fun j' hj' ha' => (key j j' hj').2 (hm j' hj' ha'), hv⟩
    · exact Or.inr hz

/-! ## Negative control: one read-after-write across iterations

Every iteration stores 7 at address 5 and loads address 5. The schedule serves loads at even steps 2k and stores at
odd steps 2k + 5 (L0 L1 S0 L2 S1 ...), which meets `Kept`. Load 1 (step 2) comes before store 0 (step 5), so it reads
the array's old value (0), while the sequential program reads 7. -/

def ceA : Acc := ⟨fun k => 2 * k, fun k => 2 * k + 5, fun _ => 5, fun _ => 5, fun _ => 7⟩

theorem raw_reorders :
    ceA.Kept ∧ ¬ NoRAW ceA ∧ Reads ceA (fun _ => 0) 1 0 ∧ ¬ SeqReads ceA (fun _ => 0) 1 0 ∧
    SeqReads ceA (fun _ => 0) 1 7 := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro j k h; show 2 * j < 2 * k; omega
  · intro j k h; show 2 * j + 5 < 2 * k + 5; omega
  · intro k; show 2 * k < 2 * k + 5; omega
  · intro j k; show 2 * j + 5 ≠ 2 * k; omega
  · intro h; exact h 0 1 (by decide) rfl
  · refine Or.inr ⟨fun j _ hlt => ?_, rfl⟩
    show False; simp only [ceA] at hlt; omega
  · rintro (⟨j, hj, _, _, hv⟩ | ⟨hn, _⟩)
    · simp only [ceA] at hv; omega
    · exact hn 0 (by decide) rfl
  · refine Or.inl ⟨0, by decide, rfl, fun j' hj' _ => by omega, rfl⟩

end Formal.Rewrite.MemOrder
