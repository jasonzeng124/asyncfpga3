/-!
# Formal.Rewrite.Prefetch — research's loop-load prefetch, frontend step 4g (bdc/fe_prefetch.py; shard A, 2026-12-22,
research's on-call ask of 14:29 UTC)

**Problem, plainly.** In `for (l = C0; l < N; l++) if (F(a[row][l])) exit;` each trip loads a[row][l] and then
compares it, so the next trip's address waits for this trip's compare. Step 4g rewrites the two-block loop {H, T}:
* the preheader P loads a[row][C0];
* H carries the word in a phi `vv`, computes T's `l + 1` and `l + 1 < N` itself, and loads a[row][i] with
  `i = (l + 1 < N) ? l + 1 : l` (the next trip's word, or this trip's own when the loop ends here);
* every use of the old load reads `vv`; E1's reload of the same word (H its only predecessor) reads `vv`.
Research asks:
1. the same results, from the same branches, on every input on which the original is defined;
2. no new fault: every load the rewritten loop issues is inside %A's memory;
3. E1's reload may be replaced by `vv`;
4. (optional) the two load accessors on one controller.

**The model.** `Row V := Nat → Option V`: a[row][j] for the row the loop reads (the GEP's other indices are
loop-invariant, so one row), `none` where that address lies outside %A's memory (a fault: UB in LLVM). Memory is
read-only during the call (K0), so one function serves every load. The loop (`Loop`):
* `hb l v s`: H's instructions other than the load, from the index l, the word v and the other registers s: the
  registers after H and %f, or `none` (UB in H); the same function in both forms (only the load and T's add and compare
  move);
* `fT`: the value of %f that goes to T (the other goes to E1);
* `back l' s`: the other header phis on the back edge, from l' = l + 1 and the registers (T's pure, total code).
`orig` / `pf` run H at most `fuel` times. The index is a natural number. In the IR it is iW, with ult or slt: the code
refuses C0 >= N (fe_prefetch.py line 393) and N >= 2^(W-1) (N printed negative, line 310), so every l the loop reaches is in
[C0, N - 1]. Then l + 1 <= N < 2^(W-1): the W-bit add does not wrap (its nsw / nuw flags hold, no poison), ult and slt
agree with < on naturals, and zext = sext. That step is argued here, not in Lean.

**The premises:**
* `RowOK M dk`: if one word of the row's first dk is inside the memory, all dk are. bdc's memory for %A is
  memref<d0*...*dk>, a whole number of dk-word rows.
* N <= dk: condition B.
* C0 < N: the code's refusal.

