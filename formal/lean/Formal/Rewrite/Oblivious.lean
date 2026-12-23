import Formal.Rewrite.RingMap

/-!
# Formal.Rewrite.Oblivious -- changing the value a rule writes on a channel nobody reads the value of (shard A, 2026-11-29)

**Problem, plainly.** dfimport (BDC_AUTO=1) folds a constant into the compare that uses it, `ult(x, lit c)`, but keeps
the constant's own rule `comp ins k (lit c)`: its tokens on `k` still pace the compare, their value is never read. A
rewrite that changes `c` edits both. Does changing that rule's literal change any run?

**Proved** (`forward`, `backward`): let `rs'` equal `rs` except at label `l0`, where `rs[l0] = comp ins k (lit a)` and
`rs'[l0] = comp ins k (lit b)`; `k` is not among `ins`, no other rule writes `k`, and every rule that reads `k` is a
two-input `comp [x, k] o e` whose expression does not look at its second input (`∀ v u u', e.eval [v, u] = e.eval [v,
u']`, checked on the expression). Then from any store, every complete run of `rs` is matched by a complete run of `rs'`
ending in a store equal on every channel but `k`, where both hold the same NUMBER of tokens; and vice versa.

**Not covered:** readers of `k` other than such compares (a fork of `k`, a branch reading it) are refused by the
pattern; token level only.
-/

namespace Formal.Rewrite.Oblivious

open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp
open Formal.Rewrite.RingMap (push step_comp2 step_none_strict)

