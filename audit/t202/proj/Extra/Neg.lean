import Src.StoreToken
import Src.MemOrder

/-! T202 (auditor helper): each mutated statement is FALSE (not just unprovable by the given script).
Written against the unmodified sources; each `Mut*` is the headline theorem's statement with one premise removed. -/

namespace T202N
open Formal.Rewrite.StoreToken

/-- memEnd_after_stores_d's conclusion, for given premises -/
def Concl {S : Type} (R : Ring S) (E : ExitD) : Prop :=
  ∀ k e, E.memEnd.ex k → side R.cond R.xb e = true → cnt (side R.cond R.xb) e = k →
    ∀ s j, j ≤ e → (R.comp s).ex j ∧ (R.comp s).t j < E.memEnd.t k

/-- (a1) memEnd_after_stores_d without joinS -/
def MutA1 : Prop := ∀ (R : Ring Unit) (E : ExitD), Copies R.condS R.cond → R.condS.Ord → (∀ s, (R.comp s).Ord) →
  SteerOut R.cExit R.xb R.condS R.cNext → ExitD.OK R E → Concl R E

theorem neg_a1 : ¬ MutA1 := by
  intro H
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, _, h10⟩ := ctl_nojoin
  exact h10 (H RNoJoin EBase h1 h2 h3 h4 h5 0 1 h6 h7 h8 () 1 (Nat.le_refl 1)).2

/-- (a2) the join waits for SOME store only (two stores: `true` joined, `false` not, and late) -/
def MutA2 : Prop := ∀ (R : Ring Bool) (E : ExitD), Copies R.condS R.cond → R.condS.Ord → (∀ s, (R.comp s).Ord) →
  (∃ s0, Waits R.cNext (R.comp s0)) → SteerOut R.cExit R.xb R.condS R.cNext → ExitD.OK R E → Concl R E

def R2 : Ring Bool :=
  { comp := fun b => if b then tComp else cLate, cond := tCond, condT := tCondS, condS := tCondS, ctl := tNext,
    x := tExit, cNext := tNext, cExit := tExit, xb := false }

theorem neg_a2 : ¬ MutA2 := by
  intro H
  obtain ⟨⟨h1, h2, h3, h4, h5⟩, h6⟩ := ok_trace
  obtain ⟨_, _, hl, _⟩ := ctl_nojoin
  have hc : ∀ s, (R2.comp s).Ord := by
    intro s; cases s
    · exact hl ()
    · exact h3 ()
  have := H R2 EBase h1 h2 hc ⟨true, h4 ()⟩ h5 ⟨h6.1, h6.2⟩ 0 1 (by tsimp) (by decide) (by decide) false 1 (Nat.le_refl 1)
  revert this; simp [R2, cLate, EBase, tOne]

/-- (b1) without tapS: the steer's condition is unconstrained -/
def MutB1 : Prop := ∀ (R : Ring Unit) (E : ExitD), R.condS.Ord → (∀ s, (R.comp s).Ord) →
  (∀ s, Waits R.cNext (R.comp s)) → SteerOut R.cExit R.xb R.condS R.cNext → ExitD.OK R E → Concl R E

theorem neg_b1 : ¬ MutB1 := by
  intro H
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, _, h10⟩ := ctl_steer_other_test
  exact h10 (H ROther EOther h1 h2 h3 h4 h5 0 1 h6 h7 h8 () 1 (Nat.le_refl 1)).2

/-- (b2) the steer reads a copy of a different channel (T's control operand, not T's test) -/
def MutB2 : Prop := ∀ (R : Ring Unit) (E : ExitD), Copies R.condS R.ctl → R.condS.Ord → (∀ s, (R.comp s).Ord) →
  (∀ s, Waits R.cNext (R.comp s)) → SteerOut R.cExit R.xb R.condS R.cNext → ExitD.OK R E → Concl R E

def cCtl : Ch := ⟨fun k => k < 1, fun _ => 5, fun _ => 0⟩
def RB2 : Ring Unit := tRing tComp cCtl (tOne 6)
def EB2 : ExitD := ⟨tOne 7, tOne 8⟩

theorem neg_b2 : ¬ MutB2 := by
  intro H
  obtain ⟨⟨_, _, h3, h4, _⟩, _⟩ := ok_trace
  have hcp : Copies RB2.condS RB2.ctl := by
    intro k hk
    have : k = 0 := by simp [RB2, tRing, cCtl] at hk; omega
    subst this; simp [RB2, tRing, cCtl, tNext]
  have hord : RB2.condS.Ord := by
    intro j k hjk hk; exact absurd (show k < 1 from hk) (by omega)
  have hst : SteerOut RB2.cExit RB2.xb RB2.condS RB2.cNext := by
    intro m hm
    have : m = 0 := by simp [RB2, tRing, tOne] at hm; omega
    subst this
    exact ⟨0, by decide, by decide, by simp [RB2, tRing, cCtl], by simp [RB2, tRing, tNext],
      by simp [RB2, tRing, cCtl, tOne], by simp [RB2, tRing, tNext, tOne]⟩
  have hE : ExitD.OK RB2 EB2 := by
    refine ⟨?_, ?_⟩
    · intro k hk
      have : k = 0 := by simp [EB2, tOne] at hk; omega
      subst this; simp [RB2, EB2, tRing, tOne]
    · intro k hk
      have : k = 0 := by simp [EB2, tOne] at hk; omega
      subst this; simp [EB2, tOne]
  have := H RB2 EB2 hcp hord (fun _ => h3 ()) (fun _ => h4 ()) hst hE 0 1 (by simp [EB2, tOne])
    (by decide) (by decide) () 1 (Nat.le_refl 1)
  revert this; simp [RB2, EB2, tRing, tComp, tOne]

