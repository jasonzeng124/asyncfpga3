import Formal.Rewrite.ExitMerge

/-!
# Formal.Rewrite.ExitMergeV2 — step 4h v2: the WIDENED latch (research's `fe_exitmerge_v2.patch`, md5 54d8d835;
`bdc/fe_exitmerge.py` md5 cb0e9f8f), on top of A107's model (`ExitMerge.lean`) (shard A, A110, 2026-12-22,
research's on-call ask of 18:39 UTC)

**Problem, plainly.** v1 moved only `%in = add %i, C` and `%c = icmp ...` from the latch T into the header H. v2 moves
any latch whose instructions are one-entry phis (copies) and `add sub mul shl lshr ashr and or xor icmp select zext
sext trunc`, with any flags, and whose branch condition is any i1 value. All of T now also runs on the trip that
leaves by the break (E1), where the original never ran it. Is that still the same program? Can such an instruction
be poison or UB on that trip?

**The model.** A107's `Loop` takes T as an abstract partial function `t` with three hypotheses (`Loop.WF`): T never
faults, writes only its own registers `W`, and `%f` reads none of them. Here T is concrete:
* `Val`: an LLVM integer value, a word of any width or `poison`.
* `Instr`: v2's allow-list with every flag LLVM 18+ gives these opcodes (nuw / nsw / exact / disjoint / samesign /
  nneg), a one-entry phi as `copy`, and the four dividers, which v2 refuses (they are here for the controls).
* `evalI`: LangRef's semantics of each opcode, flags included: a violated flag gives `poison`; a poison operand gives
  `poison`; `select` gives poison only for a poison condition or a poison CHOSEN operand. `none` is immediate UB; only
  the dividers have it (a zero divisor; INT_MIN / -1 for sdiv / srem). Ill-typed operands (width mismatch: never in
  verified IR) give `poison`.
* `runT p`: T's straight-line code, a list of (destination register, instruction).
* `mkLoop`: A107's `Loop` with `t := runT p`, `W :=` p's destinations, `%f` and `%c` read from registers `rf`, `rc`.

**Proved.**
* `evalI_total` / `runT_total`: an allow-listed instruction / program never faults, for every register file, poison
  included. `runT_frame`: T writes only its destinations.
