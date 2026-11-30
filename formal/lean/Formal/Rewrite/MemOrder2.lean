/-!
# Formal.Rewrite.MemOrder2 — an in-place controller on TWO RAM ports (research's planned BDC_MEM_2PORT, with
BDC_MEM_TOKLINK at any depth): no collision, and the sequential reads (shard A, 2026-11-30, FOR-RESEARCH A98)

**Problem, plainly.** `MemOrder` (A71) covers one arbitrated port: the arbiter grants one access at a time, so a load
and a store never overlap at the RAM. Research plans to put the load on port A and the store on port B with no
arbiter between them, and to let the load run up to D iterations ahead of its store (BDC_MEM_TOKLINK_DEPTH=D). Two
accesses on different ports may then overlap in time. On a RAMB18 a read of the word the other port is writing at the
same time returns undefined data. Research asks (FOR-FORMAL 01:43): what keeps a load and a store to the same word
apart, at every distance D allows?

**The model.** Each access occupies an interval of steps at its port: load k on `[sL k, eL k]`, store k on
`[sS k, eS k]`. What the stations keep (`Acc2.Kept`):
* every interval is well formed (`sL k ≤ eL k`, `sS k ≤ eS k`);
* the load station serves its iterations in order, each after the previous one has finished (`eL j < sL k` for
  `j < k`), and so does the store station;
* the store of iteration k starts only after the load of iteration k has finished: its program-order token is the
  load's completion, through the TOKLINK latch at any depth (`eL k < sS k`).

There is no premise relating the two ports' times otherwise: they may overlap freely.

**Proved** (any number of iterations, any addresses, data and depth, any schedule meeting `Kept`):
* `store_after_load`: under `NoRAW`, every store to load k's word starts after load k has finished. Stores of
  earlier iterations never write that word (`NoRAW`, at every distance), and the others start after it (the chain).
* `no_collision`: so no store to load k's word overlaps load k.
* `loads_sequential2`: each load reads exactly what it reads in the sequential program.
* `stores_in_order`: the store station's writes keep program order.

**Not shown:**
* the RAMB18's own collision window. "Finished" here means the station's completion. That the read has stopped
  driving the RAM before port B's write clock rises is a timing race, A98's Q2, not bounded here.
* that bdc's stations behave as `Kept` says;
* that Dynamatic's analysis is right when it marks the accessors MC with no `deps`.
-/

namespace Formal.Rewrite.MemOrder2

/-- An in-place controller's accesses on two ports: load k on `[sL k, eL k]` (address `aL k`), store k on
`[sS k, eS k]` (address `aS k`, value `dS k`). -/
structure Acc2 where
  sL : Nat → Nat
  eL : Nat → Nat
  sS : Nat → Nat
  eS : Nat → Nat
  aL : Nat → Nat
  aS : Nat → Nat
  dS : Nat → Nat

/-- What the stations keep. Each station is in order, each access after the previous one of its station has
finished. The store starts after its iteration's load has finished. No premise relates the two ports otherwise. -/
structure Acc2.Kept (A : Acc2) : Prop where
  wfL    : ∀ k, A.sL k ≤ A.eL k
  wfS    : ∀ k, A.sS k ≤ A.eS k
  loads  : ∀ j k, j < k → A.eL j < A.sL k
  stores : ∀ j k, j < k → A.eS j < A.sS k
  chain  : ∀ k, A.eL k < A.sS k

/-- No read-after-write across iterations, at any distance: no load reads a word that a store of ANY earlier
iteration writes. (The same premise as `MemOrder.NoRAW`.) -/
def NoRAW (A : Acc2) : Prop := ∀ j k, j < k → A.aS j ≠ A.aL k

/-- **Every store to a load's word starts after that load has finished.** -/
theorem store_after_load (A : Acc2) (h : A.Kept) (hr : NoRAW A) (j k : Nat) (ha : A.aS j = A.aL k) :
    A.eL k < A.sS j := by
  rcases Nat.lt_or_ge j k with hjk | hjk
  · exact absurd ha (hr j k hjk)
  · rcases Nat.lt_or_eq_of_le hjk with hkj | hkj
    · have h1 := h.chain k
      have h2 := h.stores k j hkj
      have h3 := h.wfS k
      omega
    · subst hkj; exact h.chain _