**Proved** (no imports; axioms by #print axioms only propext / Quot.sound, or none):
* `pf_sound` / `pfRun_sound`: on every input and every fuel at which the original is not UB, the rewritten loop
  returns exactly the original's result: the same exit (E1 or E2), the same index, the same word, the same
  registers. Also the same number of H executions (`fuel` exhausted together). So it is never UB there: no new fault.
  [1, 2] The invariant (`pf_sound`'s premise `M l = some vv`): on entry to H with index l, `vv` is a[row][l].
* `pfRun_reads_range`: the rewritten loop reads no word of the row outside [C0, N), on EVERY input: two memories that
  agree on a[row][C0..N-1] give the same run. So bdc's memory port is never addressed outside the loop's own index
  range of that row, a subset of [0, dk). [2]
* `orig_e1_word` / `pf_e1_word`: when the loop leaves for E1 at index l with word v, a[row][l] = v, so E1's reload
  of that word (memory read-only) is v, and the rewritten loop hands E1 that same v. [3]
* Negative controls:
  * `ctl_neg1` (research's FE_PREFETCH_NEG=1: the prefetch index l in place of l + 1): a concrete row on which the
    original finds the element and the mutant leaves by the other exit;
  * `ctl_noguard` (FE_PREFETCH_NEG=noguard: index l + 1 always): a concrete row on which the original is defined
    and the mutant faults at a[row][N];
  * `ctl_noguard_answers` (the same mutant, the word past the row present): the same answer as the original, so
    only a bounds argument catches it;
  * `ctl_N_gt_dk` (condition B dropped, N > dk): the guarded rewrite faults on a row on which the original is
    defined.

**Not shown:**
* that fe_prefetch.py's text rewriting produces this form (research's opt-verify, and formal's differential,
  formal/tools-A/prefetch);
* the W-bit step above;
* Dynamatic's lowering and bdc ([4]): on read-only memory any order of the two accessors' reads returns the same words.
-/

namespace Formal.Rewrite.Prefetch

/-- The row the loop reads: `rd j` is a[row][j], `none` outside %A's memory. -/
abbrev Row (V : Type) := Nat → Option V

structure Loop (V S : Type) where
  C0   : Nat
  N    : Nat
  hb   : Nat → V → S → Option (S × Bool)
  fT   : Bool
  back : Nat → S → S

inductive Res (V S : Type) where
  /-- left H for E1 at index l: the word H compared, H's registers -/
  | e1 (l : Nat) (v : V) (s : S)
  /-- left T for E2 with T's `l + 1` and H's registers -/
  | e2 (l : Nat) (s : S)
  | ub
  | fuel

variable {V S : Type}

/-- The original loop: H loads a[row][l]. -/
def orig (M : Row V) (L : Loop V S) : Nat → Nat → S → Res V S
  | 0, _, _ => .fuel
  | n + 1, l, s =>
    match M l with
    | none => .ub
    | some v =>
      match L.hb l v s with
      | none => .ub
      | some (s', f) =>
        if f = L.fT then
          (if l + 1 < L.N then orig M L n (l + 1) (L.back (l + 1) s') else .e2 (l + 1) s')
        else .e1 l v s'

/-- The rewritten loop: H reads the carried word `vv` and loads a[row][(l + 1 < N) ? l + 1 : l]. -/
def pf (M : Row V) (L : Loop V S) : Nat → Nat → V → S → Res V S
  | 0, _, _, _ => .fuel
  | n + 1, l, vv, s =>
    match M (if l + 1 < L.N then l + 1 else l) with
    | none => .ub
    | some vn =>
      match L.hb l vv s with
      | none => .ub
      | some (s', f) =>
        if f = L.fT then
          (if l + 1 < L.N then pf M L n (l + 1) vn (L.back (l + 1) s') else .e2 (l + 1) s')
        else .e1 l vv s'

def origRun (M : Row V) (L : Loop V S) (fuel : Nat) (s0 : S) : Res V S := orig M L fuel L.C0 s0

/-- P's preload, then the loop. -/
def pfRun (M : Row V) (L : Loop V S) (fuel : Nat) (s0 : S) : Res V S :=
  match M L.C0 with
  | none => .ub
  | some v0 => pf M L fuel L.C0 v0 s0

/-- bdc's memory is a whole number of dk-word rows: if one of a row's dk words is inside it, all are. -/
def RowOK (M : Row V) (dk : Nat) : Prop :=
  ∀ j j' v, j < dk → j' < dk → M j = some v → ∃ v', M j' = some v'

/-- **The rewrite is sound** from any trip l < N whose word the rewritten loop carries (`vv` = a[row][l]). -/
theorem pf_sound (M : Row V) (L : Loop V S) (dk : Nat) (hN : L.N ≤ dk) (hrow : RowOK M dk) :
    ∀ fuel l vv s, l < L.N → M l = some vv → orig M L fuel l s ≠ .ub → pf M L fuel l vv s = orig M L fuel l s := by
  intro fuel
  induction fuel with
  | zero => intro l vv s _ _ _; rfl
  | succ n ih =>
    intro l vv s hl hv hd
    -- the word the rewritten trip loads
    have hnext : ∃ vn, M (if l + 1 < L.N then l + 1 else l) = some vn ∧ (l + 1 < L.N → M (l + 1) = some vn) := by
      by_cases hc : l + 1 < L.N
      · obtain ⟨vn, hvn⟩ := hrow l (l + 1) vv (by omega) (by omega) hv
        exact ⟨vn, by rw [ite_eq_left hc]; exact hvn, fun _ => hvn⟩
      · exact ⟨vv, by rw [ite_eq_right hc]; exact hv, fun h => absurd h hc⟩
    obtain ⟨vn, hvn, hvn'⟩ := hnext
    simp only [orig, pf, hv, hvn] at hd ⊢
    cases hh : L.hb l vv s with
    | none => simp [hh] at hd
    | some p =>
      obtain ⟨s', f⟩ := p
      rw [hh] at hd
      simp only at hd ⊢
      by_cases hf : f = L.fT
      · by_cases hc : l + 1 < L.N
        · simp only [hf, hc, ↓reduceIte] at hd ⊢
          exact ih (l + 1) vn _ hc (hvn' hc) hd
        · simp only [hf, hc, ↓reduceIte]
      · simp only [hf, ↓reduceIte]

/-- **The whole loop** (P's preload included): wherever the original runs H at least once without UB, the rewritten
loop gives the same result. In particular it is not UB: no new fault. -/
theorem pfRun_sound (M : Row V) (L : Loop V S) (dk : Nat) (hC : L.C0 < L.N) (hN : L.N ≤ dk)
    (hrow : RowOK M dk) (fuel : Nat) (s0 : S) (hd : origRun M L (fuel + 1) s0 ≠ .ub) :
    pfRun M L (fuel + 1) s0 = origRun M L (fuel + 1) s0 := by
  unfold pfRun origRun at *
  cases h0 : M L.C0 with
  | none => simp only [orig, h0] at hd; exact absurd rfl hd
  | some v0 => exact pf_sound M L dk hN hrow (fuel + 1) L.C0 v0 s0 hC h0 hd

/-- **The rewritten loop reads only a[row][C0 .. N - 1]**, on every input. -/
theorem pf_reads_range (M M' : Row V) (L : Loop V S) (hagree : ∀ j, L.C0 ≤ j → j < L.N → M j = M' j) :
    ∀ fuel l vv s, L.C0 ≤ l → l < L.N → pf M L fuel l vv s = pf M' L fuel l vv s := by
  intro fuel
  induction fuel with
  | zero => intro _ _ _ _ _; rfl
  | succ n ih =>
    intro l vv s h0 hl
    have hi : M (if l + 1 < L.N then l + 1 else l) = M' (if l + 1 < L.N then l + 1 else l) := by
      by_cases hc : l + 1 < L.N
      · rw [ite_eq_left hc]; exact hagree _ (by omega) hc
      · rw [ite_eq_right hc]; exact hagree _ h0 hl
    simp only [pf]
    rw [hi]
    cases M' (if l + 1 < L.N then l + 1 else l) with
    | none => rfl
    | some vn =>
      simp only
      cases L.hb l vv s with
      | none => rfl
      | some p =>
        obtain ⟨s', f⟩ := p
        simp only
        by_cases hf : f = L.fT
        · rw [ite_eq_left hf, ite_eq_left hf]
          by_cases hc : l + 1 < L.N
          · rw [ite_eq_left hc, ite_eq_left hc]; exact ih _ _ _ (by omega) hc
          · rw [ite_eq_right hc, ite_eq_right hc]
        · rw [ite_eq_right hf, ite_eq_right hf]

theorem pfRun_reads_range (M M' : Row V) (L : Loop V S) (hC : L.C0 < L.N)
    (hagree : ∀ j, L.C0 ≤ j → j < L.N → M j = M' j) (fuel : Nat) (s0 : S) :
    pfRun M L fuel s0 = pfRun M' L fuel s0 := by
  unfold pfRun
  rw [hagree L.C0 (Nat.le_refl _) hC]
  cases M' L.C0 with
  | none => rfl
  | some v0 => exact pf_reads_range M M' L hagree fuel L.C0 v0 s0 (Nat.le_refl _) hC

/-- **E1's reload**: when the original leaves for E1 at index l with word v, a[row][l] = v. -/
theorem orig_e1_word (M : Row V) (L : Loop V S) :
    ∀ fuel l s l' v s', orig M L fuel l s = .e1 l' v s' → M l' = some v := by
  intro fuel
  induction fuel with
  | zero => intro l s l' v s' h; simp [orig] at h
  | succ n ih =>
    intro l s l' v s' h
    simp only [orig] at h
    cases hm : M l with
    | none => rw [hm] at h; simp at h
    | some w =>
      rw [hm] at h
      simp only at h
      cases hh : L.hb l w s with
      | none => rw [hh] at h; simp at h
      | some p =>
        obtain ⟨s'', f⟩ := p
        rw [hh] at h
        simp only at h
        by_cases hf : f = L.fT
        · rw [ite_eq_left hf] at h
          by_cases hc : l + 1 < L.N
          · rw [ite_eq_left hc] at h; exact ih _ _ _ _ _ h
          · rw [ite_eq_right hc] at h; simp at h
        · rw [ite_eq_right hf] at h
          simp only [Res.e1.injEq] at h
          obtain ⟨h1, h2, _⟩ := h
          subst h1; subst h2; exact hm

/-- The rewritten loop hands E1 the word a[row][l] (so the deleted reload's value). -/
theorem pf_e1_word (M : Row V) (L : Loop V S) (dk : Nat) (hC : L.C0 < L.N) (hN : L.N ≤ dk) (hrow : RowOK M dk)
    (fuel : Nat) (s0 : S) {l v s'} (h : origRun M L (fuel + 1) s0 = .e1 l v s') :
    pfRun M L (fuel + 1) s0 = .e1 l v s' ∧ M l = some v := by
  have hd : origRun M L (fuel + 1) s0 ≠ .ub := by rw [h]; intro h'; cases h'
  exact ⟨(pfRun_sound M L dk hC hN hrow fuel s0 hd).trans h, orig_e1_word M L (fuel + 1) L.C0 s0 l v s' h⟩

/-! ## Negative controls -/

/-- research's FE_PREFETCH_NEG=1: the prefetch index is l, so trip l + 1 compares a[row][l]. -/
def pfNeg1 (M : Row V) (L : Loop V S) : Nat → Nat → V → S → Res V S
  | 0, _, _, _ => .fuel
  | n + 1, l, vv, s =>
    match M l with
    | none => .ub
    | some vn =>
      match L.hb l vv s with
      | none => .ub
      | some (s', f) =>
        if f = L.fT then
          (if l + 1 < L.N then pfNeg1 M L n (l + 1) vn (L.back (l + 1) s') else .e2 (l + 1) s')
        else .e1 l vv s'

/-- research's FE_PREFETCH_NEG=noguard: the prefetch index is l + 1 always. -/
def pfNoGuard (M : Row V) (L : Loop V S) : Nat → Nat → V → S → Res V S
  | 0, _, _, _ => .fuel
  | n + 1, l, vv, s =>
    match M (l + 1) with
    | none => .ub
    | some vn =>
      match L.hb l vv s with
      | none => .ub
      | some (s', f) =>
        if f = L.fT then
          (if l + 1 < L.N then pfNoGuard M L n (l + 1) vn (L.back (l + 1) s') else .e2 (l + 1) s')
        else .e1 l vv s'

/-- A search for x: %f = (word = x), true goes to E1 (found). -/
def search (x N : Nat) : Loop Nat Unit :=
  { C0 := 0, N := N, hb := fun _ v _ => some ((), decide (v = x)), fT := false, back := fun _ _ => () }

/-- A two-word row [1, 2] (a one-row array of dk = 2). -/
def row12 : Row Nat := fun j => if j = 0 then some 1 else if j = 1 then some 2 else none
/-- The same, with a next row present (a word at index 2). -/
def row129 : Row Nat := fun j => if j = 0 then some 1 else if j = 1 then some 2 else if j = 2 then some 9 else none
/-- A one-word row (dk = 1). -/
def row1 : Row Nat := fun j => if j = 0 then some 1 else none

theorem row12_ok : RowOK row12 2 := by
  intro j j' v _ hj' _
  have : j' = 0 ∨ j' = 1 := by omega
  rcases this with h | h <;> subst h <;> exact ⟨_, rfl⟩

/-- **Control NEG=1**: the original finds 2 at index 1; the mutant compares a[0] twice and leaves by E2. -/
theorem ctl_neg1 :
    origRun row12 (search 2 2) 3 () = .e1 1 2 () ∧
    (match row12 0 with | none => (Res.ub : Res Nat Unit) | some v0 => pfNeg1 row12 (search 2 2) 3 0 v0 ()) = .e2 2 () := by
  constructor <;> rfl

/-- **Control noguard**: 7 is not in the row; the original leaves by E2, defined; the mutant reads a[row][2], past
the row and the array, and faults. -/
theorem ctl_noguard :
    origRun row12 (search 7 2) 3 () = .e2 2 () ∧
    (match row12 0 with | none => (Res.ub : Res Nat Unit) | some v0 => pfNoGuard row12 (search 7 2) 3 0 v0 ()) = .ub ∧
    pfRun row12 (search 7 2) 3 () = .e2 2 () := by
  refine ⟨rfl, rfl, rfl⟩

/-- **Control noguard, answers**: with a word present past the row, the mutant answers like the original: only the
bounds argument (or an address monitor) tells it apart. -/
theorem ctl_noguard_answers :
    origRun row129 (search 7 2) 3 () = .e2 2 () ∧
    (match row129 0 with | none => (Res.ub : Res Nat Unit) | some v0 => pfNoGuard row129 (search 7 2) 3 0 v0 ()) = .e2 2 () := by
  constructor <;> rfl

/-- **Control N > dk**: a one-word row (dk = 1) and N = 2; the original finds 1 at index 0 and never reads index 1;
the guarded rewrite prefetches index 1 and faults. `RowOK row1 1` holds: the premise that fails is N <= dk. -/
theorem ctl_N_gt_dk :
    RowOK row1 1 ∧ origRun row1 (search 1 2) 3 () = .e1 0 1 () ∧ pfRun row1 (search 1 2) 3 () = .ub := by
  refine ⟨?_, rfl, rfl⟩
  intro j j' v _ hj' _
  have : j' = 0 := by omega
  subst this; exact ⟨_, rfl⟩

/-- Non-vacuous: on row12 with x = 2 the premises of `pfRun_sound` hold and both loops find 2 at index 1. -/
theorem nonvacuous :
    (search 2 2).C0 < (search 2 2).N ∧ (search 2 2).N ≤ 2 ∧ RowOK row12 2 ∧
    pfRun row12 (search 2 2) 3 () = .e1 1 2 () ∧ origRun row12 (search 2 2) 3 () = .e1 1 2 () :=
  ⟨by decide, by decide, row12_ok, rfl, rfl⟩

end Formal.Rewrite.Prefetch