* `wf_v2` and **`merge_sound_v2`**: for every allow-listed T and every `%f` register that T does not write (`%f` is
  defined in H, and T's destinations are fresh SSA names), A107's `merge_sound` holds: same H count, same exit, the
  same state at E2, the same memory and every non-T register at E1. `merge_ub_free_v2`: no new UB. `%c` may be ANY
  register (a value of T, of H, or from before the loop), as v2 allows.
* **Copies** (`copy_elim`, `orig_copy`): replacing a one-entry phi `%d = phi [%r, %H]` in T by its value -- dropping it
  from T and making every reader of `%d` (T's later instructions, `%c`, H's back-edge phis, E2) read `%r` -- gives the
  same original loop: the same outcome, the same states at H's entries and at E1, and at E2 a state that reads the
  same through the renaming. Premises: `%r` is not written by T (it comes from H or before), `%d` is written once, and
  no instruction before the copy reads `%d` (SSA). So v2's copy step composes with `merge_sound_v2`.
* **Q2** (`wovf_poison`, `wovf_exits_E1`): research's t_wovf trip, concretely: at i = 46340 (i32), T's `add nsw` +
  `mul nsw` + `icmp sle` give `%sq = poison` and `%c = poison`, and the merged branch still leaves (the select takes
  the constant), and X dispatches to E1. Poison: yes. UB: no.
* `prime_mul_wraps`: prime's `mul i32` has no flags; at i = 65537 it wraps to a word, it is not poison.

**Controls.**
* `ctl_udiv_E1`: a `udiv` (refused by v2) whose divisor is 0 on the E1 trip faults in the merged loop and not in the
  original: the allow-list is needed.
* `ctl_and_E1`: the merged branch as LLVM's `and i1 %f', %c` (in place of the select) is poison on the same t_wovf
  trip: the select form is needed (A107's `ctl_and_poison`, now on a real widened latch).
* `ctl_copy_early_read`: if an instruction before the copy read `%d`, the renaming would change T's result: the SSA
  premise is needed.

**Not shown.** That `fe_exitmerge.py`'s text rewriting implements this (the differential in
`formal/tools-A/exitmerge/`); that its opcode reading (`opcode()`, the allow-list check) sees every instruction of T
(read, A110); anything after step 4h (A107: step 5 metadata only, translate-llvm-to-std drops every flag); the
hardware (no poison there: A107 `sel_and`); timing.
-/

namespace Formal.Rewrite.ExitMergeV2

open Formal.Rewrite.ExitMerge

/-! ## 1. Values, instructions, semantics -/

/-- An LLVM integer value: a word of width `w`, or poison. -/
inductive Val where
  | poison
  | word (w : Nat) (x : BitVec w)
deriving DecidableEq

/-- The binary opcodes of v2's allow-list, with their flags. -/
inductive Bin where
  | add (nuw nsw : Bool)
  | sub (nuw nsw : Bool)
  | mul (nuw nsw : Bool)
  | shl (nuw nsw : Bool)
  | lshr (exact : Bool)
  | ashr (exact : Bool)
  | and
  | or (disjoint : Bool)
  | xor

/-- icmp predicates. -/
inductive Pred where
  | eq | ne | ugt | uge | ult | ule | sgt | sge | slt | sle

/-- An operand: a register or a constant. -/
inductive Opd where
  | reg (r : Nat)
  | const (v : Val)

/-- T's instructions: v2's allow-list (and the copy), plus the four dividers v2 refuses. -/
inductive Instr where
  | bin (op : Bin) (a b : Opd)
  | icmp (samesign : Bool) (p : Pred) (a b : Opd)
  | select (c a b : Opd)
  | zext (nneg : Bool) (w : Nat) (a : Opd)
  | sext (w : Nat) (a : Opd)
  | trunc (nuw nsw : Bool) (w : Nat) (a : Opd)
  | copy (a : Opd)
  | udiv (exact : Bool) (a b : Opd)
  | sdiv (exact : Bool) (a b : Opd)
  | urem (a b : Opd)
  | srem (a b : Opd)

/-- v2's L3: the opcodes it takes. -/
def Instr.allowed : Instr → Bool
  | .udiv .. => false
  | .sdiv .. => false
  | .urem .. => false
  | .srem .. => false
  | _ => true

def Opd.get (e : Env Val) : Opd → Val
  | .reg r => e r
  | .const v => v

/-- `poison` if the flag condition is violated, else the word. -/
def pz {w : Nat} (bad : Bool) (x : BitVec w) : Val := if bad then .poison else .word w x

/-- The signed range of width `w`. -/
def sIn (w : Nat) (i : Int) : Bool := decide (-(2 ^ (w - 1) : Int) ≤ i ∧ i < 2 ^ (w - 1))

/-- LangRef's semantics of the binary opcodes on two words of width `w`. -/
def evalBin : Bin → (w : Nat) → BitVec w → BitVec w → Val
  | .add nuw nsw, w, x, y =>
    pz ((nuw && decide (2 ^ w ≤ x.toNat + y.toNat)) || (nsw && !sIn w (x.toInt + y.toInt))) (x + y)
  | .sub nuw nsw, w, x, y =>
    pz ((nuw && decide (x.toNat < y.toNat)) || (nsw && !sIn w (x.toInt - y.toInt))) (x - y)
  | .mul nuw nsw, w, x, y =>
    pz ((nuw && decide (2 ^ w ≤ x.toNat * y.toNat)) || (nsw && !sIn w (x.toInt * y.toInt))) (x * y)
  | .shl nuw nsw, w, x, y =>
    if w ≤ y.toNat then .poison
    else pz ((nuw && ((x <<< y.toNat) >>> y.toNat != x)) || (nsw && ((x <<< y.toNat).sshiftRight y.toNat != x)))
      (x <<< y.toNat)
  | .lshr ex, w, x, y =>
    if w ≤ y.toNat then .poison else pz (ex && ((x >>> y.toNat) <<< y.toNat != x)) (x >>> y.toNat)
  | .ashr ex, w, x, y =>
    if w ≤ y.toNat then .poison else pz (ex && ((x.sshiftRight y.toNat) <<< y.toNat != x)) (x.sshiftRight y.toNat)
  | .and, _, x, y => .word _ (x &&& y)
  | .or dj, _, x, y => pz (dj && (x &&& y != 0)) (x ||| y)
  | .xor, _, x, y => .word _ (x ^^^ y)

def evalPred {w : Nat} : Pred → BitVec w → BitVec w → Bool
  | .eq, x, y => x == y
  | .ne, x, y => x != y
  | .ugt, x, y => y.ult x
  | .uge, x, y => y.ule x
  | .ult, x, y => x.ult y
  | .ule, x, y => x.ule y
  | .sgt, x, y => y.slt x
  | .sge, x, y => y.sle x
  | .slt, x, y => x.slt y
  | .sle, x, y => x.sle y

/-- Two operands of one width (else poison: ill-typed, never in verified IR). -/
def lift2 (a b : Val) (k : (w : Nat) → BitVec w → BitVec w → Val) : Val :=
  match a, b with
  | .word w x, .word w' y => if h : w' = w then k w x (h ▸ y) else .poison
  | _, _ => .poison

/-- The same, for the dividers, which can fault (`none`). -/
def lift2o (a b : Val) (k : (w : Nat) → BitVec w → BitVec w → Option Val) : Option Val :=
  match a, b with
  | .word w x, .word w' y => if h : w' = w then k w x (h ▸ y) else some .poison
  | _, _ => some .poison

/-- An i1 as a branch / select condition (`none`: poison or ill-typed). -/
def i1 : Val → Option Bool
  | .word w x => if w = 1 then some (x.toNat == 1) else none
  | .poison => none

def ofBool (b : Bool) : Val := .word 1 (BitVec.ofBool b)

/-- LangRef's semantics of one instruction; `none` is immediate UB. -/
def evalI (i : Instr) (e : Env Val) : Option Val :=
  match i with
  | .bin op a b => some (lift2 (a.get e) (b.get e) (evalBin op))
  | .icmp ss p a b => some (lift2 (a.get e) (b.get e) fun _ x y => if ss && (x.msb != y.msb) then .poison
      else ofBool (evalPred p x y))
  | .select c a b => some (match i1 (c.get e) with
      | some true => a.get e
      | some false => b.get e
      | none => .poison)
  | .zext nn w a => some (match a.get e with
      | .word _ x => pz (nn && x.msb) (x.setWidth w)
      | .poison => .poison)
  | .sext w a => some (match a.get e with
      | .word _ x => .word w (x.signExtend w)
      | .poison => .poison)
  | .trunc nuw nsw w a => some (match a.get e with
      | .word w0 x => pz ((nuw && ((x.setWidth w).setWidth w0 != x)) || (nsw && ((x.setWidth w).signExtend w0 != x)))
          (x.setWidth w)
      | .poison => .poison)
  | .copy a => some (a.get e)
  | .udiv ex a b => lift2o (a.get e) (b.get e) fun _ x y =>
      if y = 0 then none else some (pz (ex && (x % y != 0)) (x / y))
  | .sdiv ex a b => lift2o (a.get e) (b.get e) fun w x y =>
      if y = 0 ∨ (x = BitVec.intMin w ∧ y = BitVec.allOnes w) then none
      else some (pz (ex && (x.srem y != 0)) (x.sdiv y))
  | .urem a b => lift2o (a.get e) (b.get e) fun _ x y => if y = 0 then none else some (.word _ (x % y))
  | .srem a b => lift2o (a.get e) (b.get e) fun w x y =>
      if y = 0 ∨ (x = BitVec.intMin w ∧ y = BitVec.allOnes w) then none else some (.word _ (x.srem y))

/-- Register update. -/
def upd (e : Env Val) (d : Nat) (v : Val) : Env Val := fun r => if r = d then v else e r

/-- T's straight-line code: (destination, instruction), in T's order. -/
def runT : List (Nat × Instr) → Env Val → Option (Env Val)
  | [], e => some e
  | (d, i) :: p, e =>
    match evalI i e with
    | none => none
    | some v => runT p (upd e d v)

/-- T's destinations. -/
def dsts (p : List (Nat × Instr)) : List Nat := p.map Prod.fst

/-! ## 2. An allow-listed T is total and writes only its destinations -/

theorem evalI_total (i : Instr) (hi : i.allowed = true) (e : Env Val) : ∃ v, evalI i e = some v := by
  cases i <;> simp [Instr.allowed] at hi <;> exact ⟨_, rfl⟩

theorem runT_total : ∀ (p : List (Nat × Instr)), (∀ x ∈ p, x.2.allowed = true) →
    ∀ e, ∃ e', runT p e = some e'
  | [], _, e => ⟨e, rfl⟩
  | (d, i) :: p, hp, e => by
    obtain ⟨v, hv⟩ := evalI_total i (hp (d, i) (by simp)) e
    obtain ⟨e', he'⟩ := runT_total p (fun x hx => hp x (by simp [hx])) (upd e d v)
    exact ⟨e', by simp [runT, hv, he']⟩

theorem runT_frame : ∀ (p : List (Nat × Instr)) (e e' : Env Val), runT p e = some e' →
    ∀ r, r ∉ dsts p → e' r = e r
  | [], e, e', h, r, _ => by simp [runT] at h; subst h; rfl
  | (d, i) :: p, e, e', h, r, hr => by
    simp only [runT] at h
    cases hv : evalI i e with
    | none => simp [hv] at h
    | some v =>
      simp only [hv] at h
      have hr' : r ∉ dsts p := fun hh => hr (by simp [dsts] at hh ⊢; exact Or.inr hh)
      have hrd : r ≠ d := fun hh => hr (by simp [dsts, hh])
      rw [runT_frame p _ _ h r hr']
      simp [upd, hrd]

/-! ## 3. v2 is an instance of A107's merge_sound -/

/-- The two-block loop with T = `runT p`, `%f` in register `rf` and `%c` in register `rc` (any register). -/
def mkLoop {M : Type} (hb : St Val M → Option (St Val M)) (rf : Nat) (fT : Bool) (p : List (Nat × Instr))
    (rc : Nat) (cT : Bool) (back : Env Val → Env Val) : Loop Val M where
  hb := hb
  f := fun e => i1 (e rf)
  fT := fT
  t := runT p
  W := fun r => r ∈ dsts p
  c := fun e => i1 (e rc)
  cT := cT
  back := back

theorem wf_v2 {M : Type} (hb : St Val M → Option (St Val M)) (rf : Nat) (fT : Bool) (p : List (Nat × Instr))
    (rc : Nat) (cT : Bool) (back : Env Val → Env Val)
    (hall : ∀ x ∈ p, x.2.allowed = true) (hrf : rf ∉ dsts p) :
    (mkLoop hb rf fT p rc cT back).WF where
  t_total := fun e => runT_total p hall e
  t_frame := fun e e2 h r hr => runT_frame p e e2 h r hr
  f_reads := fun e e' hag => by
    show i1 (e rf) = i1 (e' rf)
    rw [hag rf hrf]

/-- **v2's merge is sound**: A107's theorem for every allow-listed latch, flags and poison included, and any `%c`. -/
theorem merge_sound_v2 {M : Type} (hb : St Val M → Option (St Val M)) (rf : Nat) (fT : Bool)
    (p : List (Nat × Instr)) (rc : Nat) (cT : Bool) (back : Env Val → Env Val)
    (hall : ∀ x ∈ p, x.2.allowed = true) (hrf : rf ∉ dsts p) :
    ∀ n s, (mkLoop hb rf fT p rc cT back).Rel ((mkLoop hb rf fT p rc cT back).orig n s)
      ((mkLoop hb rf fT p rc cT back).merged n s) :=
  merge_sound (wf_v2 hb rf fT p rc cT back hall hrf)

theorem merge_ub_free_v2 {M : Type} (hb : St Val M → Option (St Val M)) (rf : Nat) (fT : Bool)
    (p : List (Nat × Instr)) (rc : Nat) (cT : Bool) (back : Env Val → Env Val)
    (hall : ∀ x ∈ p, x.2.allowed = true) (hrf : rf ∉ dsts p) (n : Nat) (s : St Val M)
    (hn : (mkLoop hb rf fT p rc cT back).orig n s ≠ .ub) :
    (mkLoop hb rf fT p rc cT back).merged n s ≠ .ub :=
  merge_ub_free (wf_v2 hb rf fT p rc cT back hall hrf) n s hn

/-! ## 4. Copies: a one-entry phi of T leaves with T -/

/-- The registers an operand / instruction reads. -/
def Opd.reads : Opd → List Nat
  | .reg r => [r]
  | .const _ => []

def Instr.reads : Instr → List Nat
  | .bin _ a b => a.reads ++ b.reads
  | .icmp _ _ a b => a.reads ++ b.reads
  | .select c a b => c.reads ++ a.reads ++ b.reads
  | .zext _ _ a => a.reads
  | .sext _ a => a.reads
  | .trunc _ _ _ a => a.reads
  | .copy a => a.reads
  | .udiv _ a b => a.reads ++ b.reads
  | .sdiv _ a b => a.reads ++ b.reads
  | .urem a b => a.reads ++ b.reads
  | .srem a b => a.reads ++ b.reads

/-- Read `r` where `d` was read. -/
def Opd.ren (d r : Nat) : Opd → Opd
  | .reg x => .reg (if x = d then r else x)
  | .const v => .const v

def Instr.ren (d r : Nat) : Instr → Instr
  | .bin op a b => .bin op (a.ren d r) (b.ren d r)
  | .icmp ss p a b => .icmp ss p (a.ren d r) (b.ren d r)
  | .select c a b => .select (c.ren d r) (a.ren d r) (b.ren d r)
  | .zext nn w a => .zext nn w (a.ren d r)
  | .sext w a => .sext w (a.ren d r)
  | .trunc nuw nsw w a => .trunc nuw nsw w (a.ren d r)
  | .copy a => .copy (a.ren d r)
  | .udiv ex a b => .udiv ex (a.ren d r) (b.ren d r)
  | .sdiv ex a b => .sdiv ex (a.ren d r) (b.ren d r)
  | .urem a b => .urem (a.ren d r) (b.ren d r)
  | .srem a b => .srem (a.ren d r) (b.ren d r)

/-- Any reader after T, renamed: read `r` where it read `d`. -/
def σ (d r : Nat) (e : Env Val) : Env Val := upd e d (e r)

theorem Opd.get_congr (a : Opd) {e e' : Env Val} (h : ∀ x ∈ a.reads, e x = e' x) : a.get e = a.get e' := by
  cases a <;> simp_all [Opd.get, Opd.reads]

theorem evalI_congr (i : Instr) {e e' : Env Val} (h : ∀ x ∈ i.reads, e x = e' x) : evalI i e = evalI i e' := by
  have ga : ∀ a : Opd, (∀ x ∈ a.reads, x ∈ i.reads) → a.get e = a.get e' :=
    fun a ha => a.get_congr (fun x hx => h x (ha x hx))
  cases i with
  | bin op a b =>
    simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx]), ga b (by intro x hx; simp [Instr.reads, hx])]
  | icmp ss p a b =>
    simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx]), ga b (by intro x hx; simp [Instr.reads, hx])]
  | select c a b =>
    simp only [evalI]
    rw [ga c (by intro x hx; simp [Instr.reads, hx]), ga a (by intro x hx; simp [Instr.reads, hx]),
      ga b (by intro x hx; simp [Instr.reads, hx])]
  | zext nn w a => simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx])]
  | sext w a => simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx])]
  | trunc nuw nsw w a => simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx])]
  | copy a => simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx])]
  | udiv ex a b =>
    simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx]), ga b (by intro x hx; simp [Instr.reads, hx])]
  | sdiv ex a b =>
    simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx]), ga b (by intro x hx; simp [Instr.reads, hx])]
  | urem a b =>
    simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx]), ga b (by intro x hx; simp [Instr.reads, hx])]
  | srem a b =>
    simp only [evalI]; rw [ga a (by intro x hx; simp [Instr.reads, hx]), ga b (by intro x hx; simp [Instr.reads, hx])]

/-- Reading `r` for `d` gives the same value where `d` and `r` hold the same value. -/
theorem Opd.get_ren (a : Opd) {e : Env Val} {d r : Nat} (h : e d = e r) : (a.ren d r).get e = a.get e := by
  cases a with
  | reg x => by_cases hx : x = d <;> simp [Opd.ren, Opd.get, hx, h]
  | const v => rfl

theorem evalI_ren (i : Instr) {e : Env Val} {d r : Nat} (h : e d = e r) : evalI (i.ren d r) e = evalI i e := by
  cases i <;> simp only [Instr.ren, evalI, Opd.get_ren _ h]

theorem Opd.ren_reads (a : Opd) {d r : Nat} (hrd : r ≠ d) : d ∉ (a.ren d r).reads := by
  cases a with
  | reg x =>
    by_cases hx : x = d
    · simp [Opd.ren, Opd.reads, hx, Ne.symm hrd]
    · have hdx : ¬ d = x := fun h => hx h.symm
      simp [Opd.ren, Opd.reads, hx, hdx]
  | const v => simp [Opd.ren, Opd.reads]

theorem Instr.ren_reads (i : Instr) {d r : Nat} (hrd : r ≠ d) : d ∉ (i.ren d r).reads := by
  cases i <;> simp only [Instr.ren, Instr.reads, List.mem_append, not_or] <;>
    simp only [Opd.ren_reads _ hrd, not_false_eq_true, and_self]

/-- The part after the copy: run `p2` (original, from a state where `d` and `r` agree) and `p2` renamed (from a
state that agrees with it outside `d`). Neither writes `r` or `d`. The renamed run ends in a state that agrees with
the original one outside `d`, and the original one still has `d = r`; a fault in one is a fault in the other. -/
theorem copy_tail (d r : Nat) (hrd : r ≠ d) : ∀ (p2 : List (Nat × Instr)) (e e'' : Env Val),
    r ∉ dsts p2 → d ∉ dsts p2 → e d = e r → (∀ x, x ≠ d → e'' x = e x) →
    (runT p2 e = none ∧ runT (p2.map fun (q : Nat × Instr) => (q.1, q.2.ren d r)) e'' = none) ∨
    (∃ e1 e1'', runT p2 e = some e1 ∧ runT (p2.map fun (q : Nat × Instr) => (q.1, q.2.ren d r)) e'' = some e1'' ∧
      e1 d = e1 r ∧ ∀ x, x ≠ d → e1'' x = e1 x)
  | [], e, e'', _, _, hde, hag => Or.inr ⟨e, e'', rfl, rfl, hde, hag⟩
  | (x, i) :: p, e, e'', hr, hd, hde, hag => by
    have hr' : r ∉ dsts p := fun hh => hr (by simp [dsts] at hh ⊢; exact Or.inr hh)
    have hd' : d ∉ dsts p := fun hh => hd (by simp [dsts] at hh ⊢; exact Or.inr hh)
    have hxr : x ≠ r := fun hh => hr (by simp [dsts, hh])
    have hxd : x ≠ d := fun hh => hd (by simp [dsts, hh])
    -- the renamed instruction reads no `d`, so it sees the same in e'' as in e; and in e it equals the original
    have hev : evalI (i.ren d r) e'' = evalI i e := by
      rw [evalI_congr (i.ren d r) (e := e'') (e' := e) (fun y hy => hag y (fun hh => i.ren_reads hrd (hh ▸ hy)))]
      exact evalI_ren i hde
    simp only [List.map, runT, hev]
    cases hv : evalI i e with
    | none => exact Or.inl ⟨rfl, rfl⟩
    | some v =>
      simp only
      refine copy_tail d r hrd p (upd e x v) (upd e'' x v) hr' hd' ?_ ?_
      · simp [upd, Ne.symm hxd, Ne.symm hxr, hde]
      · intro y hy; by_cases hyx : y = x <;> simp [upd, hyx, hag y hy]

/-- A prefix that does not read `d` and writes neither `d` nor `r` runs the same, and keeps `e d` / `e r` apart from
nothing: it is run on both sides unchanged. -/
theorem runT_reads_ok : ∀ (p : List (Nat × Instr)) (e e' : Env Val) (d : Nat),
    (∀ q ∈ p, d ∉ q.2.reads) → d ∉ dsts p → (∀ x, x ≠ d → e' x = e x) →
    (runT p e = none ∧ runT p e' = none) ∨
    (∃ e1 e1', runT p e = some e1 ∧ runT p e' = some e1' ∧ e1 d = e d ∧ e1' d = e' d ∧ ∀ x, x ≠ d → e1' x = e1 x)
  | [], e, e', _, _, _, hag => Or.inr ⟨e, e', rfl, rfl, rfl, rfl, hag⟩
  | (x, i) :: p, e, e', d, hrd, hd, hag => by
    have hd' : d ∉ dsts p := fun hh => hd (by simp [dsts] at hh ⊢; exact Or.inr hh)
    have hxd : x ≠ d := fun hh => hd (by simp [dsts, hh])
    have hev : evalI i e' = evalI i e :=
      evalI_congr i (fun y hy => hag y (fun hh => hrd (x, i) (by simp) (hh ▸ hy)))
    simp only [runT, hev]
    cases hv : evalI i e with
    | none => exact Or.inl ⟨rfl, rfl⟩
    | some v =>
      simp only
      rcases runT_reads_ok p (upd e x v) (upd e' x v) d (fun q hq => hrd q (by simp [hq])) hd'
        (fun y hy => by by_cases hyx : y = x <;> simp [upd, hyx, hag y hy]) with h | ⟨e1, e1', h1, h1', hd1, hd1', hag1⟩
      · exact Or.inl h
      · exact Or.inr ⟨e1, e1', h1, h1', by rw [hd1]; simp [upd, Ne.symm hxd],
          by rw [hd1']; simp [upd, Ne.symm hxd], hag1⟩

/-- **Copy elimination in T.** `p = p1 ++ (d, copy %r) :: p2`, `%r` not written by T, `%d` written once, `p1` does
not read `%d`. Dropping the copy and renaming `%d` to `%r` in `p2` gives `p'`: it faults exactly when `p` does, and
otherwise ends in a state `e''` with `σ d r e'' = e'` (every reader that reads `%r` where it read `%d` sees in `e''`
exactly what the original reader sees in `e'`). -/
theorem copy_elim (p1 p2 : List (Nat × Instr)) (d r : Nat)
    (hr : r ∉ dsts (p1 ++ (d, .copy (.reg r)) :: p2)) (hd1 : d ∉ dsts p1) (hd2 : d ∉ dsts p2)
    (hp1 : ∀ q ∈ p1, d ∉ q.2.reads) (e : Env Val) :
    (runT (p1 ++ (d, .copy (.reg r)) :: p2) e = none ∧
      runT (p1 ++ p2.map fun (q : Nat × Instr) => (q.1, q.2.ren d r)) e = none) ∨
    (∃ e' e'', runT (p1 ++ (d, .copy (.reg r)) :: p2) e = some e' ∧
      runT (p1 ++ p2.map fun (q : Nat × Instr) => (q.1, q.2.ren d r)) e = some e'' ∧ σ d r e'' = e') := by
  have hrd : r ≠ d := fun hh => hr (by simp [dsts, hh])
  have hr1 : r ∉ dsts p1 := fun hh => hr (by simp [dsts] at hh ⊢; exact Or.inl hh)
  have hr2 : r ∉ dsts p2 := fun hh => hr (by simp [dsts] at hh ⊢; exact Or.inr (Or.inr hh))
  -- run p1 alone: the same on both sides
  have split : ∀ (q : List (Nat × Instr)) (rest : List (Nat × Instr)) (e : Env Val),
      runT (q ++ rest) e = (runT q e).bind (runT rest) := by
    intro q; induction q with
    | nil => intro rest e; rfl
    | cons hd tl ih =>
      intro rest e; obtain ⟨x, i⟩ := hd
      simp only [List.cons_append, runT]
      cases evalI i e <;> simp [ih]
  rw [split, split]
  cases h1 : runT p1 e with
  | none => exact Or.inl ⟨rfl, rfl⟩
  | some e1 =>
    simp only [Option.bind_some, runT, evalI, Opd.get]
    -- after the copy: e1[d := e1 r]; on the renamed side: e1 itself
    have hr1v : ∀ x, x ≠ d → (upd e1 d (e1 r)) x = e1 x := fun x hx => by simp [upd, hx]
    rcases copy_tail d r hrd p2 (upd e1 d (e1 r)) e1 hr2 hd2 (by simp [upd, hrd]) (fun x hx => (hr1v x hx).symm)
      with ⟨hn, hn'⟩ | ⟨f1, f1'', hf1, hf1'', hdr, hag⟩
    · exact Or.inl ⟨hn, hn'⟩
    · refine Or.inr ⟨f1, f1'', hf1, hf1'', ?_⟩
      funext x
      by_cases hx : x = d
      · subst hx; simp [σ, upd, hag r hrd, hdr]
      · simp [σ, upd, hx, hag x hx]

/-- **The original loop with T's copy, and with the copy eliminated**, run the same: if T with the copy is `t` and
the eliminated T is `t'` with `σ (t' e) = t e`, and every reader after T (`%c`, the back-edge phis) reads through
`σ`, then the two original loops have the same outcome kind and H count, the same state at E1, and at E2 states
`s2` / `s2'` with `σ s2'.e = s2.e` (E2's readers renamed the same way). -/
def CopyRel {M : Type} (σf : Env Val → Env Val) : Out (St Val M) → Out (St Val M) → Prop
  | .ub, .ub => True
  | .fuel, .fuel => True
  | .exit1 s, .exit1 s' => s = s'
  | .exit2 s, .exit2 s' => s.m = s'.m ∧ σf s'.e = s.e
  | _, _ => False

theorem orig_copy {M : Type} (L L' : Loop Val M) (σf : Env Val → Env Val)
    (hhb : L'.hb = L.hb) (hf : L'.f = L.f) (hfT : L'.fT = L.fT) (hcT : L'.cT = L.cT)
    (hc : ∀ e, L'.c e = L.c (σf e)) (hback : ∀ e, L'.back e = L.back (σf e))
    (ht : ∀ e, (L.t e = none ∧ L'.t e = none) ∨ (∃ e1 e1', L.t e = some e1 ∧ L'.t e = some e1' ∧ σf e1' = e1)) :
    ∀ n s, CopyRel σf (L.orig n s) (L'.orig n s) := by
  intro n
  induction n with
  | zero => intro s; simp [Loop.orig, CopyRel]
  | succ n ih =>
    intro s
    simp only [Loop.orig, hhb, hf, hfT, hcT]
    cases L.hb s with
    | none => simp [CopyRel]
    | some s1 =>
      simp only
      cases L.f s1.e with
      | none => simp [CopyRel]
      | some b =>
        simp only
        by_cases hb : b = L.fT
        · simp only [hb, ite_true]
          rcases ht s1.e with ⟨h1, h1'⟩ | ⟨e1, e1', h1, h1', hσ⟩
          · simp [h1, h1', CopyRel]
          · simp only [h1, h1', hc, hσ, hback]
            cases L.c e1 with
            | none => simp [CopyRel]
            | some cb =>
              simp only
              by_cases hcb : cb = L.cT
              · simp only [hcb, ite_true]; exact ih _
              · simp [hcb, CopyRel, hσ]
        · simp [hb, CopyRel]

/-- The loop after the copy step: T = `p'`, and `%c` and the back edge read through `σ d r`. -/
def mkLoopRen {M : Type} (hb : St Val M → Option (St Val M)) (rf : Nat) (fT : Bool) (p' : List (Nat × Instr))
    (d r rc : Nat) (cT : Bool) (back : Env Val → Env Val) : Loop Val M where
  hb := hb
  f := fun e => i1 (e rf)
  fT := fT
  t := runT p'
  W := fun x => x ∈ dsts p'
  c := fun e => i1 (σ d r e rc)
  cT := cT
  back := fun e => back (σ d r e)

/-- The copy step as v2 does it, on `mkLoop`: T = p1 ++ (d, copy %r) :: p2 against T' = p1 ++ p2 renamed, `%c` and
the back edge read through `σ d r`. -/
theorem orig_copy_v2 {M : Type} (hb : St Val M → Option (St Val M)) (rf : Nat) (fT : Bool)
    (p1 p2 : List (Nat × Instr)) (d r rc : Nat) (cT : Bool) (back : Env Val → Env Val)
    (hr : r ∉ dsts (p1 ++ (d, .copy (.reg r)) :: p2)) (hd1 : d ∉ dsts p1) (hd2 : d ∉ dsts p2)
    (hp1 : ∀ q ∈ p1, d ∉ q.2.reads) (n : Nat) (s : St Val M) :
    CopyRel (σ d r) ((mkLoop hb rf fT (p1 ++ (d, .copy (.reg r)) :: p2) rc cT back).orig n s)
      ((mkLoopRen hb rf fT (p1 ++ p2.map fun (q : Nat × Instr) => (q.1, q.2.ren d r)) d r rc cT back).orig n s) :=
  orig_copy (mkLoop hb rf fT (p1 ++ (d, .copy (.reg r)) :: p2) rc cT back)
    (mkLoopRen hb rf fT (p1 ++ p2.map fun (q : Nat × Instr) => (q.1, q.2.ren d r)) d r rc cT back)
    (σ d r) rfl rfl rfl rfl (fun _ => rfl) (fun _ => rfl) (fun e => copy_elim p1 p2 d r hr hd1 hd2 hp1 e) n s

/-! ## 5. Q2 concretely: research's t_wovf trip, and prime's flagless mul -/

/-- Registers: 0 = %i (H's phi), 1 = %f, 2 = %B; T writes 3 = %in, 4 = %sq, 5 = %c. -/
def wovfT : List (Nat × Instr) :=
  [(3, .bin (.add false true) (.reg 0) (.const (.word 32 1))),
   (4, .bin (.mul false true) (.reg 3) (.reg 3)),
   (5, .icmp false .sle (.reg 4) (.reg 2))]

/-- H's registers on the trip that breaks at i = 46340 (the guard `i >= 46340` set %f = true: leave by E1). -/
def wovfE : Env Val := fun r =>
  if r = 0 then .word 32 46340#32 else if r = 1 then .word 1 1#1 else if r = 2 then .word 32 2147395600#32
  else .poison

theorem wovfT_allowed : ∀ x ∈ wovfT, x.2.allowed = true := by decide

/-- On that trip T computes `%sq = poison` (46341^2 overflows `mul nsw`) and `%c = poison`. -/
theorem wovf_poison : ∃ e2, runT wovfT wovfE = some e2 ∧ i1 (e2 4) = none ∧ i1 (e2 5) = none ∧
    i1 (e2 1) = some true := by
  refine ⟨_, rfl, ?_, ?_, ?_⟩ <;> decide

/-- ... and the merged branch, `select %f, <leave>, %c` (T on the false side of %f), still leaves: the select
takes the constant, not the poison. -/
theorem wovf_exits_E1 : ∃ e2, runT wovfT wovfE = some e2 ∧
    sel (i1 (e2 1)) false (i1 (e2 5)) (!true) = some false := by
  refine ⟨_, rfl, ?_⟩; decide

/-- prime's `%7 = mul i32 %10, %10` has no flags: past the wrap it is a word, not poison. -/
theorem prime_mul_wraps :
    evalI (.bin (.mul false false) (.reg 0) (.reg 0)) (fun _ => .word 32 65537#32) = some (.word 32 131073#32) := by
  decide

/-! ## 6. Controls -/

/-- T with a `udiv` (refused by v2) by H's %f-trip value 0: the merged loop runs it on the E1 trip and faults; the
original, which leaves by E1 first, does not. -/
def udivT : List (Nat × Instr) := [(3, .udiv false (.const (.word 32 100#32)) (.reg 2))]

def zeroE : Env Val := fun r => if r = 1 then .word 1 1#1 else .word 32 0#32

def ctlLoop : Loop Val Unit :=
  mkLoop (fun s => some s) 1 false udivT 3 true (fun e => e)

theorem ctl_udiv_E1 : ctlLoop.orig 1 ⟨zeroE, ()⟩ = .exit1 ⟨zeroE, ()⟩ ∧ ctlLoop.merged 1 ⟨zeroE, ()⟩ = .ub :=
  ⟨rfl, rfl⟩

/-- LLVM's `and i1 %f', %c` in place of the select (`%f'` = "the trip continues by %f") is poison on the t_wovf
trip: branching on it is UB where the original has none. -/
theorem ctl_and_E1 : ∃ e2, runT wovfT wovfE = some e2 ∧ andP (some (!(decide (i1 (e2 1) = some true)))) (i1 (e2 5)) = none := by
  refine ⟨_, rfl, ?_⟩; decide

/-- If an instruction BEFORE the copy read `%d` (not SSA), renaming it would change T's result: `p1` must not read
`%d`. Here p1 = [%9 = add %d, 0] reads the old %d (poison), the renamed form would read %r = 7. -/
theorem ctl_copy_early_read :
    let p1 : List (Nat × Instr) := [(9, .bin .xor (.reg 8) (.const (.word 32 0#32)))]
    let e : Env Val := fun r => if r = 7 then .word 32 7#32 else .poison
    (∃ e', runT (p1 ++ [(8, .copy (.reg 7))]) e = some e' ∧ i1 (e' 9) = none) ∧
    (∃ e'', runT (p1.map fun (q : Nat × Instr) => (q.1, q.2.ren 8 7)) e = some e'' ∧ e'' 9 = .word 32 7#32) := by
  constructor
  · exact ⟨_, rfl, by decide⟩
  · exact ⟨_, rfl, by decide⟩

end Formal.Rewrite.ExitMergeV2