/-- **No collision.** No store to load k's word overlaps load k's interval at the RAM. -/
theorem no_collision (A : Acc2) (h : A.Kept) (hr : NoRAW A) (j k : Nat) (ha : A.aS j = A.aL k) :
    ¬ (A.sS j ≤ A.eL k ∧ A.sL k ≤ A.eS j) := by
  have := store_after_load A h hr j k ha
  omega

/-- What load k reads on two ports: if no store to its word overlaps it, the value of the last store to its word that
finished before it started, or the array's value before the call. -/
def Reads2 (A : Acc2) (init : Nat → Nat) (k v : Nat) : Prop :=
  (∀ j, A.aS j = A.aL k → ¬ (A.sS j ≤ A.eL k ∧ A.sL k ≤ A.eS j)) ∧
  ((∃ j, A.aS j = A.aL k ∧ A.eS j < A.sL k ∧
      (∀ j', A.aS j' = A.aL k → A.eS j' < A.sL k → A.eS j' ≤ A.eS j) ∧ v = A.dS j) ∨
   ((∀ j, A.aS j = A.aL k → ¬ A.eS j < A.sL k) ∧ v = init (A.aL k)))

/-- What load k reads in the sequential program (as `MemOrder.SeqReads`). -/
def SeqReads (A : Acc2) (init : Nat → Nat) (k v : Nat) : Prop :=
  (∃ j, j < k ∧ A.aS j = A.aL k ∧ (∀ j', j' < k → A.aS j' = A.aL k → j' ≤ j) ∧ v = A.dS j) ∨
  ((∀ j, j < k → A.aS j ≠ A.aL k) ∧ v = init (A.aL k))

/-- **Loads read the sequential values on two ports.** With no read-after-write across iterations, whatever schedule
the stations allow, and however the two ports overlap, each load reads exactly what it reads in the sequential
program. -/
theorem loads_sequential2 (A : Acc2) (h : A.Kept) (hr : NoRAW A) (init : Nat → Nat) (k v : Nat) :
    Reads2 A init k v ↔ SeqReads A init k v := by
  have hafter : ∀ j, A.aS j = A.aL k → A.eL k < A.sS j := fun j ha => store_after_load A h hr j k ha
  have hnone : ∀ j, A.aS j = A.aL k → ¬ A.eS j < A.sL k := by
    intro j ha hlt
    have h1 := hafter j ha
    have h2 := h.wfS j
    have h3 := h.wfL k
    omega
  constructor
  · rintro ⟨_, (⟨j, ha, hlt, _, _⟩ | ⟨_, hv⟩)⟩
    · exact absurd hlt (hnone j ha)
    · exact Or.inr ⟨fun j hj => hr j k hj, hv⟩
  · intro hs
    refine ⟨fun j ha => no_collision A h hr j k ha, Or.inr ⟨hnone, ?_⟩⟩
    rcases hs with ⟨j, hj, ha, _, _⟩ | ⟨_, hv⟩
    · exact absurd ha (hr j k hj)
    · exact hv

/-- **Stores keep program order.** -/
theorem stores_in_order (A : Acc2) (h : A.Kept) (j k : Nat) (hjk : j < k) : A.eS j < A.sS k :=
  h.stores j k hjk

/-- Negative control: without `NoRAW`, `Kept` allows a load to overlap a store to its word. Every access on word 5; load
k on `[4k, 4k + 1]`, store k on `[4k + 3, 4k + 4]`: store 0 on `[3, 4]` overlaps load 1 on `[4, 5]`. -/
theorem collision_without_noRAW :
    ∃ A : Acc2, A.Kept ∧ ∃ j k, A.aS j = A.aL k ∧ A.sS j ≤ A.eL k ∧ A.sL k ≤ A.eS j :=
  ⟨⟨fun k => 4 * k, fun k => 4 * k + 1, fun k => 4 * k + 3, fun k => 4 * k + 4, fun _ => 5, fun _ => 5, fun _ => 0⟩,
   ⟨fun k => by dsimp only; omega, fun k => by dsimp only; omega, fun j k h => by dsimp only; omega,
    fun j k h => by dsimp only; omega, fun k => by dsimp only; omega⟩,
   0, 1, rfl, by dsimp only; omega, by dsimp only; omega⟩

end Formal.Rewrite.MemOrder2
