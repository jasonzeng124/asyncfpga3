/-!
# Formal.Rewrite.MemOrderChain — a block chain of n accessors on one arbitrated port (bdc's arbiter tree), with any
token links latched: which accesses may the port take out of program order, and when do the loads and the array stay
sequential? (shard A, 2026-12-22, research's on-call ask of 03:48 UTC, valslow M3)

**Problem, plainly.** A controller with three or more accessors gets bdc's arbiter tree. Within one block its accessors
are chained in program order: accessor p + 1's program-order token is accessor p's completion (bdc/emit.py, `elif tree:`
and the chain links after it). Research wants, for a chain L .. L S (loads first, the store last, every accessor
`mem_interface<MC>` with no `handshake.deps`), to put BDC_MEM_TOKLINK's latch on the token into S and
BDC_STORE_OPLINK's link stages on S's operands, as an LS pair gets. With those, a load of iteration k + 1 may reach the
port before the store of iteration k. Is that still sound with two loads before the store, and what condition does bdc
have to check?

**What the stations keep** (`Acc.Kept`; bdc/mem.py: a station serves one access at a time, its operands and its token
released at its own port-quiet; a latch on a token only removes waiting, it never reorders a channel):
* each accessor's station serves its iterations in order (`station`);
* accessor p + 1 of iteration k reaches the port after accessor p of iteration k (`chain`): its token is p's k-th
  completion, through a latch or not;
* the port grants one access at a time (`distinct`: the arbiter tree).
Nothing else is assumed: in particular nothing about how far ahead a latched link lets a station run, so the model
covers TOKLINK at any depth, latches on any of the chain's links, and OPLINK.

**Proved** (any n, any number of iterations, any addresses and data, any times meeting `Kept`):
* `only_reorder`: if the port serves access (q, k) before (p, j) although (p, j) comes first in program order, then
  j < k and q < p: an EARLIER-in-the-block accessor of a LATER iteration passes a later-in-the-block accessor of an
  earlier iteration. No other pair can swap.
* `loads_sequential` / `final_sequential`: if no such swappable pair with a store in it touches one word
  (`NoSwapDep`), every load reads what it reads in the sequential program, and the array after any number of
  iterations is the sequential one.
* `storeLast_noSwapDep`: for a chain whose only store is its last accessor (L .. L S), `NoSwapDep` is exactly "no
  read-after-write across iterations" from the store to any load (`NoRAWLast`). So `loads_sequential_storeLast` and
  `final_sequential_storeLast`: L .. L S is sound under no-RAW across iterations, the premise an LS pair needs.
* `loadsFirst_noSwapDep`: wider, for a chain with every load before every store (L .. L S .. S, any number of
  stores): Dynamatic's marks (`DynNoDeps`: no RAW, no WAW) give `NoSwapDep`; so `loads_sequential_loadsFirst` /
  `final_sequential_loadsFirst`.
* Two ports (the store on RAM port B, the loads on port A; `Acc2`): `store_after_earlier_loads` — under the chain, the
  store of iteration j starts after every load of iterations k ≤ j has finished, so with `NoRAWLast2` no load overlaps
  a store to its word at the RAM (`no_collision_storeLast`).

**Negative controls** (each a concrete schedule meeting `Kept`):
* `raw_reorders_chain`: L L S with one read-after-write across iterations: a load reads the old word while the
  sequential program reads the stored one. The no-RAW premise is needed.
* `war_storeNotLast`: L S L (a load after the store: neither StoreLast nor LoadsFirst) with no RAW and no WAW at any distance (`DynNoDeps`: all that
  Dynamatic's `handshake.deps` records; it does not record write-after-read), yet the trailing load of iteration 0 reads
  the word the store of iteration 1 writes. So Dynamatic's marks do not vouch for a chain with a load after its store;
  "the store is last" is a structural condition bdc has to check itself.
* `nochain_reorders`: L L S with the chain dropped (research's BDC_TREE_NEG=nochain): the store of iteration 0 passes
  its own iteration's load of the same word (a write-after-read within one iteration).

**Not shown:**
* That bdc's stations and links behave as `Kept` says (bdc/mem.py's design; the tree's chain is bdc/emit.py's), and
  that a block's accessors on the controller's operand list are in program order (Dynamatic's port order, which bdc's
  existing chain already rests on).
* That Dynamatic's analysis is right when it marks the accessors MC with no `deps`, and that this implies `NoRAWLast`
  for the kernel (argued per kernel from the C source, outside Lean).
* Liveness (that the latched tree cannot deadlock); anything about timing or gates (the token level only); that the
  data path computes the sequential results from sequential loads (Kahn's argument, as in MemOrder).
* Accessors of the controller in other blocks (not chained to this block): this file is about one block's chain.
-/

namespace Formal.Rewrite.MemOrderChain

/-- One block's chain of `n` accessors on one controller, in program order p = 0 .. n - 1 (`st p`: accessor p is a
store). Iteration k's access by accessor p is served at step `t p k`, at word `a p k`, writing `d p k` if a store. -/
structure Acc where
  n  : Nat
  st : Nat → Bool
  t  : Nat → Nat → Nat
  a  : Nat → Nat → Nat
  d  : Nat → Nat → Nat

/-- What the stations keep: each station in order, the chain within an iteration, one access at a time. -/
structure Acc.Kept (A : Acc) : Prop where
  station  : ∀ p j k, p < A.n → j < k → A.t p j < A.t p k
  chain    : ∀ p k, p + 1 < A.n → A.t p k < A.t (p + 1) k
  distinct : ∀ p q j k, p < A.n → q < A.n → A.t p j = A.t q k → p = q ∧ j = k

/-- Program order: iteration k's accessor p is the (n k + p)-th access. -/
def Acc.pos (A : Acc) (p k : Nat) : Nat := A.n * k + p

theorem chain_lt (A : Acc) (h : A.Kept) (k : Nat) :
    ∀ d p, p + d + 1 < A.n → A.t p k < A.t (p + d + 1) k := by
  intro d
  induction d with
  | zero => intro p hp; exact h.chain p k (by omega)
  | succ d ih =>
    intro p hp
    have h1 := ih p (by omega)
    have h2 := h.chain (p + d + 1) k (by omega)
    have e : p + (d + 1) + 1 = p + d + 1 + 1 := by omega
    rw [e]; omega

theorem chain_le (A : Acc) (h : A.Kept) (k p q : Nat) (hpq : p ≤ q) (hq : q < A.n) :
    A.t p k ≤ A.t q k := by
  rcases Nat.lt_or_eq_of_le hpq with hlt | heq
  · have := chain_lt A h k (q - p - 1) p (by omega)
    have e : p + (q - p - 1) + 1 = q := by omega
    rw [e] at this; omega
  · subst heq; exact Nat.le_refl _

theorem pos_lt_of_iter (A : Acc) (p q j k : Nat) (hp : p < A.n) (hjk : j < k) :
    A.pos p j < A.pos q k := by
  unfold Acc.pos
  have hm : A.n * (j + 1) ≤ A.n * k := Nat.mul_le_mul_left A.n (by omega)
  rw [Nat.mul_succ] at hm
  generalize A.n * j = x at *
  generalize A.n * k = y at *
  omega

theorem pos_lt_iff (A : Acc) (p q j k : Nat) (hp : p < A.n) (hq : q < A.n) :
    A.pos p j < A.pos q k ↔ j < k ∨ (j = k ∧ p < q) := by
  constructor
  · intro h
    rcases Nat.lt_trichotomy j k with hjk | hjk | hjk
    · exact Or.inl hjk
    · subst hjk; unfold Acc.pos at h; exact Or.inr ⟨rfl, by omega⟩
    · have := pos_lt_of_iter A q p k j hq hjk; omega
  · rintro (hjk | ⟨rfl, hpq⟩)
    · exact pos_lt_of_iter A p q j k hp hjk
    · unfold Acc.pos; omega

theorem pos_inj (A : Acc) (p q j k : Nat) (hp : p < A.n) (hq : q < A.n) (he : A.pos p j = A.pos q k) :
    p = q ∧ j = k := by
  rcases Nat.lt_trichotomy j k with hjk | hjk | hjk
  · have := pos_lt_of_iter A p q j k hp hjk; omega
  · subst hjk; unfold Acc.pos at he; exact ⟨by omega, rfl⟩
  · have := pos_lt_of_iter A q p k j hq hjk; omega

/-- **The only reorders.** If (p, j) comes before (q, k) in program order but the port serves (q, k) first, then (q, k)
is an earlier-in-the-block accessor (q < p) of a later iteration (j < k). -/
theorem only_reorder (A : Acc) (h : A.Kept) (p q j k : Nat) (hp : p < A.n) (hq : q < A.n)
    (hpos : A.pos p j < A.pos q k) (ht : A.t q k < A.t p j) : j < k ∧ q < p := by
  rcases (pos_lt_iff A p q j k hp hq).1 hpos with hjk | ⟨rfl, hpq⟩
  · refine ⟨hjk, ?_⟩
    rcases Nat.lt_or_ge q p with hqp | hpq
    · exact hqp
    · have h1 := h.station p j k hp hjk
      have h2 := chain_le A h k p q hpq hq
      omega
  · have := chain_le A h j p q (Nat.le_of_lt hpq) hq; omega

/-- No swappable pair with a store in it touches one word: for a later-in-the-block accessor p of iteration j and an
earlier one q of a later iteration k, if either is a store, their words differ. -/
def NoSwapDep (A : Acc) : Prop :=
  ∀ p q j k, p < A.n → q < p → j < k → (A.st p = true ∨ A.st q = true) → A.a p j ≠ A.a q k

/-- Served order and program order agree on any two distinct accesses to one word with a store among them. -/
theorem order_agree (A : Acc) (h : A.Kept) (hd : NoSwapDep A) (p q j k : Nat) (hp : p < A.n) (hq : q < A.n)
    (hne : ¬ (p = q ∧ j = k)) (ha : A.a p j = A.a q k) (hs : A.st p = true ∨ A.st q = true) :
    A.t p j < A.t q k ↔ A.pos p j < A.pos q k := by
  constructor
  · intro ht
    rcases Nat.lt_or_ge (A.pos p j) (A.pos q k) with hlt | hge
    · exact hlt
    · rcases Nat.lt_or_eq_of_le hge with hlt | heq
      · obtain ⟨hkj, hpq⟩ := only_reorder A h q p k j hq hp hlt ht
        exact absurd ha.symm (hd q p k j hq hpq hkj (hs.symm))
      · exact absurd (pos_inj A p q j k hp hq heq.symm) hne
  · intro hpos
    rcases Nat.lt_or_ge (A.t p j) (A.t q k) with hlt | hge
    · exact hlt
    · rcases Nat.lt_or_eq_of_le hge with hlt | heq
      · obtain ⟨hjk, hqp⟩ := only_reorder A h p q j k hp hq hpos hlt
        exact absurd ha (hd p q j k hp hqp hjk hs)
      · exact absurd (h.distinct p q j k hp hq heq.symm) hne

/-- The same for ≤, on two accesses to one word with a store among them (equal or not). -/
theorem le_agree (A : Acc) (h : A.Kept) (hd : NoSwapDep A) (p q j k : Nat) (hp : p < A.n) (hq : q < A.n)
    (ha : A.a p j = A.a q k) (hs : A.st p = true ∨ A.st q = true) :
    A.t p j ≤ A.t q k ↔ A.pos p j ≤ A.pos q k := by
  by_cases he : p = q ∧ j = k
  · obtain ⟨rfl, rfl⟩ := he; exact ⟨fun _ => Nat.le_refl _, fun _ => Nat.le_refl _⟩
  · have hlt := order_agree A h hd p q j k hp hq he ha hs
    have htne : A.t p j ≠ A.t q k := fun e => he (h.distinct p q j k hp hq e)
    have hpne : A.pos p j ≠ A.pos q k := fun e => he (pos_inj A p q j k hp hq e)
    constructor
    · intro hle; exact Nat.le_of_lt (hlt.1 (Nat.lt_of_le_of_ne hle htne))
    · intro hle; exact Nat.le_of_lt (hlt.2 (Nat.lt_of_le_of_ne hle hpne))

/-- What the load (q, k) reads when the port serves accesses at the times of `A`: the value of the store to its word
served last before it, or the array's value before the call (`init`). -/
def Reads (A : Acc) (init : Nat → Nat) (q k v : Nat) : Prop :=
  (∃ p j, p < A.n ∧ A.st p = true ∧ A.a p j = A.a q k ∧ A.t p j < A.t q k ∧
      (∀ p' j', p' < A.n → A.st p' = true → A.a p' j' = A.a q k → A.t p' j' < A.t q k →
        A.t p' j' ≤ A.t p j) ∧ v = A.d p j) ∨
  ((∀ p j, p < A.n → A.st p = true → A.a p j = A.a q k → ¬ A.t p j < A.t q k) ∧ v = init (A.a q k))

/-- What it reads in the sequential program: the value of the last store to its word before it in program order, or
`init`. -/
def SeqReads (A : Acc) (init : Nat → Nat) (q k v : Nat) : Prop :=
  (∃ p j, p < A.n ∧ A.st p = true ∧ A.a p j = A.a q k ∧ A.pos p j < A.pos q k ∧
      (∀ p' j', p' < A.n → A.st p' = true → A.a p' j' = A.a q k → A.pos p' j' < A.pos q k →
        A.pos p' j' ≤ A.pos p j) ∧ v = A.d p j) ∨
  ((∀ p j, p < A.n → A.st p = true → A.a p j = A.a q k → ¬ A.pos p j < A.pos q k) ∧ v = init (A.a q k))

/-- **Loads read the sequential values** whenever no swappable pair with a store touches one word. -/
theorem loads_sequential (A : Acc) (h : A.Kept) (hd : NoSwapDep A) (init : Nat → Nat) (q k v : Nat)
    (hq : q < A.n) (hl : A.st q = false) : Reads A init q k v ↔ SeqReads A init q k v := by
  -- a store and this load are never the same access
  have hne : ∀ p j, A.st p = true → ¬ (p = q ∧ j = k) := by
    rintro p j hsp ⟨rfl, rfl⟩; rw [hl] at hsp; exact Bool.false_ne_true hsp
  have lt_ag : ∀ p j, p < A.n → A.st p = true → A.a p j = A.a q k →
      (A.t p j < A.t q k ↔ A.pos p j < A.pos q k) := fun p j hp hsp ha =>
    order_agree A h hd p q j k hp hq (hne p j hsp) ha (Or.inl hsp)
  have le_ag : ∀ p j p' j', p < A.n → p' < A.n → A.st p' = true → A.a p' j' = A.a q k → A.a p j = A.a q k →
      (A.t p' j' ≤ A.t p j ↔ A.pos p' j' ≤ A.pos p j) := fun p j p' j' hp hp' hsp' ha' ha =>
    le_agree A h hd p' p j' j hp' hp (ha'.trans ha.symm) (Or.inl hsp')
  constructor
  · rintro (⟨p, j, hp, hsp, ha, hlt, hm, hv⟩ | ⟨hn, hv⟩)
    · refine Or.inl ⟨p, j, hp, hsp, ha, (lt_ag p j hp hsp ha).1 hlt, fun p' j' hp' hsp' ha' hlt' => ?_, hv⟩
      exact (le_ag p j p' j' hp hp' hsp' ha' ha).1 (hm p' j' hp' hsp' ha' ((lt_ag p' j' hp' hsp' ha').2 hlt'))
    · exact Or.inr ⟨fun p j hp hsp ha hlt => hn p j hp hsp ha ((lt_ag p j hp hsp ha).2 hlt), hv⟩
  · rintro (⟨p, j, hp, hsp, ha, hlt, hm, hv⟩ | ⟨hn, hv⟩)
    · refine Or.inl ⟨p, j, hp, hsp, ha, (lt_ag p j hp hsp ha).2 hlt, fun p' j' hp' hsp' ha' hlt' => ?_, hv⟩
      exact (le_ag p j p' j' hp hp' hsp' ha' ha).2 (hm p' j' hp' hsp' ha' ((lt_ag p' j' hp' hsp' ha').1 hlt'))
    · exact Or.inr ⟨fun p j hp hsp ha hlt => hn p j hp hsp ha ((lt_ag p j hp hsp ha).1 hlt), hv⟩

/-- What the array holds at word `x` after the first N iterations' stores, by landing order: the store to `x` served
last, or `init x`. -/
def Final (A : Acc) (init : Nat → Nat) (N x v : Nat) : Prop :=
  (∃ p j, p < A.n ∧ A.st p = true ∧ j < N ∧ A.a p j = x ∧
      (∀ p' j', p' < A.n → A.st p' = true → j' < N → A.a p' j' = x → A.t p' j' ≤ A.t p j) ∧ v = A.d p j) ∨
  ((∀ p j, p < A.n → A.st p = true → j < N → A.a p j ≠ x) ∧ v = init x)

/-- ... and in the sequential program: the last store to `x` in program order. -/
def SeqFinal (A : Acc) (init : Nat → Nat) (N x v : Nat) : Prop :=
  (∃ p j, p < A.n ∧ A.st p = true ∧ j < N ∧ A.a p j = x ∧
      (∀ p' j', p' < A.n → A.st p' = true → j' < N → A.a p' j' = x → A.pos p' j' ≤ A.pos p j) ∧ v = A.d p j) ∨
  ((∀ p j, p < A.n → A.st p = true → j < N → A.a p j ≠ x) ∧ v = init x)

/-- **The array is program order's** whenever no swappable pair of stores writes one word. -/
theorem final_sequential (A : Acc) (h : A.Kept) (hd : NoSwapDep A) (init : Nat → Nat) (N x v : Nat) :
    Final A init N x v ↔ SeqFinal A init N x v := by
  have le_ag : ∀ p j p' j', p < A.n → p' < A.n → A.st p' = true → A.a p' j' = x → A.a p j = x →
      (A.t p' j' ≤ A.t p j ↔ A.pos p' j' ≤ A.pos p j) := fun p j p' j' hp hp' hsp' ha' ha =>
    le_agree A h hd p' p j' j hp' hp (ha'.trans ha.symm) (Or.inl hsp')
  constructor
  · rintro (⟨p, j, hp, hsp, hj, ha, hm, hv⟩ | hz)
    · exact Or.inl ⟨p, j, hp, hsp, hj, ha, fun p' j' hp' hsp' hj' ha' =>
        (le_ag p j p' j' hp hp' hsp' ha' ha).1 (hm p' j' hp' hsp' hj' ha'), hv⟩
    · exact Or.inr hz
  · rintro (⟨p, j, hp, hsp, hj, ha, hm, hv⟩ | hz)
    · exact Or.inl ⟨p, j, hp, hsp, hj, ha, fun p' j' hp' hsp' hj' ha' =>
        (le_ag p j p' j' hp hp' hsp' ha' ha).2 (hm p' j' hp' hsp' hj' ha'), hv⟩
    · exact Or.inr hz

/-! ## The chain research asks about: loads first, one store, last (L .. L S) -/

/-- The chain's only store is its last accessor. -/
def StoreLast (A : Acc) : Prop := ∀ p, p < A.n → (A.st p = true ↔ p + 1 = A.n)

/-- No read-after-write across iterations from the store (accessor n - 1) to any load: no load of iteration k reads a
word the store of an earlier iteration j < k writes. -/
def NoRAWLast (A : Acc) : Prop := ∀ q j k, q + 1 < A.n → j < k → A.a (A.n - 1) j ≠ A.a q k

/-- For L .. L S, `NoSwapDep` is no read-after-write across iterations. -/
theorem storeLast_noSwapDep (A : Acc) (hs : StoreLast A) (hr : NoRAWLast A) : NoSwapDep A := by
  intro p q j k hp hqp hjk hst
  rcases hst with hsp | hsq
  · have e : p + 1 = A.n := (hs p hp).1 hsp
    have e2 : p = A.n - 1 := by omega
    subst e2
    exact hr q j k (by omega) hjk
  · have := (hs q (by omega)).1 hsq; omega

theorem loads_sequential_storeLast (A : Acc) (h : A.Kept) (hs : StoreLast A) (hr : NoRAWLast A)
    (init : Nat → Nat) (q k v : Nat) (hq : q + 1 < A.n) : Reads A init q k v ↔ SeqReads A init q k v := by
  have hl : A.st q = false := by
    cases e : A.st q with
    | false => rfl
    | true => have := (hs q (by omega)).1 e; omega
  exact loads_sequential A h (storeLast_noSwapDep A hs hr) init q k v (by omega) hl

theorem final_sequential_storeLast (A : Acc) (h : A.Kept) (hs : StoreLast A) (hr : NoRAWLast A)
    (init : Nat → Nat) (N x v : Nat) : Final A init N x v ↔ SeqFinal A init N x v :=
  final_sequential A h (storeLast_noSwapDep A hs hr) init N x v

/-! ## The wider shape: every load of the block before every store (L .. L S .. S), under Dynamatic's marks -/

/-- Once the chain has reached a store, every later accessor is a store: no load after a store. -/
def LoadsFirst (A : Acc) : Prop := ∀ q p, q < p → p < A.n → A.st q = true → A.st p = true

/-- What Dynamatic's `handshake.deps` records (RAW and WAW, at every distance; include/dynamatic/Support/
MemoryDependency.h: "destination op of RAW and WAW dependencies"), absent: no store writes a word a load after it in
program order reads, and no two distinct stores write one word. It does not record write-after-read. -/
def DynNoDeps (A : Acc) : Prop :=
  (∀ p j q k, p < A.n → q < A.n → A.st p = true → A.st q = false → A.pos p j < A.pos q k → A.a p j ≠ A.a q k) ∧
  (∀ p j q k, p < A.n → q < A.n → A.st p = true → A.st q = true → ¬ (p = q ∧ j = k) → A.a p j ≠ A.a q k)

/-- **With no load after a store, Dynamatic's marks give `NoSwapDep`.** So any chain L .. L S .. S (any number of
stores, all after the loads) is sound on one arbitrated port when every accessor is MC with no deps. -/
theorem loadsFirst_noSwapDep (A : Acc) (hl : LoadsFirst A) (hd : DynNoDeps A) : NoSwapDep A := by
  intro p q j k hp hqp hjk hst
  have hq : q < A.n := by omega
  cases hsq : A.st q with
  | true =>
    have hsp : A.st p = true := hl q p hqp hp hsq
    exact hd.2 p j q k hp hq hsp hsq (fun ⟨e, _⟩ => by omega)
  | false =>
    have hsp : A.st p = true := by
      rcases hst with h | h
      · exact h
      · rw [hsq] at h; exact absurd h Bool.false_ne_true
    exact hd.1 p j q k hp hq hsp hsq (pos_lt_of_iter A p q j k hp hjk)

theorem loads_sequential_loadsFirst (A : Acc) (h : A.Kept) (hl : LoadsFirst A) (hd : DynNoDeps A)
    (init : Nat → Nat) (q k v : Nat) (hq : q < A.n) (hlq : A.st q = false) :
    Reads A init q k v ↔ SeqReads A init q k v :=
  loads_sequential A h (loadsFirst_noSwapDep A hl hd) init q k v hq hlq

theorem final_sequential_loadsFirst (A : Acc) (h : A.Kept) (hl : LoadsFirst A) (hd : DynNoDeps A)
    (init : Nat → Nat) (N x v : Nat) : Final A init N x v ↔ SeqFinal A init N x v :=
  final_sequential A h (loadsFirst_noSwapDep A hl hd) init N x v

/-! ## Two ports: the loads on RAM port A, the store on port B (no arbiter between them) -/

/-- Access intervals: accessor p of iteration k occupies its port on `[s p k, e p k]`. -/
structure Acc2 where
  n : Nat
  s : Nat → Nat → Nat
  e : Nat → Nat → Nat
  a : Nat → Nat → Nat

/-- Each access after the previous one of its station has finished; accessor p + 1 of iteration k after accessor p of
iteration k has finished. No premise relates the two ports otherwise. -/
structure Acc2.Kept (A : Acc2) : Prop where
  wf      : ∀ p k, p < A.n → A.s p k ≤ A.e p k
  station : ∀ p j k, p < A.n → j < k → A.e p j < A.s p k
  chain   : ∀ p k, p + 1 < A.n → A.e p k < A.s (p + 1) k

/-- No load reads a word the store (accessor n - 1) of an earlier iteration writes. -/
def NoRAWLast2 (A : Acc2) : Prop := ∀ q j k, q + 1 < A.n → j < k → A.a (A.n - 1) j ≠ A.a q k

theorem chain2_lt (A : Acc2) (h : A.Kept) (k : Nat) :
    ∀ d p, p + d + 1 < A.n → A.e p k < A.s (p + d + 1) k := by
  intro d
  induction d with
  | zero => intro p hp; exact h.chain p k (by omega)
  | succ d ih =>
    intro p hp
    have h1 := ih p (by omega)
    have h2 := h.wf (p + d + 1) k (by omega)
    have h3 := h.chain (p + d + 1) k (by omega)
    have e : p + (d + 1) + 1 = p + d + 1 + 1 := by omega
    rw [e]; omega

/-- **The store of iteration j starts after every load of iterations k ≤ j has finished.** -/
theorem store_after_earlier_loads (A : Acc2) (h : A.Kept) (q j k : Nat) (hq : q + 1 < A.n) (hkj : k ≤ j) :
    A.e q k < A.s (A.n - 1) j := by
  have h1 := chain2_lt A h k (A.n - 1 - q - 1) q (by omega)
  have e : q + (A.n - 1 - q - 1) + 1 = A.n - 1 := by omega
  rw [e] at h1
  rcases Nat.lt_or_eq_of_le hkj with hlt | heq
  · have h2 := h.station (A.n - 1) k j (by omega) hlt
    have h3 := h.wf (A.n - 1) k (by omega)
    omega
  · subst heq; exact h1

/-- **No collision at the RAM:** no load overlaps a store to its word. -/
theorem no_collision_storeLast (A : Acc2) (h : A.Kept) (hr : NoRAWLast2 A) (q j k : Nat) (hq : q + 1 < A.n)
    (ha : A.a (A.n - 1) j = A.a q k) : ¬ (A.s (A.n - 1) j ≤ A.e q k ∧ A.s q k ≤ A.e (A.n - 1) j) := by
  rcases Nat.lt_or_ge j k with hjk | hkj
  · exact absurd ha (hr q j k hq hjk)
  · have := store_after_earlier_loads A h q j k hq hkj; omega

/-! ## Negative controls -/

/-- L L S, every access on word 5 (a read-after-write across iterations), store value 7. Loads 0 / 1 at 3k / 3k + 1,
the store at 3k + 5: load 0 of iteration 1 (step 3) comes before the store of iteration 0 (step 5). -/
def ceRAW : Acc := ⟨3, fun p => p == 2, fun p k => if p = 0 then 3 * k else if p = 1 then 3 * k + 1 else 3 * k + 5,
  fun _ _ => 5, fun _ _ => 7⟩

theorem ceRAW_kept : ceRAW.Kept := by
  refine ⟨?_, ?_, ?_⟩
  · intro p j k hp hjk; simp only [ceRAW] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;> simp <;> omega
  · intro p k hp; simp only [ceRAW] at *
    rcases (show p = 0 ∨ p = 1 by omega) with rfl | rfl <;> simp <;> omega
  · intro p q j k hp hq he; simp only [ceRAW] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;>
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;> simp at he ⊢ <;> omega

theorem raw_reorders_chain :
    ceRAW.Kept ∧ StoreLast ceRAW ∧ ¬ NoRAWLast ceRAW ∧
    Reads ceRAW (fun _ => 0) 0 1 0 ∧ ¬ SeqReads ceRAW (fun _ => 0) 0 1 0 ∧ SeqReads ceRAW (fun _ => 0) 0 1 7 := by
  refine ⟨ceRAW_kept, ?_, ?_, ?_, ?_, ?_⟩
  · intro p hp; simp only [ceRAW] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;> simp
  · intro hr; exact hr 0 0 1 (by decide) (by decide) rfl
  · refine Or.inr ⟨fun p j hp hsp _ hlt => ?_, rfl⟩
    simp only [ceRAW] at hp hsp hlt
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl
    · simp at hsp
    · simp at hsp
    · simp at hlt; omega
  · rintro (⟨p, j, hp, hsp, _, _, _, hv⟩ | ⟨hn, _⟩)
    · simp only [ceRAW] at hv; omega
    · exact hn 2 0 (by decide) (by decide) rfl (by decide)
  · refine Or.inl ⟨2, 0, by decide, by decide, rfl, by decide, fun p' j' hp' hsp' _ hlt' => ?_, rfl⟩
    simp only [ceRAW, Acc.pos] at hp' hsp' hlt' ⊢
    rcases (show p' = 0 ∨ p' = 1 ∨ p' = 2 by omega) with rfl | rfl | rfl
    · simp at hsp'
    · simp at hsp'
    · omega

/-- L S L: load 0 reads word 1, the store of iteration k writes word 2k (value 7), the trailing load of iteration k
reads word 2k + 2 (a write-after-read at distance 1 against the next iteration's store). Steps 10k, 10k + 1,
10k + 15: the store of iteration 1 (step 11) passes the trailing load of iteration 0 (step 15). -/
def ceWAR : Acc := ⟨3, fun p => p == 1, fun p k => if p = 0 then 10 * k else if p = 1 then 10 * k + 1 else 10 * k + 15,
  fun p k => if p = 0 then 1 else if p = 1 then 2 * k else 2 * k + 2, fun _ _ => 7⟩

theorem ceWAR_kept : ceWAR.Kept := by
  refine ⟨?_, ?_, ?_⟩
  · intro p j k hp hjk; simp only [ceWAR] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;> simp <;> omega
  · intro p k hp; simp only [ceWAR] at *
    rcases (show p = 0 ∨ p = 1 by omega) with rfl | rfl <;> simp <;> omega
  · intro p q j k hp hq he; simp only [ceWAR] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;>
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;> simp at he ⊢ <;> omega

theorem war_storeNotLast :
    ceWAR.Kept ∧ DynNoDeps ceWAR ∧ ¬ StoreLast ceWAR ∧ ¬ LoadsFirst ceWAR ∧
    Reads ceWAR (fun _ => 0) 2 0 7 ∧ ¬ SeqReads ceWAR (fun _ => 0) 2 0 7 ∧ SeqReads ceWAR (fun _ => 0) 2 0 0 := by
  refine ⟨ceWAR_kept, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro p j q k hp hq hsp hsq hpos ha
    simp only [ceWAR, Acc.pos] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;> simp at hsp
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;> simp at hsq ha <;> omega
  · intro p j q k hp hq hsp hsq hne ha
    simp only [ceWAR] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;> simp at hsp
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;> simp at hsq ha
    exact hne ⟨rfl, by omega⟩
  · intro hs; have := (hs 1 (by decide)).1 (by decide); simp [ceWAR] at this
  · intro hl; have := hl 1 2 (by decide) (by decide) (by decide); simp [ceWAR] at this
  · refine Or.inl ⟨1, 1, by decide, by decide, rfl, by decide, fun p' j' hp' hsp' ha' hlt' => ?_, rfl⟩
    simp only [ceWAR] at hp' hsp' ha' hlt' ⊢
    rcases (show p' = 0 ∨ p' = 1 ∨ p' = 2 by omega) with rfl | rfl | rfl
    · simp at hsp'
    · simp at ha' hlt' ⊢ <;> omega
    · simp at hsp'
  · rintro (⟨p, j, hp, hsp, ha, hlt, _, hv⟩ | ⟨_, hv⟩)
    · simp only [ceWAR, Acc.pos] at hp hsp ha hlt
      rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl
      · simp at hsp
      · simp at ha hlt; omega
      · simp at hsp
    · simp at hv
  · refine Or.inr ⟨fun p j hp hsp ha hlt => ?_, rfl⟩
    simp only [ceWAR, Acc.pos] at hp hsp ha hlt
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl
    · simp at hsp
    · simp at ha hlt; omega
    · simp at hsp

/-- L L S with the chain dropped (BDC_TREE_NEG=nochain), the in-place shape a[i] = f(a[i], ..): load 0 of iteration k
and the store of iteration k on word 2k (value 7), load 1 on word 1. Store at 3k, loads at 3k + 1 / 3k + 2: every premise but `chain`
holds, and load 0 of iteration 0 reads the store's 7 instead of the old word. -/
def ceNC : Acc := ⟨3, fun p => p == 2, fun p k => if p = 0 then 3 * k + 1 else if p = 1 then 3 * k + 2 else 3 * k,
  fun p k => if p = 1 then 1 else 2 * k, fun _ _ => 7⟩

theorem nochain_reorders :
    (∀ p j k, p < ceNC.n → j < k → ceNC.t p j < ceNC.t p k) ∧
    (∀ p q j k, p < ceNC.n → q < ceNC.n → ceNC.t p j = ceNC.t q k → p = q ∧ j = k) ∧
    StoreLast ceNC ∧ NoRAWLast ceNC ∧ ¬ ceNC.Kept ∧
    Reads ceNC (fun _ => 0) 0 0 7 ∧ SeqReads ceNC (fun _ => 0) 0 0 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro p j k hp hjk; simp only [ceNC] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;> simp <;> omega
  · intro p q j k hp hq he; simp only [ceNC] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;>
    rcases (show q = 0 ∨ q = 1 ∨ q = 2 by omega) with rfl | rfl | rfl <;> simp at he ⊢ <;> omega
  · intro p hp; simp only [ceNC] at *
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl <;> simp
  · intro q j k hq hjk ha; simp only [ceNC] at *
    rcases (show q = 0 ∨ q = 1 by omega) with rfl | rfl <;> simp at ha <;> omega
  · intro h; have := h.chain 1 0 (by decide); simp [ceNC] at this
  · refine Or.inl ⟨2, 0, by decide, by decide, rfl, by decide, fun p' j' hp' hsp' ha' hlt' => ?_, rfl⟩
    simp only [ceNC] at hp' hsp' ha' hlt' ⊢
    rcases (show p' = 0 ∨ p' = 1 ∨ p' = 2 by omega) with rfl | rfl | rfl
    · simp at hsp'
    · simp at hsp'
    · simp at ha' hlt' ⊢; omega
  · refine Or.inr ⟨fun p j hp hsp ha hlt => ?_, rfl⟩
    simp only [ceNC, Acc.pos] at hp hsp ha hlt
    rcases (show p = 0 ∨ p = 1 ∨ p = 2 by omega) with rfl | rfl | rfl
    · simp at hsp
    · simp at hsp
    · simp at ha hlt <;> omega

end Formal.Rewrite.MemOrderChain
