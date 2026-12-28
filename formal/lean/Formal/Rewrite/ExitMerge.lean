/-!
# Formal.Rewrite.ExitMerge — frontend exit merge (research's step 4h, `bdc/fe_exitmerge.py` in
`research/data/exitmerge/fe_exitmerge.patch`): a two-block loop H -> T -> H whose latch T holds only pure integer
instructions becomes ONE block that branches once, on `select %f, %c, <exit constant>`, and tells the exits apart
after the loop (shard A, A107, 2026-12-22, research's on-call ask of 12:09 UTC).

**Problem, plainly.** H ends `br i1 %f` to T or to an early exit E1; T computes `%in = add %i, C` and
`%c = icmp ...` and ends `br i1 %c` back to H or to the loop's normal exit E2. fe_exitmerge appends T's instructions
to H, so they also run on the trip that leaves by E1, where the original never ran them (`add nsw` may overflow
there: poison in LLVM, a wrapped word in hardware). H then ends in `br %go` with `%go = select %f, %c, k` (k the
value of `%c` that leaves), and after the loop either a block X branches on `%f` again (E1 != E2), or E's phis become
`select %f, (T's entry), (H's entry)`. Is that the same program for every input: the same memory accesses in the same
order, the same number of H executions, the same exit taken, and every value after the loop the same?

**The model.**
* A state `St V M`: registers `Env V := Nat → V` and an abstract rest `M` (memory and, if wanted, the trace of
  memory accesses: H's body may append to it). `V` is any value type: LLVM's (poison is one more value) or the
  hardware's (plain words).
* `Loop`: `hb` is H's body, ANY partial function of the state (`none`: a fault / UB; loads, pure ops, anything the
  condition L2 admits; it is the same function in both forms, because nothing in H moves). `f` is H's branch
  condition, read from the registers (`none`: poison; branching on it is UB), and `fT` the value of it that goes to
  T. `t` is T's straight-line code (`none`: a fault), writing only the registers in `W`. `c` is T's branch condition,
  `cT` the value that goes back to H. `back` is H's phis on the back edge (they read the registers at the end of T,
  including T's own `%in`).
* `Loop.orig n s`: the original loop from state `s` at H's entry, with fuel `n` = the number of H executions
  allowed. `Loop.merged n s`: the merged loop; its exit is X (`exitX`), and `Loop.dispatch` is X's branch on `%f`.
* Hypotheses (`Loop.WF`), the facts fe_exitmerge's condition L1-L3 gives:
  - `t_total`: T never faults (it holds at most an `add` and an `icmp`: total integer ops, flags give poison, not UB);
  - `t_frame`: T writes only `W` (SSA: `%in`, `%c`);
  - `f_reads`: `%f` reads no register of `W` (it is defined in H, before T's instructions).

**Proved.**
* `merge_sound` (the main theorem): for every fuel `n` and state `s`, unless the original is UB, the two loops take
  the same number of H executions and:
  - if the original leaves by E1 in state `s1`, the merged loop leaves by X in a state with the same memory,
    agreeing with `s1` on every register outside `W`, and X dispatches to E1;
  - if the original leaves by E2 in state `s2`, the merged loop leaves by X in exactly `s2`, and X dispatches to E2;
  - if the original runs out of fuel, so does the merged loop (so neither terminates sooner).
  It holds for ANY value `c` takes on the trip that leaves by E1 (poison included): the select does not choose it.
* `merge_ub_free`: the merged loop is UB only where the original is (no new fault, no branch on poison).
* `exit_phi_select`: E's phi `[vh, H], [vt, T]` (form b / c) as `select %f, vt, vh` gives, at each exit, the value
  the original phi took: `vh` at E1 (whatever `vt` computes there, poison included), `vt` at E2. `vh` must read no
  register of `W` (it is H's side's value). `cont_E1` / `cont_E2`: anything after the loop that reads no register
  of `W` at E1 (E1's phis' H entries and every value used past E1, by dominance) computes the same.
* `merge_runs_same`: the run's sequence of H-entry states is the same, so H's memory accesses (in `M`) are the same
  accesses in the same order.
* Section 3 (Q2, the AND): over defined bits, `select f, c, false = f && c` and the other three polarities
  (`sel_and`, `sel_or`, `sel_andn`, `sel_orn`); so Dynamatic's canonicalization of the select into `andi` is exact
  on the handshake's values, where every word is defined (translate-llvm-to-std drops every flag: A106).
* Section 4 (Q4, composition): `merge_sound_idT`: with T empty except its branch (the update and test already in H,
  as after step 4g) the theorem is the instance `t = some`, `W = ∅`.

**Negative controls** (each makes a hypothesis or a design choice necessary):
* `ctl_and_poison`: LLVM's `and i1 %f, %c` in place of the select is poison when `%c` is, even when `%f` already
  says "leave": the branch on it would be UB on the E1 trip where the original has none. (The canonicalized `andi`
  is exact only because the handshake has no poison.)
* `ctl_T_faults`: a latch instruction that can fault (a divider) faults in the merged loop on the E1 trip where the
  original never ran it: `t_total` is needed.
* `ctl_nexti`: at E1, reading T's `%in` (the next i) in place of H's `%i` gives another value: the E1 side may read
  no register of `W` (research's mutant `nexti`).
* `ctl_dispatch_swapped`: X branching to the other exit (research's mutant `exit`) leaves by the wrong exit.

**Not shown:** that `fe_exitmerge.py`'s text rewriting (regexes, renaming, phi parsing, the selects' placement)
implements this model: that is the differential in `formal/tools-A/exitmerge/` (untrusted); anything about the passes
after step 4h (A106 and FOR-RESEARCH A107 Q2, read on the binaries); bdc's analyses (A107 Q3, read and run, not Lean);
timing.
-/

namespace Formal.Rewrite.ExitMerge

/-! ## 1. The two loops -/

/-- Registers. -/
abbrev Env (V : Type) := Nat → V

/-- A state at a block boundary: registers and the rest (memory, trace). -/
structure St (V M : Type) where
  e : Env V
  m : M

/-- `e` and `e'` agree outside the register set `W`. -/
def AgreeOut {V : Type} (W : Nat → Prop) (e e' : Env V) : Prop := ∀ r, ¬ W r → e r = e' r

/-- `g` reads no register of `W`. -/
def Reads {V α : Type} (W : Nat → Prop) (g : Env V → α) : Prop :=
  ∀ e e', AgreeOut W e e' → g e = g e'

/-- A two-block loop H -> T -> H with an early exit from H. -/
structure Loop (V M : Type) where
  /-- H's body: anything, partial (`none`: fault / UB). -/
  hb : St V M → Option (St V M)
  /-- H's branch condition (`none`: poison). -/
  f : Env V → Option Bool
  /-- The value of `f` that goes to T. -/
  fT : Bool
  /-- T's instructions (`none`: a fault). -/
  t : Env V → Option (Env V)
  /-- The registers T writes. -/
  W : Nat → Prop
  /-- T's branch condition (`none`: poison). -/
  c : Env V → Option Bool
  /-- The value of `c` that goes back to H. -/
  cT : Bool
  /-- H's phis on the back edge (they read the registers at the end of T). -/
  back : Env V → Env V

variable {V M : Type}

/-- What fe_exitmerge's condition gives. -/
structure Loop.WF (L : Loop V M) : Prop where
  t_total : ∀ e, ∃ e2, L.t e = some e2
  t_frame : ∀ e e2, L.t e = some e2 → AgreeOut L.W e2 e
  f_reads : Reads L.W L.f

/-- How the original loop ends. -/
inductive Out (S : Type) where
  | ub
  | fuel
  | exit1 (s : S)
  | exit2 (s : S)

/-- How the merged loop ends: X is its one exit. -/
inductive OutM (S : Type) where
  | ub
  | fuel
  | exitX (s : S)

/-- The original loop; fuel = H executions. -/
def Loop.orig (L : Loop V M) : Nat → St V M → Out (St V M)
  | 0, _ => .fuel
  | n + 1, s =>
    match L.hb s with
    | none => .ub
    | some s1 =>
      match L.f s1.e with
      | none => .ub
      | some b =>
        if b = L.fT then
          match L.t s1.e with
          | none => .ub
          | some e2 =>
            match L.c e2 with
            | none => .ub
            | some cb => if cb = L.cT then L.orig n ⟨L.back e2, s1.m⟩ else .exit2 ⟨e2, s1.m⟩
        else .exit1 s1

/-- `select i1 fv, i1 (T's side), i1 (the other side)`, the side not T being the constant `k`, in LLVM's semantics:
poison condition gives poison; otherwise the chosen operand, whatever the other one is. -/
def sel (fv : Option Bool) (fT : Bool) (cv : Option Bool) (k : Bool) : Option Bool :=
  match fv with
  | none => none
  | some b => if b = fT then cv else some k

/-- The merged loop: H's body, then T's instructions, then one branch on `go = sel f fT c (!cT)`. -/
def Loop.merged (L : Loop V M) : Nat → St V M → OutM (St V M)
  | 0, _ => .fuel
  | n + 1, s =>
    match L.hb s with
    | none => .ub
    | some s1 =>
      match L.t s1.e with
      | none => .ub
      | some e2 =>
        match sel (L.f e2) L.fT (L.c e2) (!L.cT) with
        | none => .ub
        | some g => if g = L.cT then L.merged n ⟨L.back e2, s1.m⟩ else .exitX ⟨e2, s1.m⟩

/-- The exits. -/
inductive Exit where
  | e1
  | e2
deriving DecidableEq

/-- X: `br i1 %f, ...` (T's side replaced by E2). -/
def Loop.dispatch (L : Loop V M) (s : St V M) : Option Exit :=
  match L.f s.e with
  | none => none
  | some b => some (if b = L.fT then .e2 else .e1)

/-- The relation the theorem proves between the two ends. -/
def Loop.Rel (L : Loop V M) : Out (St V M) → OutM (St V M) → Prop
  | .ub, _ => True
  | .fuel, .fuel => True
  | .exit1 s1, .exitX s' => L.dispatch s' = some .e1 ∧ s'.m = s1.m ∧ AgreeOut L.W s'.e s1.e
  | .exit2 s2, .exitX s' => L.dispatch s' = some .e2 ∧ s' = s2
  | _, _ => False

/-! ## 2. Soundness -/

theorem agreeOut_symm {W : Nat → Prop} {e e' : Env V} (h : AgreeOut W e e') : AgreeOut W e' e :=
  fun r hr => (h r hr).symm

/-- `%f` has the same value after T's instructions. -/
theorem f_after_t {L : Loop V M} (h : L.WF) {e e2 : Env V} (ht : L.t e = some e2) : L.f e2 = L.f e :=
  h.f_reads _ _ (h.t_frame _ _ ht)

theorem sel_none (fT : Bool) (cv : Option Bool) (k : Bool) : sel none fT cv k = none := rfl

theorem sel_T {b fT : Bool} (hb : b = fT) (cv : Option Bool) (k : Bool) : sel (some b) fT cv k = cv := by
  simp [sel, hb]

theorem sel_notT {b fT : Bool} (hb : ¬ b = fT) (cv : Option Bool) (k : Bool) : sel (some b) fT cv k = some k := by
  simp [sel, hb]

/-- **Main theorem.** -/
theorem merge_sound {L : Loop V M} (h : L.WF) : ∀ n s, L.Rel (L.orig n s) (L.merged n s) := by
  intro n
  induction n with
  | zero => intro s; simp [Loop.orig, Loop.merged, Loop.Rel]
  | succ n ih =>
    intro s
    simp only [Loop.orig, Loop.merged]
    cases hh : L.hb s with
    | none => simp [Loop.Rel]
    | some s1 =>
      simp only
      obtain ⟨e2, ht⟩ := h.t_total s1.e
      have hf2 := f_after_t h ht
      cases hf : L.f s1.e with
      | none => simp [Loop.Rel]
      | some b =>
        simp only [ht, hf2, hf]
        by_cases hb : b = L.fT
        · rw [sel_T hb]
          simp only [hb, ite_true]
          cases hc : L.c e2 with
          | none => simp [Loop.Rel]
          | some cb =>
            simp only
            by_cases hcb : cb = L.cT
            · simp only [hcb, ite_true]; exact ih _
            · simp only [hcb, ite_false, Loop.Rel, Loop.dispatch, hf2, hf, hb, ite_true, and_true]
        · rw [sel_notT hb]
          simp only [hb, ite_false]
          have hk : ¬ ((!L.cT) = L.cT) := by cases L.cT <;> simp
          simp only [hk, ite_false, Loop.Rel, Loop.dispatch, hf2, hf, hb, true_and]
          exact h.t_frame _ _ ht

/-- The merged loop is UB only where the original is. -/
theorem merge_ub_free {L : Loop V M} (h : L.WF) (n : Nat) (s : St V M) (hn : L.orig n s ≠ .ub) :
    L.merged n s ≠ .ub := by
  have hr := merge_sound h n s
  cases ho : L.orig n s with
  | ub => exact absurd ho hn
  | fuel => rw [ho] at hr; cases hm : L.merged n s <;> simp_all [Loop.Rel]
  | exit1 s1 => rw [ho] at hr; cases hm : L.merged n s <;> simp_all [Loop.Rel]
  | exit2 s2 => rw [ho] at hr; cases hm : L.merged n s <;> simp_all [Loop.Rel]

/-- Exit by E1: X dispatches to E1, the memory is the same and every register outside `W` is the same. -/
theorem exit1_sound {L : Loop V M} (h : L.WF) {n : Nat} {s s1 : St V M} (ho : L.orig n s = .exit1 s1) :
    ∃ s', L.merged n s = .exitX s' ∧ L.dispatch s' = some .e1 ∧ s'.m = s1.m ∧ AgreeOut L.W s'.e s1.e := by
  have hr := merge_sound h n s
  rw [ho] at hr
  cases hm : L.merged n s with
  | exitX s' => rw [hm] at hr; exact ⟨s', rfl, hr⟩
  | ub => rw [hm] at hr; exact hr.elim
  | fuel => rw [hm] at hr; exact hr.elim

/-- Exit by E2: X dispatches to E2, in exactly the original state. -/
theorem exit2_sound {L : Loop V M} (h : L.WF) {n : Nat} {s s2 : St V M} (ho : L.orig n s = .exit2 s2) :
    L.merged n s = .exitX s2 ∧ L.dispatch s2 = some .e2 := by
  have hr := merge_sound h n s
  rw [ho] at hr
  cases hm : L.merged n s with
  | exitX s' => rw [hm] at hr; obtain ⟨hd, rfl⟩ := hr; exact ⟨rfl, hd⟩
  | ub => rw [hm] at hr; exact hr.elim
  | fuel => rw [hm] at hr; exact hr.elim

/-- Out of fuel in the original: out of fuel in the merged loop (the same number of H executions). -/
theorem fuel_same {L : Loop V M} (h : L.WF) {n : Nat} {s : St V M} (ho : L.orig n s = .fuel) :
    L.merged n s = .fuel := by
  have hr := merge_sound h n s
  rw [ho] at hr
  cases hm : L.merged n s with
  | fuel => rfl
  | ub => rw [hm] at hr; exact hr.elim
  | exitX _ => rw [hm] at hr; exact hr.elim

/-- Anything after E1 that reads no register of `W` (E1's phis' H entries, the values used past E1) is the same. -/
theorem cont_E1 {L : Loop V M} (h : L.WF) {α : Type} (k : Env V → α) (hk : Reads L.W k) {n : Nat}
    {s s1 : St V M} (ho : L.orig n s = .exit1 s1) :
    ∃ s', L.merged n s = .exitX s' ∧ L.dispatch s' = some .e1 ∧ s'.m = s1.m ∧ k s'.e = k s1.e := by
  obtain ⟨s', hm, hd, hmm, ha⟩ := exit1_sound h ho
  exact ⟨s', hm, hd, hmm, hk _ _ ha⟩

/-- Anything after E2 is the same (the state is the same). -/
theorem cont_E2 {L : Loop V M} (h : L.WF) {α : Type} (k : St V M → α) {n : Nat} {s s2 : St V M}
    (ho : L.orig n s = .exit2 s2) : ∃ s', L.merged n s = .exitX s' ∧ L.dispatch s' = some .e2 ∧ k s' = k s2 :=
  ⟨s2, (exit2_sound h ho).1, (exit2_sound h ho).2, rfl⟩

/-- E's phi `[vh, H], [vt, T]` as `select %f, vt, vh` (form b / c; the side that is T gives the T entry). -/
def Loop.phiSel {α : Type} (L : Loop V M) (vh vt : Env V → α) (s : St V M) : Option α :=
  match L.f s.e with
  | none => none
  | some b => some (if b = L.fT then vt s.e else vh s.e)

/-- The original phi's value at each exit. -/
def phiOrig {α : Type} (vh vt : Env V → α) : Out (St V M) → Option α
  | .exit1 s1 => some (vh s1.e)
  | .exit2 s2 => some (vt s2.e)
  | _ => none

/-- **The exit selects.** At each exit the select gives the value the original phi took; `vt` may be anything
(poison included) on the E1 trip, where T did not run in the original. -/
theorem exit_phi_select {L : Loop V M} (h : L.WF) {α : Type} (vh vt : Env V → α) (hvh : Reads L.W vh)
    (n : Nat) (s : St V M) (hx : ∃ s0, L.orig n s = .exit1 s0 ∨ L.orig n s = .exit2 s0) :
    ∃ s', L.merged n s = .exitX s' ∧ L.phiSel vh vt s' = phiOrig vh vt (L.orig n s) := by
  obtain ⟨s0, h1 | h2⟩ := hx
  · obtain ⟨s', hm, hd, _, ha⟩ := exit1_sound h h1
    refine ⟨s', hm, ?_⟩
    rw [h1]
    simp only [Loop.phiSel, phiOrig]
    simp only [Loop.dispatch] at hd
    cases hf : L.f s'.e with
    | none => rw [hf] at hd; simp at hd
    | some b =>
      rw [hf] at hd
      by_cases hb : b = L.fT
      · simp [hb] at hd
      · simp only [hb, ite_false]; rw [hvh _ _ ha]
  · obtain ⟨hm, hd⟩ := exit2_sound h h2
    refine ⟨s0, hm, ?_⟩
    rw [h2]
    simp only [Loop.phiSel, phiOrig]
    simp only [Loop.dispatch] at hd
    cases hf : L.f s0.e with
    | none => rw [hf] at hd; simp at hd
    | some b =>
      rw [hf] at hd
      by_cases hb : b = L.fT
      · simp [hb]
      · simp [hb] at hd

/-- The H-entry states of a run, in order (up to fuel `n`); `none` where the run stops. -/
def Loop.entriesO (L : Loop V M) : Nat → St V M → List (St V M)
  | 0, _ => []
  | n + 1, s =>
    s :: (match L.hb s with
      | none => []
      | some s1 =>
        match L.f s1.e with
        | none => []
        | some b =>
          if b = L.fT then
            match L.t s1.e with
            | none => []
            | some e2 =>
              match L.c e2 with
              | none => []
              | some cb => if cb = L.cT then L.entriesO n ⟨L.back e2, s1.m⟩ else []
          else [])

def Loop.entriesM (L : Loop V M) : Nat → St V M → List (St V M)
  | 0, _ => []
  | n + 1, s =>
    s :: (match L.hb s with
      | none => []
      | some s1 =>
        match L.t s1.e with
        | none => []
        | some e2 =>
          match sel (L.f e2) L.fT (L.c e2) (!L.cT) with
          | none => []
          | some g => if g = L.cT then L.entriesM n ⟨L.back e2, s1.m⟩ else [])

/-- **The same H executions, from the same states, in the same order** (so H's memory accesses are the same, in the
same order), as long as the original is not UB. -/
theorem merge_runs_same {L : Loop V M} (h : L.WF) :
    ∀ n s, L.orig n s ≠ .ub → L.entriesM n s = L.entriesO n s := by
  intro n
  induction n with
  | zero => intro s _; rfl
  | succ n ih =>
    intro s hn
    simp only [Loop.entriesO, Loop.entriesM]
    congr 1
    simp only [Loop.orig] at hn
    cases hh : L.hb s with
    | none => rfl
    | some s1 =>
      rw [hh] at hn
      simp only at hn ⊢
      obtain ⟨e2, ht⟩ := h.t_total s1.e
      have hf2 := f_after_t h ht
      simp only [ht]
      cases hf : L.f s1.e with
      | none => rw [hf] at hn; exact absurd rfl hn
      | some b =>
        rw [hf] at hn
        simp only [hf2, hf]
        by_cases hb : b = L.fT
        · rw [sel_T hb]
          simp only [hb, ite_true] at hn ⊢
          rw [ht] at hn
          simp only at hn
          cases hc : L.c e2 with
          | none => rfl
          | some cb =>
            rw [hc] at hn
            simp only at hn ⊢
            by_cases hcb : cb = L.cT
            · simp only [hcb, ite_true] at hn ⊢; exact ih _ hn
            · simp [hcb]
        · rw [sel_notT hb]
          have hk : ¬ ((!L.cT) = L.cT) := by cases L.cT <;> simp
          simp [hb, hk]

/-! ## 3. Q2: the select over defined bits is Dynamatic's `andi` / `ori` -/

/-- f -> T, T continues on true: `select f, c, false = f && c` (binary_search's polarity). -/
theorem sel_and (b c : Bool) : sel (some b) true (some c) (!true) = some (b && c) := by
  cases b <;> cases c <;> rfl

/-- f -> T, T continues on false (exit on true): `select f, c, true = !f || c`. -/
theorem sel_orn (b c : Bool) : sel (some b) true (some c) (!false) = some (!b || c) := by
  cases b <;> cases c <;> rfl

/-- !f -> T, T continues on true: `select f, false, c = !f && c`. -/
theorem sel_andn (b c : Bool) : sel (some b) false (some c) (!true) = some (!b && c) := by
  cases b <;> cases c <;> rfl

/-- !f -> T, T continues on false: `select f, true, c = f || c`. -/
theorem sel_or (b c : Bool) : sel (some b) false (some c) (!false) = some (b || c) := by
  cases b <;> cases c <;> rfl

/-- LLVM's `and i1` (poison in either operand gives poison). -/
def andP : Option Bool → Option Bool → Option Bool
  | some a, some b => some (a && b)
  | _, _ => none

/-- On defined bits `and` IS the select. -/
theorem andP_defined (b c : Bool) : andP (some b) (some c) = sel (some b) true (some c) false := by
  cases b <;> cases c <;> rfl

/-! ## 4. Q4: T holding only its branch (the update and test already in H, as after step 4g) -/

/-- The instance with T empty: nothing to append; the theorem still applies. -/
theorem merge_sound_idT (hb : St V M → Option (St V M)) (f : Env V → Option Bool) (fT : Bool)
    (c : Env V → Option Bool) (cT : Bool) (back : Env V → Env V) :
    let L : Loop V M := ⟨hb, f, fT, some, fun _ => False, c, cT, back⟩
    ∀ n s, L.Rel (L.orig n s) (L.merged n s) := by
  intro L
  apply merge_sound
  refine ⟨fun e => ⟨e, rfl⟩, ?_, ?_⟩
  · intro e e2 ht r _; simp only [L, Option.some.injEq] at ht; rw [ht]
  · intro e e' ha; congr; funext r; exact ha r (fun x => x)

/-! ## 5. Negative controls -/

/-- **ctl_and_poison.** LLVM's `and i1 %f, %c` with `%f` saying "leave" and `%c` poison (the overflowed add's
compare, on the E1 trip) is poison: a branch on it is UB. The select gives the defined "leave". -/
theorem ctl_and_poison : andP (some false) none = none ∧ sel (some false) true none (!true) = some false :=
  ⟨rfl, rfl⟩

/-- A small concrete loop for the controls: register 0 is i, register 1 is T's `%in`; H's body does nothing;
`%f` = (i ≠ 0) (true goes to T); T: `%in = i + 1`; `%c` = (%in < 3). -/
def demo (t : Env Nat → Option (Env Nat)) : Loop Nat Unit where
  hb := fun s => some s
  f := fun e => some (decide (e 0 ≠ 0))
  fT := true
  t := t
  W := fun r => r = 1
  c := fun e => some (decide (e 1 < 3))
  cT := true
  back := fun e => fun r => if r = 0 then e 1 else e r

def tAdd (e : Env Nat) : Env Nat := fun r => if r = 1 then e 0 + 1 else e r

/-- **ctl_T_faults.** A latch instruction that can fault (here: T faults when i = 0, as a divider by i would):
the original leaves by E1 at i = 0 without running T; the merged loop runs T on that trip and faults. -/
theorem ctl_T_faults :
    let L := demo (fun e => if e 0 = 0 then none else some (tAdd e))
    let s0 : St Nat Unit := ⟨fun _ => 0, ()⟩
    L.orig 1 s0 = .exit1 s0 ∧ L.merged 1 s0 = .ub := by
  refine ⟨rfl, rfl⟩

/-- The demo loop with the total T satisfies `WF`. -/
theorem demo_wf : (demo (fun e => some (tAdd e))).WF := by
  refine ⟨fun e => ⟨_, rfl⟩, ?_, ?_⟩
  · intro e e2 ht r hr
    simp only [demo, Option.some.injEq] at ht
    rw [← ht]; simp only [tAdd]; simp only [demo] at hr; simp [hr]
  · intro e e' ha
    simp only [demo]
    have : e 0 = e' 0 := ha 0 (by simp [demo])
    rw [this]

/-- **ctl_nexti.** At E1 (i = 0: the early exit), H's `%i` and T's `%in` differ: a live-out at E1 that reads `%in`
(research's mutant `nexti`) gets the next i. So the E1 side may read no register of `W`. -/
theorem ctl_nexti :
    let L := demo (fun e => some (tAdd e))
    let s0 : St Nat Unit := ⟨fun _ => 0, ()⟩
    L.orig 1 s0 = .exit1 s0 ∧ L.merged 1 s0 = .exitX ⟨tAdd s0.e, ()⟩ ∧ (tAdd s0.e) 1 ≠ s0.e 0 := by
  refine ⟨rfl, rfl, by decide⟩

/-- **ctl_dispatch_swapped.** X with its targets swapped (research's mutant `exit`) sends the E1 exit to E2. -/
theorem ctl_dispatch_swapped :
    let L := demo (fun e => some (tAdd e))
    let s0 : St Nat Unit := ⟨fun _ => 0, ()⟩
    L.dispatch ⟨tAdd s0.e, ()⟩ = some .e1 ∧
      (match L.f (tAdd s0.e) with | some b => some (if b = L.fT then Exit.e1 else Exit.e2) | none => none)
        = some .e2 := by
  refine ⟨rfl, rfl⟩

/-- Sanity: the theorem's hypotheses hold on the demo, and it runs to E2 from i = 1 (1 -> 2 -> 3 leaves). -/
theorem demo_runs :
    let L := demo (fun e => some (tAdd e))
    let s1 : St Nat Unit := ⟨fun r => if r = 0 then 1 else 0, ()⟩
    (∃ s2, L.orig 5 s1 = .exit2 s2 ∧ L.merged 5 s1 = .exitX s2) := by
  refine ⟨_, rfl, rfl⟩

end Formal.Rewrite.ExitMerge