/-- (b3) the steer exits on the other polarity than T -/
def MutB3 : Prop := ∀ (R : Ring Unit) (E : ExitD), Copies R.condS R.cond → R.condS.Ord → (∀ s, (R.comp s).Ord) →
  (∀ s, Waits R.cNext (R.comp s)) → SteerOut R.cExit (!R.xb) R.condS R.cNext → ExitD.OK R E → Concl R E

def RB3 : Ring Unit := tRing tComp tCondS (tOne 5)

theorem neg_b3 : ¬ MutB3 := by
  intro H
  obtain ⟨⟨h1, h2, h3, h4, _⟩, _⟩ := ok_trace
  obtain ⟨_, _, _, _, ⟨hE1, hE2⟩, _⟩ := ctl_steer_other_test
  have hst : SteerOut RB3.cExit (!RB3.xb) RB3.condS RB3.cNext := by
    intro m hm
    have : m = 0 := by simp [RB3, tRing, tOne] at hm; omega
    subst this
    exact ⟨0, by decide, by decide, by simp [RB3, tRing, tCondS], by simp [RB3, tRing, tNext],
      by simp [RB3, tRing, tCondS, tOne], by simp [RB3, tRing, tNext, tOne]⟩
  have hE : ExitD.OK RB3 EOther := ⟨fun k hk => hE1 k hk, hE2⟩
  have := H RB3 EOther h1 h2 h3 h4 hst hE 0 1 (by tsimp) (by decide) (by decide) () 1 (Nat.le_refl 1)
  revert this; simp [RB3, EOther, tRing, tComp, tOne]

/-- (e1) ctrlEnd' does not wait for the ring -/
def MutE1 : Prop := ∀ (R : Ring Unit) (E : ExitD), R.OK → Waits E.memEnd E.ctrlEnd' → Concl R E

theorem neg_e1 : ¬ MutE1 := by
  intro H
  obtain ⟨h1, h2, h3, h4, h5, _, h7⟩ := ctl_end_no_ring
  exact h7 (H RBase ENoRing h1 h2 0 1 h3 h4 h5 () 0 (Nat.zero_le 1)).2

end T202N

namespace T202NM
open Formal.Rewrite.MemOrder

/-- Kept without `chain` -/
structure KeptNoChain (A : Acc) : Prop where
  loads    : ∀ j k, j < k → A.tL j < A.tL k
  stores   : ∀ j k, j < k → A.tS j < A.tS k
  distinct : ∀ j k, A.tS j ≠ A.tL k

/-- (c) loads_sequential with Kept minus chain -/
def MutC_loads : Prop := ∀ A : Acc, KeptNoChain A → NoRAW A → ∀ init k v, Reads A init k v ↔ SeqReads A init k v
/-- (c) only_reorder with Kept minus chain -/
def MutC_only : Prop := ∀ A : Acc, KeptNoChain A → ∀ a b : Ac, a.pos < b.pos → b.time A < a.time A →
  ∃ j k, j < k ∧ a = .S j ∧ b = .L k

/-- each iteration's store is served before its own load; in place (address k), so NoRAW holds -/
def cA : Acc := ⟨fun k => 2 * k + 1, fun k => 2 * k, fun k => k, fun k => k, fun _ => 7⟩

theorem cA_kept : KeptNoChain cA :=
  ⟨fun j k h => by show 2 * j + 1 < 2 * k + 1; omega, fun j k h => by show 2 * j < 2 * k; omega,
   fun j k => by show 2 * j ≠ 2 * k + 1; omega⟩

theorem neg_c_loads : ¬ MutC_loads := by
  intro H
  have hr : NoRAW cA := fun j k h => by show j ≠ k; omega
  have hR : Reads cA (fun _ => 0) 0 7 :=
    Or.inl ⟨0, rfl, by show 0 < 1; omega, fun j' ha _ => by
      have : j' = 0 := ha
      subst this; exact Nat.le_refl _, rfl⟩
  have hS := (H cA cA_kept hr (fun _ => 0) 0 7).1 hR
  rcases hS with ⟨j, hj, _⟩ | ⟨_, hv⟩
  · omega
  · simp at hv

theorem neg_c_only : ¬ MutC_only := by
  intro H
  obtain ⟨j, k, _, h1, _⟩ := H cA cA_kept (.L 0) (.S 0) (by decide) (by show 0 < 1; omega)
  cases h1

/-- (d) loads_sequential without NoRAW -/
def MutD : Prop := ∀ A : Acc, A.Kept → ∀ init k v, Reads A init k v ↔ SeqReads A init k v

theorem neg_d : ¬ MutD := by
  intro H
  obtain ⟨hk, _, hR, hS, _⟩ := raw_reorders
  exact hS ((H ceA hk (fun _ => 0) 1 0).1 hR)

end T202NM

#print axioms T202N.neg_a1
#print axioms T202N.neg_a2
#print axioms T202N.neg_b1
#print axioms T202N.neg_b2
#print axioms T202N.neg_b3
#print axioms T202N.neg_e1
#print axioms T202NM.neg_c_loads
#print axioms T202NM.neg_c_only
#print axioms T202NM.neg_d
