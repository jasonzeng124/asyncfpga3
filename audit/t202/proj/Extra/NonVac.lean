import Src.StoreToken
import Src.MemOrder

/-! T202 (auditor helper): non-vacuity checks, written against the unmodified sources. -/

namespace T202
open Formal.Rewrite.StoreToken

/-! ### 1. ok_trace only gives hR and hE of memEnd_after_stores_d; close the rest and apply the theorem. -/
example : tComp.t 1 < EBase.memEnd.t 0 := by
  have hk : EBase.memEnd.ex 0 := by simp [EBase, tOne]
  obtain ⟨he, hc⟩ := base_e
  exact (memEnd_after_stores_d RBase EBase ok_trace.1 ok_trace.2 hk he hc () (Nat.le_refl 1)).2

/-! ### 2. The `∀ e` in memEnd_after_stores / _d is never empty: the premises produce the e. -/
theorem e_exists_M {S : Type} (R : Ring S) (E : ExitM) (hR : R.OK) (hE : ExitM.OK R E)
    {k : Nat} (hk : E.memEnd.ex k) {k' : Nat} (hk' : k' ≤ k) (hx : E.idx.v k' = E.px) :
    ∃ e, side R.cond R.xb e = true ∧ cnt (side R.cond R.xb) e = cnt (isP E.idx E.px) k' := by
  have hk'' : E.memEnd.ex k' := by
    rcases Nat.lt_or_eq_of_le hk' with h | h
    · exact (hE.ordM k' k h hk).1
    · subst h; exact hk
  obtain ⟨hm1, _⟩ := hE.memJ k' hk''
  obtain ⟨hf1, _⟩ := hE.endJ k' hm1
  have hsel0 : E.idx1.ex k' := (hE.mux k' (E.idx1.v k') hf1 rfl).1
  have hsel : E.idx1.v k' = E.px := by
    rw [copies_val hE.tapI hE.ordI hsel0 k' (Nat.le_refl _)]; exact hx
  obtain ⟨_, _, hz1, _⟩ := hE.mux k' E.px hf1 hsel
  rw [hE.zx] at hz1
  have hcnt : cnt (isP E.idx1 E.px) k' = cnt (isP E.idx E.px) k' :=
    cnt_congr (fun i hi => isP_copy hE.tapI hE.ordI hsel0 E.px i (by omega))
  rw [hcnt] at hz1
  obtain ⟨k0, hk1, hk2, hk3, _, _, _⟩ := hR.steer _ hz1
  obtain ⟨hi1, hi2⟩ := nth_of_copy hR.tapS hR.ordS hk3 R.xb hk1
  exact ⟨k0, hi1, by omega⟩

theorem e_exists_D {S : Type} (R : Ring S) (E : ExitD) (hR : R.OK) (hE : ExitD.OK R E)
    {k : Nat} (hk : E.memEnd.ex k) :
    ∃ e, side R.cond R.xb e = true ∧ cnt (side R.cond R.xb) e = k := by
  obtain ⟨h1, _⟩ := hE.memJ k hk
  obtain ⟨h3, _⟩ := hE.endJ k h1
  obtain ⟨k0, hk1, hk2, hk3, _, _, _⟩ := hR.steer k h3
  obtain ⟨hi1, hi2⟩ := nth_of_copy hR.tapS hR.ordS hk3 R.xb hk1
  exact ⟨k0, hi1, by omega⟩

/-! ### 3. merge_took_T_exit is not vacuous either: T's premises and M's CMerge hold on the fill trace. -/
theorem fill_termOK : RBase.TermOK := by
  refine ⟨?_, ?_, ?_⟩
  · intro k hk; exact ⟨hk, show 10 * k + 1 < 10 * k + 2 by omega, rfl⟩
  · exact ord_lt 2 _ (fun a b h => by omega) _
  · intro m hm
    have : m = 0 := by simp [RBase, tRing, tExit, tOne] at hm; omega
    subst this
    exact ⟨1, by decide, by decide, by tsimp, by tsimp, by tsimp, by tsimp⟩

def fEi : ExitM := { fE with ins := fZins }

theorem fill_cmerge : CMerge fEi.idx fEi.ins := by
  intro k p hk hp
  have hk2 : k < 2 := hk
  rcases (show k = 0 ∨ k = 1 by omega) with h | h
  · subst h
    have : p = 1 := by rw [← hp]; rfl
    subst this
    refine ⟨?_, ?_⟩
    · show (fZins 1).ex (cnt (isP fIdx 1) 0); simp [fZins, tExit, tOne, cnt]
    · show (fZins 1).t (cnt (isP fIdx 1) 0) < fIdx.t 0; simp [fZins, tExit, tOne, cnt, fIdx]
  · subst h
    have : p = 0 := by rw [← hp]; rfl
    subst this
    refine ⟨?_, ?_⟩
    · show (fZins 0).ex (cnt (isP fIdx 0) 1); simp [fZins, tOne, cnt, isP, fIdx]
    · show (fZins 0).t (cnt (isP fIdx 0) 1) < fIdx.t 1; simp [fZins, tOne, cnt, isP, fIdx]

example : ∃ e, side RBase.cond RBase.xb e = true ∧ cnt (side RBase.cond RBase.xb) e = cnt (isP fEi.idx fEi.px) 0 ∧
      RBase.ctl.ex e ∧ RBase.ctl.t e < RBase.x.t (cnt (isP fEi.idx fEi.px) 0) ∧
      RBase.x.t (cnt (isP fEi.idx fEi.px) 0) < fEi.idx.t 0 :=
  merge_took_T_exit RBase fEi fill_termOK fill_cmerge (by simp [fEi, fE, fZins]; rfl)
    (by simp [fEi, fE, fIdx]) (by simp [fEi, fE, fIdx])

end T202

namespace T202M
open Formal.Rewrite.MemOrder

/-! ### 4. MemOrder: an Acc meeting Kept and NoRAW with a REAL reorder (store 0 served after load 1), loads_sequential
applied. In-place a[k] := f(a[k]): load and store of iteration k both at address k. Loads at 2k, stores at 2k + 5. -/
def nvA : Acc := ⟨fun k => 2 * k, fun k => 2 * k + 5, fun k => k, fun k => k, fun k => 100 + k⟩

theorem nvA_kept : nvA.Kept := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro j k h; show 2 * j < 2 * k; omega
  · intro j k h; show 2 * j + 5 < 2 * k + 5; omega
  · intro k; show 2 * k < 2 * k + 5; omega
  · intro j k; show 2 * j + 5 ≠ 2 * k; omega

theorem nvA_noraw : NoRAW nvA := by
  intro j k h; show j ≠ k; omega

/-- a real reorder: S 0 precedes L 1 in program order, the port serves L 1 first -/
theorem nvA_reorder : (Ac.S 0).pos < (Ac.L 1).pos ∧ (Ac.L 1).time nvA < (Ac.S 0).time nvA := by
  constructor <;> decide

/-- loads_sequential applies, for every load and value -/
theorem nvA_loads (init : Nat → Nat) (k v : Nat) : Reads nvA init k v ↔ SeqReads nvA init k v :=
  loads_sequential nvA nvA_kept nvA_noraw init k v

/-- and only_reorder classifies that pair -/
example : ∃ j k, j < k ∧ Ac.S 0 = .S j ∧ Ac.L 1 = .L k :=
  only_reorder nvA nvA_kept (.S 0) (.L 1) nvA_reorder.1 nvA_reorder.2

/-- concretely: load 1 is served (step 2) before store 0 (step 5), reads init 1, as the sequential program does -/
example : Reads nvA (fun a => a + 1000) 1 1001 ∧ SeqReads nvA (fun a => a + 1000) 1 1001 := by
  have hs : SeqReads nvA (fun a => a + 1000) 1 1001 :=
    Or.inr ⟨fun j hj => by show j ≠ 1; omega, rfl⟩
  exact ⟨(nvA_loads _ 1 1001).2 hs, hs⟩

end T202M
