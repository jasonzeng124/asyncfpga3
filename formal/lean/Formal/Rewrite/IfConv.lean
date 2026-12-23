/-!
# Formal.Rewrite.IfConv — frontend if-conversion (research's step 4f, `bdc/fe_ifconv.py` in
`research/data/ifconv/ifconv.patch`): a two-armed diamond or a triangle whose arms hold only pure integer
operations and reloads of an address the branching block already loaded becomes selects
(shard A, A106, 2026-12-22, research's on-call ask of 08:31 UTC).

**Problem, plainly.** Block B ends in `br i1 c, X, Y`; the arms run to a join J whose phis pick the value of the side
the branch took. fe_ifconv runs both arms' instructions in B every time, drops each reload in favour of B's own
load, and replaces each J phi with `select c, (X's value), (Y's value)`. Does that compute what the branch computed
for every input, including when an op on the side not taken overflows (nsw / nuw), over-shifts or goes out of bounds
(inbounds): poison in LLVM, some garbage word in bdc's hardware? And is "the same address up to flags, no store
after B's load" enough for a reload to be dropped?

**The model.**
* Registers `Env V := Nat → V`, memory `Mem V A := A → Option V` (`none`: no word there; a load faults). `V` is any
  value type: LLVM's (with poison as one more value) or the hardware's (plain words). Nothing below depends on which.
* An arm instruction fe_ifconv admits (`AIns`): `op d f`, a pure integer operation writing register `d` with any TOTAL
  function `f` of the registers (add .. gep with any flags: poison is a value, never a fault); or `reload d a src`, a
  load from the address `a e` (`none`: poison / bad address, UB) that fe_ifconv replaces by B's load `src`.
  `AIns.orig` is the instruction as the branch form executes it, `AIns.conv` as the select form does (a reload
  becomes the copy `d := src`). Anything else (store, call, divider: `Ins.eff`, may fault, may write memory) is
  refused by fe_ifconv and appears only in the negative control.
* SSA as hypotheses: the arms write disjoint register sets `SX`, `SY`; Y's converted instructions read none of X's
  registers (`IndepOf SX`); a reload's source `src` is B's (in neither set); each phi `(tv, fv)` takes `tv` from X's
  side (not written by Y) and `fv` from Y's side (not written by X).
* The reload condition (`ReloadOK`): at every register state the arm can reach (any `e` that agrees with B's final
  registers `e0` outside the arm's own set), the reload's address is either UB or an address at which B's final
  memory `m0` holds exactly B's loaded value `e0 src`. That is "B loaded this address into `src`, and nothing wrote
  memory after that load": section 3 derives it from fe_ifconv's syntactic check (same key, flags stripped).
* A triangle is a diamond with one EMPTY arm (the side that goes straight from B to J); both polarities are covered.

**Proved.**
* `conv_total`: the converted arms never fault and never write memory, from any state, whatever the registers hold
  (garbage or poison included). This is the "no effect, no fault on a discarded path" half.
* `orig_conv`: if the arm as the branch form runs it does not fault, the converted arm reaches the SAME state (each
  reload's value is B's load's value).
* `region_sound` (the main theorem): for B's state `(e0, m0)`, the branch condition's value `b` (a non-poison `c`;
  branching on poison is UB in the source), arms X / Y and phis: whenever the branch form runs the side `b` selects
  without fault, the select form runs X then Y without fault, ends with the same memory, gives every phi exactly the
  branch form's value, and agrees with the branch form on every register outside the two arms. `region_cont`: so any
  continuation that reads no arm register (J's body and everything after it, by SSA dominance) computes the same.
  The theorem holds for ANY values the side not taken computes: an overflow under nsw, a shift by >= the width, an
  out-of-bounds gep (poison in LLVM, garbage in hardware) only reaches a select operand that is not chosen.
* `eval_strip` / `same_key` (section 3, the flags question for reload addresses): over expression trees of
  poison-strict ops whose flagged form refines the plain one (returns the plain value or poison: nsw, nuw, exact,
  inbounds, disjoint, nneg all do) and selects, an expression evaluates to its flag-stripped form's value or to
  poison. So two addresses with the same stripped key are equal whenever neither is poison, and `reloadOK_of_key`
  gives `ReloadOK` from fe_ifconv's check: B's load succeeded (its address is not poison), and a reload whose address
  is poison is UB in the branch form, where it is executed only if its arm is taken.
* Section 4 (memory order, Q2): `memAfter_noStore` / `reload_reads_same`: in a sequential trace, a load whose address
  was loaded earlier with no store in between reads the same value; `drop_load_mem`: deleting a load changes no
  memory state seen by any other access; `reload_store_order`: every store is before the reload iff it is before
  the earlier load, so every ordering constraint (RAW, WAR, WAW at any distance) that involved the reload involves
  the earlier load the same way.

**Negative controls** (each a concrete instance; each would make a check pass that must fail if a hypothesis is
dropped):
* `ctl_swap`: the selects' operands swapped give the wrong phi value.
* `ctl_store_between`: a store between B's load and the reload (to the same word) makes the reload read another value:
  "no store after the load" is needed.
* `ctl_fault_discarded`: an arm with a faulting instruction (a divider by zero) on the side not taken: the branch form
  runs without fault, the both-arms form faults: "no divider / store / call in an arm" is needed.
* `ctl_ssa`: when Y reads a register X writes (not SSA), running X first changes Y's phi value.

**Not shown:** that `fe_ifconv.py`'s text rewriting implements this model (the regexes, renaming, phi parsing): that
is covered by the differential test in `formal/tools-A/ifconv/` (untrusted); anything about passes after step 4f;
any timing; and liveness of the hardware (not a question here: the converted arms are fixed-latency pure ops).
-/

namespace Formal.Rewrite.IfConv

/-! ## 1. Straight-line arms -/

/-- Registers. -/
abbrev Env (V : Type) := Nat → V
/-- Memory: `none` where there is no word (a load there faults). -/
abbrev Mem (V A : Type) := A → Option V

/-- Write register `d`. -/
def upd {V : Type} (e : Env V) (d : Nat) (v : V) : Env V := fun r => if r = d then v else e r

/-- Any instruction: a pure op, a load, or an effect (store, call, divider: may fault, may write memory). -/
inductive Ins (V A : Type) where
  | op (d : Nat) (f : Env V → V)
  | ld (d : Nat) (a : Env V → Option A)
  | eff (f : Env V → Mem V A → Option (Env V × Mem V A))

/-- One instruction; `none` is a fault (UB). -/
def step {V A : Type} : Ins V A → Env V × Mem V A → Option (Env V × Mem V A)
  | .op d f, (e, m) => some (upd e d (f e), m)
  | .ld d a, (e, m) =>
    match a e with
    | none => none
    | some x =>
      match m x with
      | none => none
      | some v => some (upd e d v, m)
  | .eff f, (e, m) => f e m

/-- A straight-line run; `none` if any instruction faults. -/
def run {V A : Type} : List (Ins V A) → Env V × Mem V A → Option (Env V × Mem V A)
  | [], s => some s
  | i :: is, s =>
    match step i s with
    | none => none
    | some s' => run is s'

theorem run_append {V A : Type} (p q : List (Ins V A)) (s : Env V × Mem V A) :
    run (p ++ q) s = match run p s with
      | none => none
      | some s' => run q s' := by
  induction p generalizing s with
  | nil => rfl
  | cons i is ih =>
    simp only [List.cons_append, run]
    cases step i s with
    | none => rfl
    | some s' => exact ih s'

/-- An arm instruction fe_ifconv admits: a pure op, or a reload of B's load `src`. -/
inductive AIns (V A : Type) where
  | op (d : Nat) (f : Env V → V)
  | reload (d : Nat) (a : Env V → Option A) (src : Nat)

variable {V A : Type}

def AIns.dst : AIns V A → Nat
  | .op d _ => d
  | .reload d _ _ => d

/-- As the branch form executes it. -/
def AIns.orig : AIns V A → Ins V A
  | .op d f => .op d f
  | .reload d a _ => .ld d a

/-- As the select form executes it: a reload becomes a copy of B's load. -/
def AIns.conv : AIns V A → Ins V A
  | .op d f => .op d f
  | .reload d _ src => .op d (fun e => e src)

/-- Two register states agree outside the set `S`. -/
def Agree (S : Nat → Prop) (e e' : Env V) : Prop := ∀ r, ¬ S r → e r = e' r

theorem Agree.symm {S : Nat → Prop} {e e' : Env V} (h : Agree S e e') : Agree S e' e :=
  fun r hr => (h r hr).symm

theorem Agree.trans {S : Nat → Prop} {e e' e'' : Env V} (h : Agree S e e') (h' : Agree S e' e'') :
    Agree S e e'' := fun r hr => (h r hr).trans (h' r hr)

theorem Agree.upd {S : Nat → Prop} {e e' : Env V} {d : Nat} {v : V} (h : Agree S e e') (hd : S d) :
    Agree S (upd e d v) e' := by
  intro r hr
  unfold IfConv.upd
  have : r ≠ d := fun h' => hr (h' ▸ hd)
  simp [this, h r hr]

/-- fe_ifconv's reload condition, semantically, relative to B's final state `(e0, m0)` and the arm's register set
`S`: B's load `src` is not an arm register, and at every register state the arm can reach the address is UB or holds
exactly B's loaded value in `m0`. A pure op needs nothing. -/
def ReloadOK (S : Nat → Prop) (e0 : Env V) (m0 : Mem V A) : AIns V A → Prop
  | .op _ _ => True
  | .reload _ a src => ¬ S src ∧ ∀ e, Agree S e e0 → a e = none ∨ ∃ x, a e = some x ∧ m0 x = some (e0 src)

/-- The converted arm never faults and never writes memory; it writes only its own registers. -/
theorem conv_total (S : Nat → Prop) :
    ∀ (arm : List (AIns V A)) (e : Env V) (m : Mem V A), (∀ i ∈ arm, S i.dst) →
      ∃ e', run (arm.map AIns.conv) (e, m) = some (e', m) ∧ Agree S e' e
  | [], e, m, _ => ⟨e, rfl, fun _ _ => rfl⟩
  | i :: is, e, m, hS => by
    have hi : S i.dst := hS i (List.mem_cons_self ..)
    have his : ∀ j ∈ is, S j.dst := fun j hj => hS j (List.mem_cons_of_mem _ hj)
    cases i with
    | op d f =>
      obtain ⟨e', h1, h2⟩ := conv_total S is (upd e d (f e)) m his
      refine ⟨e', ?_, h2.trans (Agree.upd (fun _ _ => rfl) hi)⟩
      simpa [List.map, AIns.conv, run, step] using h1
    | reload d a src =>
      obtain ⟨e', h1, h2⟩ := conv_total S is (upd e d (e src)) m his
      refine ⟨e', ?_, h2.trans (Agree.upd (fun _ _ => rfl) hi)⟩
      simpa [List.map, AIns.conv, run, step] using h1

/-- If the branch form runs the arm without fault, the converted arm reaches the same state. -/
theorem orig_conv (S : Nat → Prop) (e0 : Env V) (m0 : Mem V A) :
    ∀ (arm : List (AIns V A)) (e : Env V), (∀ i ∈ arm, S i.dst) → (∀ i ∈ arm, ReloadOK S e0 m0 i) →
      Agree S e e0 → ∀ s1, run (arm.map AIns.orig) (e, m0) = some s1 →
        run (arm.map AIns.conv) (e, m0) = some s1
  | [], e, _, _, _, s1, h => h
  | i :: is, e, hS, hR, he, s1, h => by
    have hi : S i.dst := hS i (List.mem_cons_self ..)
    have his : ∀ j ∈ is, S j.dst := fun j hj => hS j (List.mem_cons_of_mem _ hj)
    have hRi := hR i (List.mem_cons_self ..)
    have hRs : ∀ j ∈ is, ReloadOK S e0 m0 j := fun j hj => hR j (List.mem_cons_of_mem _ hj)
    cases i with
    | op d f =>
      simp only [List.map, AIns.orig, AIns.conv, run, step] at h ⊢
      exact orig_conv S e0 m0 is _ his hRs (Agree.upd he hi) s1 h
    | reload d a src =>
      obtain ⟨hsrc, haddr⟩ := hRi
      simp only [List.map, AIns.orig, AIns.conv, run, step] at h ⊢
      rcases haddr e he with hn | ⟨x, hx, hm⟩
      · simp [hn] at h
      · simp only [hx, hm] at h
        have : e src = e0 src := he src hsrc
        rw [this]
        exact orig_conv S e0 m0 is _ his hRs (Agree.upd he hi) s1 h

/-- An instruction of Y reads no register of `SX`: its value is the same on states that agree outside `SX`. -/
def IndepOf (SX : Nat → Prop) : AIns V A → Prop
  | .op _ f => ∀ e e', Agree SX e e' → f e = f e'
  | .reload _ _ src => ¬ SX src

/-- Running Y's converted instructions from two states that agree outside `SX` (Y writes no `SX` register and reads
none) gives states that agree outside `SX`, with the same memory. -/
theorem conv_agree (SX : Nat → Prop) :
    ∀ (arm : List (AIns V A)) (e e' : Env V) (m : Mem V A), (∀ i ∈ arm, ¬ SX i.dst) →
      (∀ i ∈ arm, IndepOf SX i) → Agree SX e e' →
      ∃ f f', run (arm.map AIns.conv) (e, m) = some (f, m) ∧ run (arm.map AIns.conv) (e', m) = some (f', m) ∧
        Agree SX f f'
  | [], e, e', m, _, _, h => ⟨e, e', rfl, rfl, h⟩
  | i :: is, e, e', m, hS, hI, h => by
    have hi : ¬ SX i.dst := hS i (List.mem_cons_self ..)
    have his : ∀ j ∈ is, ¬ SX j.dst := fun j hj => hS j (List.mem_cons_of_mem _ hj)
    have hIi := hI i (List.mem_cons_self ..)
    have hIs : ∀ j ∈ is, IndepOf SX j := fun j hj => hI j (List.mem_cons_of_mem _ hj)
    have key : ∀ (d : Nat) (v v' : V), v = v' → Agree SX (upd e d v) (upd e' d v') := by
      intro d v v' hv r hr
      unfold IfConv.upd
      by_cases hrd : r = d
      · simp [hrd, hv]
      · simp [hrd, h r hr]
    cases i with
    | op d f =>
      obtain ⟨f1, f2, h1, h2, h3⟩ := conv_agree SX is (upd e d (f e)) (upd e' d (f e')) m his hIs
        (key d _ _ (hIi e e' h))
      exact ⟨f1, f2, by simpa [List.map, AIns.conv, run, step] using h1,
        by simpa [List.map, AIns.conv, run, step] using h2, h3⟩
    | reload d a src =>
      obtain ⟨f1, f2, h1, h2, h3⟩ := conv_agree SX is (upd e d (e src)) (upd e' d (e' src)) m his hIs
        (key d _ _ (h src hIi))
      exact ⟨f1, f2, by simpa [List.map, AIns.conv, run, step] using h1,
        by simpa [List.map, AIns.conv, run, step] using h2, h3⟩

/-! ## 2. The region B -> {X, Y} -> J -/

/-- The branch form: for the condition's value `b`, run the side it selects; each phi `(tv, fv)` takes `tv` if the
true side ran, `fv` if the false side did. Result: registers, memory, phi values. -/
def origRegion (b : Bool) (X Y : List (AIns V A)) (phis : List (Nat × Nat)) (s0 : Env V × Mem V A) :
    Option (Env V × Mem V A × List V) :=
  if b then (run (X.map AIns.orig) s0).map (fun s => (s.1, s.2, phis.map (fun p => s.1 p.1)))
  else (run (Y.map AIns.orig) s0).map (fun s => (s.1, s.2, phis.map (fun p => s.1 p.2)))

/-- The select form: both arms' converted instructions (X then Y), then `select b, tv, fv` per phi. -/
def convRegion (b : Bool) (X Y : List (AIns V A)) (phis : List (Nat × Nat)) (s0 : Env V × Mem V A) :
    Option (Env V × Mem V A × List V) :=
  (run ((X ++ Y).map AIns.conv) s0).map
    (fun s => (s.1, s.2, phis.map (fun p => if b then s.1 p.1 else s.1 p.2)))

/-- The SSA facts fe_ifconv's input has (X and Y are distinct blocks whose only predecessor is B). -/
structure SSA (SX SY : Nat → Prop) (e0 : Env V) (m0 : Mem V A) (X Y : List (AIns V A))
    (phis : List (Nat × Nat)) : Prop where
  dx : ∀ i ∈ X, SX i.dst
  dy : ∀ i ∈ Y, SY i.dst
  disj : ∀ r, SX r → ¬ SY r
  yind : ∀ i ∈ Y, IndepOf SX i
  rx : ∀ i ∈ X, ReloadOK SX e0 m0 i
  ry : ∀ i ∈ Y, ReloadOK SY e0 m0 i
  tv : ∀ p ∈ phis, ¬ SY p.1
  fv : ∀ p ∈ phis, ¬ SX p.2

theorem map_conv_append (X Y : List (AIns V A)) :
    (X ++ Y).map AIns.conv = X.map AIns.conv ++ Y.map AIns.conv := List.map_append ..

/-- The converted region never faults, never writes memory. -/
theorem convRegion_total (b : Bool) (SX SY : Nat → Prop) (X Y : List (AIns V A)) (phis : List (Nat × Nat))
    (e0 : Env V) (m0 : Mem V A) (hX : ∀ i ∈ X, SX i.dst) (hY : ∀ i ∈ Y, SY i.dst) :
    ∃ e v, convRegion b X Y phis (e0, m0) = some (e, m0, v) := by
  obtain ⟨e1, h1, _⟩ := conv_total SX X e0 m0 hX
  obtain ⟨e2, h2, _⟩ := conv_total SY Y e1 m0 hY
  refine ⟨e2, phis.map (fun p => if b then e2 p.1 else e2 p.2), ?_⟩
  simp [convRegion, run_append, h1, h2]

/-- **The main theorem.** Whenever the branch form runs the selected side without fault, the select form gives the
same memory, the same phi values, and the same registers outside the arms. -/
theorem region_sound (b : Bool) (SX SY : Nat → Prop) (X Y : List (AIns V A)) (phis : List (Nat × Nat))
    (e0 : Env V) (m0 : Mem V A) (h : SSA SX SY e0 m0 X Y phis)
    (s1 : Env V × Mem V A × List V) (ho : origRegion b X Y phis (e0, m0) = some s1) :
    ∃ s2, convRegion b X Y phis (e0, m0) = some s2 ∧ s2.2.1 = s1.2.1 ∧ s2.2.2 = s1.2.2 ∧
      Agree (fun r => SX r ∨ SY r) s2.1 s1.1 := by
  cases b with
  | true =>
    simp only [origRegion, ite_true] at ho
    cases hx : run (X.map AIns.orig) (e0, m0) with
    | none => simp [hx] at ho
    | some sX =>
      simp only [hx, Option.map_some, Option.some.injEq] at ho
      subst ho
      -- the orig run of X leaves memory m0 (it is the conv run)
      have hc := orig_conv SX e0 m0 X e0 h.dx h.rx (fun _ _ => rfl) sX hx
      obtain ⟨eX, hcX, _⟩ := conv_total SX X e0 m0 h.dx
      rw [hcX] at hc
      cases hc
      obtain ⟨eY, hcY, hagY⟩ := conv_total SY Y eX m0 h.dy
      refine ⟨(eY, m0, phis.map (fun p => if true then eY p.1 else eY p.2)),
        by simp [convRegion, run_append, hcX, hcY], rfl, ?_, ?_⟩
      · simp only [ite_true]
        apply List.map_congr_left
        intro p hp
        exact hagY p.1 (h.tv p hp)
      · intro r hr
        exact hagY r (fun hy => hr (Or.inr hy))
  | false =>
    simp only [origRegion] at ho
    simp only [Bool.false_eq_true, ite_false] at ho
    cases hy : run (Y.map AIns.orig) (e0, m0) with
    | none => simp [hy] at ho
    | some sY =>
      simp only [hy, Option.map_some, Option.some.injEq] at ho
      subst ho
      have hc := orig_conv SY e0 m0 Y e0 h.dy h.ry (fun _ _ => rfl) sY hy
      obtain ⟨eX, hcX, hagX⟩ := conv_total SX X e0 m0 h.dx
      -- Y from eX vs Y from e0: they agree outside SX
      have hYnX : ∀ i ∈ Y, ¬ SX i.dst := fun i hi hx => h.disj _ hx (h.dy i hi)
      obtain ⟨f, f', hf, hf', hag⟩ := conv_agree SX Y eX e0 m0 hYnX h.yind hagX
      rw [hf'] at hc
      cases hc
      refine ⟨(f, m0, phis.map (fun p => if false then f p.1 else f p.2)),
        by simp [convRegion, run_append, hcX, hf], rfl, ?_, ?_⟩
      · simp only [Bool.false_eq_true, ite_false]
        apply List.map_congr_left
        intro p hp
        exact hag p.2 (h.fv p hp)
      · intro r hr
        exact hag r (fun hx => hr (Or.inl hx))

/-- Any continuation that reads no arm register (J's body and everything after it: SSA dominance, the arms dominate
nothing outside themselves) computes the same from the two forms. -/
theorem region_cont {R : Type} (b : Bool) (SX SY : Nat → Prop) (X Y : List (AIns V A)) (phis : List (Nat × Nat))
    (e0 : Env V) (m0 : Mem V A) (h : SSA SX SY e0 m0 X Y phis)
    (k : Env V → Mem V A → List V → R)
    (hk : ∀ e e' m v, Agree (fun r => SX r ∨ SY r) e e' → k e m v = k e' m v)
    (s1 : Env V × Mem V A × List V) (ho : origRegion b X Y phis (e0, m0) = some s1) :
    ∃ s2, convRegion b X Y phis (e0, m0) = some s2 ∧ k s2.1 s2.2.1 s2.2.2 = k s1.1 s1.2.1 s1.2.2 := by
  obtain ⟨s2, h2, hm, hv, ha⟩ := region_sound b SX SY X Y phis e0 m0 h s1 ho
  exact ⟨s2, h2, by rw [hm, hv]; exact hk _ _ _ _ ha⟩

/-! ## 3. Flags and the reload's address key -/

/-- Expression trees over registers, as fe_ifconv's `keyer` expands pure definitions: binary ops (a unary op such
as zext uses its operand twice) with a poison-flag bit, and selects. -/
inductive Ex (O : Type) where
  | leaf (r : Nat)
  | bin (o : O) (fl : Bool) (a b : Ex O)
  | sel (c a b : Ex O)

/-- Op semantics on words: the plain op, its flagged form (`none` = poison), which returns the plain value or
poison (nsw, nuw, exact, inbounds, disjoint, nneg all do), and the select's test. -/
structure Ops (O W : Type) where
  plain : O → W → W → W
  flagged : O → W → W → Option W
  refine : ∀ o x y, flagged o x y = some (plain o x y) ∨ flagged o x y = none
  test : W → Bool

/-- LLVM's evaluation, `none` = poison: ops are poison-strict, a select is poison only through its condition or its
chosen operand. -/
def eval {O W : Type} (P : Ops O W) (e : Nat → Option W) : Ex O → Option W
  | .leaf r => e r
  | .bin o fl a b =>
    match eval P e a, eval P e b with
    | some x, some y => if fl then P.flagged o x y else some (P.plain o x y)
    | _, _ => none
  | .sel c a b =>
    match eval P e c with
    | none => none
    | some w => if P.test w then eval P e a else eval P e b

/-- fe_ifconv's key: the flags dropped. -/
def strip {O : Type} : Ex O → Ex O
  | .leaf r => .leaf r
  | .bin o _ a b => .bin o false (strip a) (strip b)
  | .sel c a b => .sel (strip c) (strip a) (strip b)

theorem eval_strip {O W : Type} (P : Ops O W) (e : Nat → Option W) :
    ∀ x : Ex O, eval P e x = eval P e (strip x) ∨ eval P e x = none
  | .leaf r => Or.inl rfl
  | .bin o fl a b => by
    rcases eval_strip P e a with ha | ha
    · rcases eval_strip P e b with hb | hb
      · simp only [eval, strip]
        rw [← ha, ← hb]
        cases eval P e a with
        | none => exact Or.inl rfl
        | some x =>
          cases eval P e b with
          | none => exact Or.inl rfl
          | some y =>
            cases fl with
            | false => exact Or.inl rfl
            | true =>
              simp only [ite_true, Bool.false_eq_true, ite_false]
              exact P.refine o x y
      · right; simp only [eval, hb]; cases eval P e a <;> rfl
    · right; simp only [eval, ha]
  | .sel c a b => by
    rcases eval_strip P e c with hc | hc
    · simp only [eval, strip]
      rw [← hc]
      cases eval P e c with
      | none => exact Or.inl rfl
      | some w =>
        cases ht : P.test w
        · simp only [ht, Bool.false_eq_true, ite_false]; exact eval_strip P e b
        · simp only [ht, ite_true]; exact eval_strip P e a
    · right; simp only [eval, hc]

/-- Two expressions with the same key are equal wherever neither is poison. -/
theorem same_key {O W : Type} (P : Ops O W) (e : Nat → Option W) (x y : Ex O) (hk : strip x = strip y)
    (hx : eval P e x ≠ none) (hy : eval P e y ≠ none) : eval P e x = eval P e y := by
  rcases eval_strip P e x with h1 | h1
  · rcases eval_strip P e y with h2 | h2
    · rw [h1, h2, hk]
    · exact absurd h2 hy
  · exact absurd h1 hx

/-- `ReloadOK`'s address condition from fe_ifconv's syntactic check: B's load address expression `xB` evaluated to
`x0` (B's load did not fault, so it was not poison), the memory after B holds B's loaded value `v0` there (no store
after the load), and the reload's address expression `xR` has the same key. Then the reload's address is UB (poison)
or `x0`, holding `v0`. -/
theorem reloadOK_of_key {O W : Type} (P : Ops O W) (e : Nat → Option W) (xB xR : Ex O) (hk : strip xB = strip xR)
    (x0 : W) (hB : eval P e xB = some x0) {M : Type} (m0 : W → Option M) (v0 : M) (hm : m0 x0 = some v0) :
    eval P e xR = none ∨ ∃ x, eval P e xR = some x ∧ m0 x = some v0 := by
  cases hR : eval P e xR with
  | none => exact Or.inl rfl
  | some x =>
    right
    refine ⟨x, rfl, ?_⟩
    have := same_key P e xB xR hk (by rw [hB]; exact Option.some_ne_none _) (by rw [hR]; exact Option.some_ne_none _)
    rw [hB, hR] at this
    cases this
    exact hm

/-! ## 4. Memory order (Q2): dropping a reload in a sequential trace -/

/-- One access of a sequential trace. -/
inductive Acc (A V : Type) where
  | load (a : A)
  | store (a : A) (v : V)

def Acc.isStore {A V : Type} : Acc A V → Bool
  | .load _ => false
  | .store _ _ => true

/-- Memory after a trace. -/
def memAfter {A V : Type} [DecidableEq A] : List (Acc A V) → (A → V) → (A → V)
  | [], m => m
  | .load _ :: t, m => memAfter t m
  | .store a v :: t, m => memAfter t (fun x => if x = a then v else m x)

theorem memAfter_append {A V : Type} [DecidableEq A] (p q : List (Acc A V)) (m : A → V) :
    memAfter (p ++ q) m = memAfter q (memAfter p m) := by
  induction p generalizing m with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | load a => exact ih m
    | store a v => exact ih _

theorem memAfter_noStore {A V : Type} [DecidableEq A] (t : List (Acc A V)) (m : A → V)
    (h : ∀ x ∈ t, x.isStore = false) : memAfter t m = m := by
  induction t generalizing m with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | load a => exact ih m (fun y hy => h y (List.mem_cons_of_mem _ hy))
    | store a v => simp [Acc.isStore] at h

/-- The value a load at the end of `pre` reads is `memAfter pre m a`. A reload of `a` after `pre ++ [load a] ++ mid`
with no store in `mid` reads what the first load read. -/
theorem reload_reads_same {A V : Type} [DecidableEq A] (pre mid : List (Acc A V)) (a : A) (m : A → V)
    (h : ∀ x ∈ mid, x.isStore = false) :
    memAfter (pre ++ [.load a] ++ mid) m a = memAfter pre m a := by
  rw [memAfter_append, memAfter_noStore mid _ h, memAfter_append]
  rfl

/-- Deleting a load from a trace changes no memory state: the state after any prefix that contains it equals the
state after that prefix without it, so every other access sees the same memory, and the final memory is the same. -/
theorem drop_load_mem {A V : Type} [DecidableEq A] (p q : List (Acc A V)) (a : A) (m : A → V) :
    memAfter (p ++ .load a :: q) m = memAfter (p ++ q) m := by
  rw [memAfter_append, memAfter_append]
  rfl

/-- Program order within the iteration (positions): the earlier load L at `i`, the reload R at `j > i`, no store at
any position strictly between. Every store position `k` is before R iff it is before L (`k ≠ i`: L is a load). So
every RAW / WAR / WAW pair the reload was in, the earlier load is in with the same orientation. -/
theorem reload_store_order (isStore : Nat → Bool) (i j k : Nat) (hij : i < j)
    (hnone : ∀ p, i < p → p < j → isStore p = false) (hk : isStore k = true) (hki : k ≠ i) :
    k < j ↔ k < i := by
  constructor
  · intro hkj
    rcases Nat.lt_or_gt_of_ne hki with h | h
    · exact h
    · have := hnone k h hkj
      rw [hk] at this
      exact absurd this (by decide)
  · intro h; exact Nat.lt_trans h hij

/-! ## 5. Negative controls -/

/-- Swapping a select's operands gives the wrong phi value (X writes 1 to r0, Y writes 2 to r1; the phi is (r0, r1);
on the true side the branch form gives 1, the swapped select 2). -/
theorem ctl_swap :
    let X : List (AIns Nat Nat) := [.op 0 (fun _ => 1)]
    let Y : List (AIns Nat Nat) := [.op 1 (fun _ => 2)]
    (origRegion true X Y [(0, 1)] (fun _ => 0, fun _ => none)).map (·.2.2) = some [1] ∧
    (convRegion true X Y [(1, 0)] (fun _ => 0, fun _ => none)).map (·.2.2) = some [2] := by
  constructor <;> rfl

/-- A store between B's load and the reload: the reload reads the stored value, not B's. -/
theorem ctl_store_between :
    memAfter ([] ++ [Acc.load 0] ++ [Acc.store 0 5]) (fun _ : Nat => (0 : Nat)) 0 ≠
      memAfter ([] : List (Acc Nat Nat)) (fun _ => 0) 0 := by decide

/-- A divider by zero on the side not taken: the branch form (true side only) runs, the both-arms form faults. -/
theorem ctl_fault_discarded :
    let div0 : Ins Nat Nat := .eff (fun _ _ => none)
    let X : List (Ins Nat Nat) := [.op 0 (fun _ => 1)]
    let Y : List (Ins Nat Nat) := [div0]
    (run X (fun _ => 0, fun _ => none)).isSome = true ∧ run (X ++ Y) (fun _ => 0, fun _ => none) = none := by
  constructor <;> rfl

/-- Without SSA (Y reads r0, which X writes): running X first changes Y's phi value on the false side. -/
theorem ctl_ssa :
    let X : List (AIns Nat Nat) := [.op 0 (fun _ => 7)]
    let Y : List (AIns Nat Nat) := [.op 1 (fun e => e 0)]
    (origRegion false X Y [(0, 1)] (fun _ => 0, fun _ => none)).map (·.2.2) = some [0] ∧
    (convRegion false X Y [(0, 1)] (fun _ => 0, fun _ => none)).map (·.2.2) = some [7] := by
  constructor <;> rfl

end Formal.Rewrite.IfConv
