import Formal.Rewrite.MemOrderChain

/-!
# Formal.Rewrite.MemTree2P — bdc's tree chain L .. L S with its store alone on RAM port B (research's t2p.patch,
BDC_MEM_TREE2P): the loads and the array at the token level (shard A, 2026-12-23, A120, research's on-call Q1 / Q3)

**Problem, plainly.** t2p.patch keeps a controller's loads on RAMB18 port A, serialized by one bd_arbiter, and puts its
one store alone on port B, with no arbiter between the store and the loads. The only things that order a store against
the loads are the chain (the store of iteration k starts after the last load of iteration k has completed, each load
after the one before it in the block) and each station's own order. Research asks whether A104's two-port lines
(`MemOrderChain.store_after_earlier_loads`, `no_collision_storeLast`) cover this emission exactly, or whether the model
has to be restated for a chain of three with two loads on one arbitrated port.

**Answer.** They cover it, and A104's model (`MemOrderChain.Acc2`) assumes LESS than the emission gives: it has no
"one access at a time" premise at all, on either port. Its premises are only: each access is an interval at its port
(`wf`), each station serves its iterations in order, each after its previous access finished (`station`), and accessor
p + 1 of iteration k starts after accessor p of iteration k finished (`chain`). The arbiter's exclusion between the two
loads is true of the emission but not used. So no premise has to be weakened ("one LOAD at a time" is not needed
either). What A104 did not state for the two-port chain is what the loads READ and what the array HOLDS; this file adds
both, over the same `Acc2`:

* `loads_sequential`: under `NoRAWLast2` (no load of iteration k reads a word the store of an earlier iteration
  writes), every load (q, k) with q + 1 < n overlaps no store to its word, and reads exactly what the sequential program
  reads (here: the array's value before the call, since no store before it in program order writes its word).
* `final_sequential`: with no premise on the addresses, the array after the stores of iterations 0 .. N - 1 have landed
  is the sequential one (the store station is in order, so "landed last" is "last in program order").
* `storeNotLast_collides_2p` (negative control, Q3): L S L on two ports, with no RAW and no WAW at any distance (all
  that Dynamatic's `handshake.deps` records), meets every station and chain premise, and yet the store of iteration 1
  overlaps the trailing load of iteration 0 at the same word. So the "store last" clause stays necessary with the store
  on port B, exactly as on one port (`MemOrderChain.war_storeNotLast`); bdc's [load, load, store] check already implies
  it.

**What "finished" means.** As in MemOrder2 and A104: the station's completion. That port A's read is over, in the
RAMB18's sense, before port B's write clock rises is the collision race (UG473's 3000 ps window), which is A120's Q2 and
`Formal/Signoff/Collide.lean`, not this file.

**Not shown:** that bdc's stations, the arbiter and the TOKLINK pipe behave as `Acc2.Kept` says (bdc/mem.py's design,
trusted as in A104); that Dynamatic's no-deps marks are right and give `NoRAWLast2` for test_memory_10 / 18 (read from
the C, outside Lean); the host slot (never concurrent with the kernel: the bench); liveness; timing; gates.
-/

namespace Formal.Rewrite.MemTree2P

open Formal.Rewrite.MemOrderChain

/-- The chain's accesses on two ports (A104's `Acc2`: accessor p of iteration k on `[s p k, e p k]` at word `a p k`;
accessor n - 1 is the store, on port B; the others are loads, on port A) and the store's value in iteration k. -/
structure T2 where
  A : Acc2
  d : Nat → Nat

/-- What load (q, k) reads when the ports serve the accesses at the times of `T`: if no store to its word overlaps it,
the value of the store to its word that finished last before the load started, or the array's value before the call.
(If a store to its word overlaps it, the RAM's output is undefined and `Reads` holds for no value.) -/
def Reads (T : T2) (init : Nat → Nat) (q k v : Nat) : Prop :=
  (∀ j, T.A.a (T.A.n - 1) j = T.A.a q k →
      ¬ (T.A.s (T.A.n - 1) j ≤ T.A.e q k ∧ T.A.s q k ≤ T.A.e (T.A.n - 1) j)) ∧
  ((∃ j, T.A.a (T.A.n - 1) j = T.A.a q k ∧ T.A.e (T.A.n - 1) j < T.A.s q k ∧
      (∀ j', T.A.a (T.A.n - 1) j' = T.A.a q k → T.A.e (T.A.n - 1) j' < T.A.s q k →
        T.A.e (T.A.n - 1) j' ≤ T.A.e (T.A.n - 1) j) ∧ v = T.d j) ∨
   ((∀ j, T.A.a (T.A.n - 1) j = T.A.a q k → ¬ T.A.e (T.A.n - 1) j < T.A.s q k) ∧ v = init (T.A.a q k)))

/-- What load (q, k) reads in the sequential program: the store is the last accessor of its iteration, so the stores
before (q, k) in program order are those of iterations j < k; the value of the last of them to its word, or the
array's value before the call. -/
def SeqReads (T : T2) (init : Nat → Nat) (q k v : Nat) : Prop :=
  (∃ j, j < k ∧ T.A.a (T.A.n - 1) j = T.A.a q k ∧
      (∀ j', j' < k → T.A.a (T.A.n - 1) j' = T.A.a q k → j' ≤ j) ∧ v = T.d j) ∨
  ((∀ j, j < k → T.A.a (T.A.n - 1) j ≠ T.A.a q k) ∧ v = init (T.A.a q k))

/-- Every store to load (q, k)'s word starts after that load has finished (from A104's `store_after_earlier_loads`). -/
theorem store_after (T : T2) (h : T.A.Kept) (hr : NoRAWLast2 T.A) (q k j : Nat) (hq : q + 1 < T.A.n)
    (ha : T.A.a (T.A.n - 1) j = T.A.a q k) : T.A.e q k < T.A.s (T.A.n - 1) j := by
  rcases Nat.lt_or_ge j k with hjk | hkj
  · exact absurd ha (hr q j k hq hjk)
  · exact store_after_earlier_loads T.A h q j k hq hkj

/-- **The loads read the sequential values on two ports**, however the two ports overlap, for any chain length n,
any number of loads on port A (arbitrated or not), any TOKLINK / OPLINK depth. -/
theorem loads_sequential (T : T2) (h : T.A.Kept) (hr : NoRAWLast2 T.A) (init : Nat → Nat) (q k v : Nat)
    (hq : q + 1 < T.A.n) : Reads T init q k v ↔ SeqReads T init q k v := by
  have hafter := fun j ha => store_after T h hr q k j hq ha
  have hnone : ∀ j, T.A.a (T.A.n - 1) j = T.A.a q k → ¬ T.A.e (T.A.n - 1) j < T.A.s q k := by
    intro j ha hlt
    have h1 := hafter j ha
    have h2 := h.wf (T.A.n - 1) j (by omega)
    have h3 := h.wf q k (by omega)
    omega
  constructor
  · rintro ⟨_, (⟨j, ha, hlt, _, _⟩ | ⟨_, hv⟩)⟩
    · exact absurd hlt (hnone j ha)
    · exact Or.inr ⟨fun j hj => hr q j k hq hj, hv⟩
  · intro hs
    refine ⟨fun j ha => ?_, Or.inr ⟨hnone, ?_⟩⟩
    · have := hafter j ha; omega
    · rcases hs with ⟨j, hj, ha, _, _⟩ | ⟨_, hv⟩
      · exact absurd ha (hr q j k hq hj)
      · exact hv

/-- The array at word `x` after the stores of iterations 0 .. N - 1 have landed, by landing order: the value of the
store to `x` that finished last, or the value before the call. -/
def Final (T : T2) (init : Nat → Nat) (N x v : Nat) : Prop :=
  (∃ j, j < N ∧ T.A.a (T.A.n - 1) j = x ∧
      (∀ j', j' < N → T.A.a (T.A.n - 1) j' = x → T.A.e (T.A.n - 1) j' ≤ T.A.e (T.A.n - 1) j) ∧ v = T.d j) ∨
  ((∀ j, j < N → T.A.a (T.A.n - 1) j ≠ x) ∧ v = init x)

/-- ... and in the sequential program: the last store to `x` in program order. -/
def SeqFinal (T : T2) (init : Nat → Nat) (N x v : Nat) : Prop :=
  (∃ j, j < N ∧ T.A.a (T.A.n - 1) j = x ∧ (∀ j', j' < N → T.A.a (T.A.n - 1) j' = x → j' ≤ j) ∧ v = T.d j) ∨
  ((∀ j, j < N → T.A.a (T.A.n - 1) j ≠ x) ∧ v = init x)

/-- The store station's completions are in program order. -/
theorem store_end_le_iff (T : T2) (h : T.A.Kept) (hn : 0 < T.A.n) (j' j : Nat) :
    T.A.e (T.A.n - 1) j' ≤ T.A.e (T.A.n - 1) j ↔ j' ≤ j := by
  constructor
  · intro hle
    rcases Nat.lt_or_ge j j' with hc | hc
    · have h1 := h.station (T.A.n - 1) j j' (by omega) hc
      have h2 := h.wf (T.A.n - 1) j' (by omega)
      omega
    · exact hc
  · intro hle
    rcases Nat.lt_or_eq_of_le hle with hlt | heq
    · have h1 := h.station (T.A.n - 1) j' j (by omega) hlt
      have h2 := h.wf (T.A.n - 1) j (by omega)
      omega
    · subst heq; exact Nat.le_refl _

/-- **The array is the sequential one** after any number of iterations, with no premise on the addresses: one store
station, in order, on port B. -/
theorem final_sequential (T : T2) (h : T.A.Kept) (hn : 0 < T.A.n) (init : Nat → Nat) (N x v : Nat) :
    Final T init N x v ↔ SeqFinal T init N x v := by
  constructor
  · rintro (⟨j, hj, ha, hmax, hv⟩ | hnone)
    · exact Or.inl ⟨j, hj, ha, fun j' hj' ha' => (store_end_le_iff T h hn j' j).1 (hmax j' hj' ha'), hv⟩
    · exact Or.inr hnone
  · rintro (⟨j, hj, ha, hmax, hv⟩ | hnone)
    · exact Or.inl ⟨j, hj, ha, fun j' hj' ha' => (store_end_le_iff T h hn j' j).2 (hmax j' hj' ha'), hv⟩
    · exact Or.inr hnone

/-- No load of the chain overlaps a store to its word (A104's `no_collision_storeLast`, restated over `T2`). -/
theorem no_collision (T : T2) (h : T.A.Kept) (hr : NoRAWLast2 T.A) (q k j : Nat) (hq : q + 1 < T.A.n)
    (ha : T.A.a (T.A.n - 1) j = T.A.a q k) :
    ¬ (T.A.s (T.A.n - 1) j ≤ T.A.e q k ∧ T.A.s q k ≤ T.A.e (T.A.n - 1) j) :=
  no_collision_storeLast T.A h hr q j k hq ha

/-! ## Negative control (Q3): the store not last, on two ports -/

/-- A chain whose stores may sit anywhere (`st p`), on two ports: the same premises as `Acc2.Kept`. -/
structure G2 where
  n : Nat
  st : Nat → Bool
  s : Nat → Nat → Nat
  e : Nat → Nat → Nat
  a : Nat → Nat → Nat

structure G2.Kept (G : G2) : Prop where
  wf      : ∀ p k, p < G.n → G.s p k ≤ G.e p k
  station : ∀ p j k, p < G.n → j < k → G.e p j < G.s p k
  chain   : ∀ p k, p + 1 < G.n → G.e p k < G.s (p + 1) k

/-- Dynamatic's marks: no read-after-write (a load after a store in program order, same word) and no write-after-write
(two stores, same word), at any distance. Write-after-read is not recorded. -/
def G2.DynNoDeps (G : G2) : Prop :=
  (∀ p q j k, p < G.n → q < G.n → G.st p = true → G.st q = false → G.n * j + p < G.n * k + q → G.a p j ≠ G.a q k) ∧
  (∀ p q j k, p < G.n → q < G.n → G.st p = true → G.st q = true → (p, j) ≠ (q, k) → G.a p j ≠ G.a q k)

/-- L S L: load 0 of iteration k on `[20k, 20k + 1]` at word 3k (never written), the store on `[20k + 2, 20k + 15]` at
word 3k + 1, the trailing load on `[20k + 16, 20k + 30]` at word 3k + 4 (the NEXT iteration's store word). -/
def ceLSL : G2 :=
  ⟨3, fun p => p == 1,
   fun p k => if p = 0 then 20 * k else if p = 1 then 20 * k + 2 else 20 * k + 16,
   fun p k => if p = 0 then 20 * k + 1 else if p = 1 then 20 * k + 15 else 20 * k + 30,
   fun p k => if p = 0 then 3 * k else if p = 1 then 3 * k + 1 else 3 * k + 4⟩

/-- **The store not last collides on two ports, under Dynamatic's marks.** `ceLSL` meets every station and chain
premise and `DynNoDeps`, and the store of iteration 1 (`[22, 35]`, word 4) overlaps the trailing load of iteration 0
(`[16, 30]`, word 4). -/
theorem storeNotLast_collides_2p :
    ceLSL.Kept ∧ ceLSL.DynNoDeps ∧ ceLSL.st 1 = true ∧ ceLSL.st 2 = false ∧
    ceLSL.a 1 1 = ceLSL.a 2 0 ∧ ceLSL.s 1 1 ≤ ceLSL.e 2 0 ∧ ceLSL.s 2 0 ≤ ceLSL.e 1 1 := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, rfl, rfl, rfl, by decide, by decide⟩
  · intro p k hp
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by simp only [ceLSL] at hp; omega) with h | h | h <;> subst h <;>
      simp [ceLSL]
  · intro p j k hp hjk
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by simp only [ceLSL] at hp; omega) with h | h | h <;> subst h <;>
      simp [ceLSL] <;> omega
  · intro p k hp
    rcases (show p = 0 ∨ p = 1 by simp only [ceLSL] at hp; omega) with h | h <;> subst h <;>
      simp [ceLSL] <;> omega
  · intro p q j k hp hq hsp hsq hpos
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by simp only [ceLSL] at hp; omega) with h | h | h <;> subst h <;>
      rcases (show q = 0 ∨ q = 1 ∨ q = 2 by simp only [ceLSL] at hq; omega) with h' | h' | h' <;> subst h' <;>
      simp [ceLSL] at hsp hsq hpos ⊢ <;> omega
  · intro p q j k hp hq hsp hsq hne
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by simp only [ceLSL] at hp; omega) with h | h | h <;> subst h <;>
      rcases (show q = 0 ∨ q = 1 ∨ q = 2 by simp only [ceLSL] at hq; omega) with h' | h' | h' <;> subst h' <;>
      simp [ceLSL] at hsp hsq hne ⊢ <;> omega

end Formal.Rewrite.MemTree2P