/-- Equal away from `k`; on `k`, the same number of tokens. -/
def Rel (k : Nat) (σ σ' : Store Nat Nat) : Prop := (∀ ch, ch ≠ k → σ' ch = σ ch) ∧ (σ' k).length = (σ k).length

structure Pat (rs rs' : List Rule) (l0 k : Nat) (ins : List Nat) (a b : Nat) : Prop where
  h0 : rs[l0]? = some (.comp ins k (.lit a))
  h0' : rs'[l0]? = some (.comp ins k (.lit b))
  hk : k ∉ ins
  hsame : ∀ l, l ≠ l0 → rs'[l]? = rs[l]?
  hout : ∀ l r, l ≠ l0 → rs[l]? = some r → k ∉ r.outsL
  hread : ∀ l r, l ≠ l0 → rs[l]? = some r → k ∈ r.insL →
    ∃ x o e, r = .comp [x, k] o e ∧ x ≠ k ∧ ∀ v u u', e.eval [v, u] = e.eval [v, u']

section
variable {rs rs' : List Rule} {l0 k a b : Nat} {ins : List Nat}

theorem heads_rel {σ σ' : Store Nat Nat} (hR : ∀ ch, ch ≠ k → σ' ch = σ ch) :
    ∀ {cs : List Nat}, k ∉ cs → heads σ' cs = heads σ cs
  | [], _ => rfl
  | c :: cs, h => by
    simp only [List.mem_cons, not_or] at h
    have := heads_rel hR h.2
    simp only [heads, hR c (Ne.symm h.1), this]

/-- One label fires in both graphs or in neither, keeping the relation. -/
theorem lock (P : Pat rs rs' l0 k ins a b) {σ σ' : Store Nat Nat} (hR : Rel k σ σ') (l : Nat) :
    (step (graph rs) σ l = none ∧ step (graph rs') σ' l = none) ∨
    ∃ σ1 σ1', step (graph rs) σ l = some σ1 ∧ step (graph rs') σ' l = some σ1' ∧ Rel k σ1 σ1' := by
  obtain ⟨hR, hL⟩ := hR
  by_cases hl : l = l0
  · subst hl
    have hh := heads_rel hR P.hk (σ := σ) (σ' := σ')
    rw [step_graph P.h0, step_graph P.h0']
    simp only [Rule.fire, strictF, Rule.insL, hh]
    cases hs : heads σ ins with
    | none => left; simp
    | some vs =>
      right
      refine ⟨_, _, rfl, rfl, ?_, ?_⟩
      · intro ch hch
        simp only [applyF, Rule.out, natVI, popOf, Option.map_some, Option.bind_some]
        by_cases hc : ch ∈ ins
        · simp [hc, hR ch hch, hch]
        · simp [hc, hR ch hch, hch]
      · simp only [applyF, Rule.out, natVI, popOf, Option.map_some, Option.bind_some, P.hk, if_false,
          List.drop_zero, ↓reduceIte, List.length_append, List.length_singleton, hL]
  · have hs := P.hsame l hl
    cases hr : rs[l]? with
    | none => left; exact ⟨step_graph_none hr σ, step_graph_none (by rw [hs, hr]) σ'⟩
    | some r =>
      have hr' : rs'[l]? = some r := by rw [hs]; exact hr
      have hko := P.hout l r hl hr
      by_cases hki : k ∈ r.insL
      · obtain ⟨x, o, e, rfl, hxk, he⟩ := P.hread l r hl hr hki
        have hok : o ≠ k := fun h => hko (by simp [Rule.outsL, h])
        have hnm : ∀ s ds o' iw, Rule.comp [x, k] o e ≠ .mux s ds o' iw := by intro _ _ _ _ h; cases h
        cases hx : σ x with
        | nil =>
          left
          exact ⟨step_none_strict hr hnm (ch := x) (by simp [Rule.insL]) hx,
            step_none_strict hr' hnm (ch := x) (by simp [Rule.insL]) (by rw [hR x hxk, hx])⟩
        | cons vx xs =>
          cases hk1 : σ k with
          | nil =>
            have : σ' k = [] := List.length_eq_zero_iff.mp (by rw [hL, hk1]; rfl)
            left
            exact ⟨step_none_strict hr hnm (ch := k) (by simp [Rule.insL]) hk1,
              step_none_strict hr' hnm (ch := k) (by simp [Rule.insL]) this⟩
          | cons vk ks =>
            obtain ⟨vk', ks', hk2⟩ : ∃ vk' ks', σ' k = vk' :: ks' := by
              cases h : σ' k with
              | nil => rw [h, hk1] at hL; simp at hL
              | cons y ys => exact ⟨y, ys, rfl⟩
            have hx' : σ' x = vx :: xs := by rw [hR x hxk, hx]
            have hlen : ks'.length = ks.length := by
              rw [hk2, hk1] at hL; simpa using hL
            right
            refine ⟨_, _, step_comp2 hr hxk hx hk1, step_comp2 hr' hxk hx' hk2, ?_, ?_⟩
            · intro ch hch
              rw [he vx vk' vk]
              simp only [push, upd]
              by_cases h1 : ch = o
              · subst h1
                by_cases h2 : ch = x
                · subst h2; simp [hch]
                · simp [h2, hch, hR _ hch]
              · by_cases h2 : ch = x
                · subst h2; simp [h1, hch]
                · simp [h1, h2, hch, hR ch hch]
            · simp [push, upd, Ne.symm hok, hlen, Ne.symm hxk]
      · have hag : ∀ ch ∈ r.insL, σ ch = σ' ch := fun ch hch => by
          have : ch ≠ k := fun h => hki (h ▸ hch)
          rw [hR ch this]
        cases hf : r.fire natVI σ with
        | none =>
          left; exact ⟨by rw [step_graph hr, hf]; rfl, by rw [step_graph hr', ← fire_congr r hag, hf]; rfl⟩
        | some fr =>
          have hf' : r.fire natVI σ' = some fr := by rw [← fire_congr r hag, hf]
          right
          refine ⟨_, _, by rw [step_graph hr, hf]; rfl, by rw [step_graph hr', hf']; rfl, ?_, ?_⟩
          · intro ch hch; simp only [applyF]; rw [hR ch hch]
          · rw [applyF_keep hf hki hko, applyF_keep hf' hki hko, hL]

theorem fwd_step (P : Pat rs rs' l0 k ins a b) :
    ∀ σ σ' l σ1, Rel k σ σ' → step (graph rs) σ l = some σ1 →
      ∃ σ1' n, Run (step (graph rs')) σ' n σ1' ∧ Rel k σ1 σ1' := by
  intro σ σ' l σ1 hR h
  rcases lock P hR l with ⟨h1, -⟩ | ⟨x, y, h1, h2, hR1⟩
  · rw [h1] at h; cases h
  · rw [h1] at h; cases h; exact ⟨y, 1, run_one h2, hR1⟩

theorem bwd_step (P : Pat rs rs' l0 k ins a b) :
    ∀ σ' σ l σ1', Rel k σ σ' → step (graph rs') σ' l = some σ1' →
      ∃ σ1 n, Run (step (graph rs)) σ n σ1 ∧ Rel k σ1 σ1' := by
  intro σ' σ l σ1' hR h
  rcases lock P hR l with ⟨-, h2⟩ | ⟨x, y, h1, h2, hR1⟩
  · rw [h2] at h; cases h
  · rw [h2] at h; cases h; exact ⟨x, 1, run_one h1, hR1⟩

theorem term_iff (P : Pat rs rs' l0 k ins a b) {t t' : Store Nat Nat} (hR : Rel k t t') :
    Terminal (step (graph rs)) t ↔ Terminal (step (graph rs')) t' := by
  constructor
  · intro ht l
    rcases lock P hR l with ⟨-, h2⟩ | ⟨_, _, h1, -, -⟩
    · exact h2
    · rw [ht l] at h1; cases h1
  · intro ht l
    rcases lock P hR l with ⟨h1, -⟩ | ⟨_, _, -, h2, -⟩
    · exact h1
    · rw [ht l] at h2; cases h2

theorem forward (P : Pat rs rs' l0 k ins a b) {σ0 t : Store Nat Nat} {n : Nat}
    (hr : Run (step (graph rs)) σ0 n t) (ht : Terminal (step (graph rs)) t) :
    ∃ t' m, Run (step (graph rs')) σ0 m t' ∧ Terminal (step (graph rs')) t' ∧ ∀ ch, ch ≠ k → t' ch = t ch :=
  sim_complete (Rel k) (fun t t' => ∀ ch, ch ≠ k → t' ch = t ch) (fwd_step P)
    (fun t t' hR ht => ⟨t', 0, Run.refl _, (term_iff P hR).mp ht, hR.1⟩) hr ht σ0 ⟨fun _ _ => rfl, rfl⟩

theorem backward (P : Pat rs rs' l0 k ins a b) {σ0 t' : Store Nat Nat} {n : Nat}
    (hr : Run (step (graph rs')) σ0 n t') (ht : Terminal (step (graph rs')) t') :
    ∃ t m, Run (step (graph rs)) σ0 m t ∧ Terminal (step (graph rs)) t ∧ ∀ ch, ch ≠ k → t ch = t' ch :=
  sim_complete (fun σ' σ => Rel k σ σ') (fun t' t => ∀ ch, ch ≠ k → t ch = t' ch) (bwd_step P)
    (fun t' t hR ht => ⟨t, 0, Run.refl _, (term_iff P hR).mpr ht, fun ch hch => (hR.1 ch hch).symm⟩) hr ht σ0
    ⟨fun _ _ => rfl, rfl⟩

end

end Formal.Rewrite.Oblivious
