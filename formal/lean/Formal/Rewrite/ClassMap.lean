import Formal.Rewrite.RingMap

/-!
# Formal.Rewrite.ClassMap — storing `g(n)` instead of `n` on a whole routing class preserves every complete run (shard A, 2026-11-29)

**Problem, plainly.** `RingMap` proves that a loop-invariant value may be stored as `g(n)` instead of `n` when it
circulates on one fixed ring shape (mux, fork, cond_br, sink). In real kernels (brhash, nested) the bound reaches
its loop test through more routing: the loop guard's cond_br, the loop header's mux, the if / else branches inside
the body, forks. Is the rewrite still behaviour-preserving when the value travels through ANY routing subgraph?

**The setting.** A list `K` of channels (the class) such that every rule other than two named ones is
`compatB K`: a `comp` touches no class channel; a `fork` copies its input's class membership to every output; a
`branch` has its condition outside `K` and both outputs in `K` iff its data input is; a `mux` has its select
outside `K` and every data input in `K` iff its output is; a `cm` copies membership from input to result and keeps
its index outside `K`; a `sink` may read anything. The two named rules:
- `El`, the entry: `branch cb ne t f` in the original with `t, f ∈ K` and `ne ∉ K`; in the rewritten graph it reads
  `ne'`, and a new conversion `D: comp [ne] ne' g` feeds `ne'` (the loop guard reads `n - 1` instead of `n`);
- `C`, the compare: `comp [y, k] c fC` with `k ∈ K`, becoming `comp [y, k] c fC2`, where
  `fC2(v, g w) = fC(v, w)` (`hH`).
No other rule reads `ne` or touches `ne'`.

**Proved** (`forward`, `backward`): from any store whose class channels and `ne'` are empty, every complete run of
the original graph is matched by a complete run of the rewritten graph that ends in the same store on every channel
outside `K`, `ne`, `ne'`, and vice versa. The relation: on class channels the rewritten store holds the `g`-images
of the original's tokens; elsewhere they agree; and the original's entry tokens, mapped by `g`, are the rewritten
graph's converted ones followed by its unconverted ones. The general step (`lock_compat`) is one lemma for every
compatible rule (`fire_compat`: a compatible rule fires on the mapped store exactly as on the original, with its
outputs mapped), so no rule shape is enumerated beyond the rule kinds.

**Not covered:** token level only (no gates, delays or cells); more than one entry; a class read as a condition or
mux select (refused by `compatB`); that a rewrite tool's MLIR output imports to exactly the rewritten list (per
program, elsewhere); proving `hH` for a concrete `g` / `fC` (the instance's job).
-/

namespace Formal.Rewrite.ClassMap

open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp Formal.Rewrite.RingMap

/-! ## The class, as a Bool check per rule -/

/-- Class membership, as a Bool. -/
def mem (ch : Nat) (K : List Nat) : Bool := decide (ch ∈ K)

/-- A rule that copies class membership from the data it reads to the data it writes, and keeps every
condition, select and computed value outside the class. -/
def compatB (K : List Nat) : Rule → Bool
  | .comp ins o _ => ins.all (fun i => !mem i K) && !mem o K
  | .fork i os => os.all (fun o => mem o K == mem i K)
  | .branch c d t f => !mem c K && (mem t K == mem d K) && (mem f K == mem d K)
  | .mux s ds o _ => !mem s K && ds.all (fun d => mem d K == mem o K)
  | .cm i res idx _ => (mem res K == mem i K) && !mem idx K
  | .sink _ => true

/-- How a token on channel `ch` of the original graph is seen in the rewritten one. -/
def phiK (K : List Nat) (g : E) (ch : Nat) : Nat → Nat := if ch ∈ K then G g else id

theorem phiK_eq {K : List Nat} {g : E} {a b : Nat} (h : mem a K = mem b K) : phiK K g a = phiK K g b := by
  simp only [mem, decide_eq_decide] at h
  simp only [phiK, h]

theorem phiK_out {K : List Nat} {g : E} {a : Nat} (h : mem a K = false) : phiK K g a = id := by
  simp only [mem, decide_eq_false_iff_not] at h
  simp [phiK, h]

theorem phiK_in {K : List Nat} {g : E} {a : Nat} (h : a ∈ K) : phiK K g a = G g := by
  simp [phiK, h]

theorem phiK_notin {K : List Nat} {g : E} {a : Nat} (h : a ∉ K) : phiK K g a = id := by
  simp [phiK, h]

/-! ## A compatible rule fires on the mapped store as on the original, outputs mapped -/

/-- A firing with every pushed token mapped by its channel's map. -/
def mapF (φ : Nat → Nat → Nat) (fr : Fire Nat Nat) : Fire Nat Nat := (fr.1, fun ch => (fr.2 ch).map (φ ch))

theorem heads_map {φ : Nat → Nat → Nat} {σ σ' : Store Nat Nat} :
    ∀ {cs : List Nat}, (∀ c ∈ cs, σ' c = (σ c).map (φ c)) →
      heads σ' cs = (heads σ cs).map (fun vs => List.zipWith φ cs vs)
  | [], _ => rfl
  | c :: cs, h => by
    have hc := h c (by simp)
    have ih := heads_map (cs := cs) (fun d hd => h d (by simp [hd]))
    simp only [heads, hc]
    cases hσ : σ c with
    | nil => rfl
    | cons v vs =>
      simp only [List.map_cons, ih, Option.map_map]
      cases heads σ cs <;> rfl

theorem heads_same {σ σ' : Store Nat Nat} {cs : List Nat} (h : ∀ c ∈ cs, σ' c = σ c) : heads σ' cs = heads σ cs :=
  heads_congr (fun c hc => (h c hc).symm) |>.symm

theorem heads_length {σ : Store Nat Nat} :
    ∀ {cs : List Nat} {vs : List Nat}, heads σ cs = some vs → vs.length = cs.length
  | [], vs, h => by simp only [heads, Option.some.injEq] at h; subst h; rfl
  | c :: cs, vs, h => by
    simp only [heads] at h
    split at h
    · cases h
    · cases hh : heads σ cs with
      | none => rw [hh] at h; cases h
      | some ws =>
        rw [hh] at h; simp only [Option.map_some, Option.some.injEq] at h; subst h
        simp [heads_length hh]

variable {K : List Nat} {g : E}

theorem fire_compat {r : Rule} (hc : compatB K r = true) {σ σ' : Store Nat Nat}
    (hin : ∀ ch ∈ r.insL, σ' ch = (σ ch).map (phiK K g ch)) :
    r.fire natVI σ' = (r.fire natVI σ).map (mapF (phiK K g)) := by
  cases r with
  | comp ins o e =>
    simp only [compatB, Bool.and_eq_true, List.all_eq_true, Bool.not_eq_true'] at hc
    obtain ⟨hins, ho⟩ := hc
    have hs : heads σ' ins = heads σ ins := heads_same (fun c hcin => by
      rw [hin c (by simpa [Rule.insL] using hcin), phiK_out (hins c hcin)]; simp)
    simp only [Rule.fire, strictF, Rule.insL, hs]
    cases heads σ ins with
    | none => rfl
    | some vs =>
      simp only [Option.bind_some, Rule.out, Option.map_some, mapF, Option.some.injEq, Prod.mk.injEq, true_and]
      funext ch
      by_cases h : ch = o
      · subst h; simp [phiK_out ho]
      · simp [h]
  | fork i os =>
    simp only [compatB, List.all_eq_true, beq_iff_eq] at hc
    have hh := heads_map (σ := σ) (σ' := σ') (φ := phiK K g) (cs := [i]) (by simpa [Rule.insL] using hin)
    simp only [Rule.fire, strictF, Rule.insL, hh]
    cases hσ : heads σ [i] with
    | none => rfl
    | some vs =>
      simp only [Option.map_some, Option.bind_some, Rule.out, mapF, Option.some.injEq, Prod.mk.injEq, true_and]
      funext ch
      have hl := heads_length hσ
      match vs, hl with
      | [v], _ =>
        by_cases h : ch ∈ os
        · simp [h, List.zipWith, phiK_eq (hc ch h)]
        · simp [h]
  | branch c d t f =>
    simp only [compatB, Bool.and_eq_true, Bool.not_eq_true', beq_iff_eq] at hc
    obtain ⟨⟨hcK, ht⟩, hf⟩ := hc
    have hh := heads_map (σ := σ) (σ' := σ') (φ := phiK K g) (cs := [c, d]) (by simpa [Rule.insL] using hin)
    simp only [Rule.fire, strictF, Rule.insL, hh]
    cases hσ : heads σ [c, d] with
    | none => rfl
    | some vs =>
      simp only [Option.map_some, Option.bind_some]
      have hl := heads_length hσ
      match vs, hl with
      | [v, x], _ =>
        simp only [List.zipWith, phiK_out hcK, id, Rule.out, natVI, Option.map_some, mapF, Option.some.injEq,
          Prod.mk.injEq, true_and]
        funext ch
        by_cases hv : v % 2 = 1
        · by_cases h1 : ch = t
          · subst h1; simp [hv, phiK_eq ht]
          · simp [hv, h1]
        · by_cases h1 : ch = f
          · subst h1; simp [hv, phiK_eq hf]
          · simp [hv, h1]
  | mux s ds o iw =>
    simp only [compatB, Bool.and_eq_true, Bool.not_eq_true', List.all_eq_true, beq_iff_eq] at hc
    obtain ⟨hsK, hds⟩ := hc
    have hs : σ' s = σ s := by rw [hin s (by simp [Rule.insL]), phiK_out hsK]; simp
    simp only [Rule.fire, muxF, hs]
    cases hσs : σ s with
    | nil => rfl
    | cons v vs =>
      simp only [natVI]
      cases hd : ds[v % 2 ^ iw]? with
      | none => rfl
      | some dd =>
        have hdd : dd ∈ ds := List.mem_of_getElem? hd
        by_cases hds' : dd = s
        · simp [hds']
        · simp only [hds', ↓reduceIte]
          rw [hin dd (by simp [Rule.insL, hdd])]
          cases σ dd with
          | nil => rfl
          | cons x xs =>
            simp only [List.map_cons, Option.map_some, mapF, Option.some.injEq, Prod.mk.injEq, true_and]
            funext ch
            by_cases h : ch = o
            · subst h; simp [phiK_eq (hds dd hdd)]
            · simp [h]
  | cm i res idx k =>
    simp only [compatB, Bool.and_eq_true, Bool.not_eq_true', beq_iff_eq] at hc
    obtain ⟨hres, hidx⟩ := hc
    have hh := heads_map (σ := σ) (σ' := σ') (φ := phiK K g) (cs := [i]) (by simpa [Rule.insL] using hin)
    simp only [Rule.fire, strictF, Rule.insL, hh]
    cases hσ : heads σ [i] with
    | none => rfl
    | some vs =>
      simp only [Option.map_some, Option.bind_some, Rule.out, mapF, Option.some.injEq, Prod.mk.injEq, true_and]
      funext ch
      simp only [List.map_append]
      congr 1
      · by_cases h : ch = res
        · subst h
          simp only [↓reduceIte]
          rw [phiK_eq hres]
          have hl := heads_length hσ
          match vs, hl with
          | [v], _ => simp [List.zipWith]
        · simp [h]
      · by_cases h : ch = idx
        · subst h; simp [phiK_out hidx, natVI]
        · simp [h]
  | sink i =>
    have hh := heads_map (σ := σ) (σ' := σ') (φ := phiK K g) (cs := [i]) (by simpa [Rule.insL] using hin)
    simp only [Rule.fire, strictF, Rule.insL, hh]
    cases heads σ [i] with
    | none => rfl
    | some vs => simp [Rule.out, mapF]

/-! ## The relation -/

/-- Original store `σ`, rewritten store `σ'`: `g`-mapped on the class, equal elsewhere (away from `ne` and `ne'`),
nothing on `ne'` in the original, and the original's entry tokens, mapped by `g`, are the rewritten graph's
converted tokens followed by its unconverted ones. -/
def Rel (K : List Nat) (ne ne' : Nat) (g : E) (σ σ' : Store Nat Nat) : Prop :=
  RelC ne ne' (phiK K g) σ σ' ∧ σ ne' = [] ∧ (σ ne).map (G g) = σ' ne' ++ (σ' ne).map (G g)

theorem relc_outK {ne ne' ch : Nat} {σ σ' : Store Nat Nat} (h : RelC ne ne' (phiK K g) σ σ') (h1 : ch ≠ ne)
    (h2 : ch ≠ ne') (hK : ch ∉ K) : σ' ch = σ ch := by
  rw [h ch h1 h2, phiK_notin hK]; simp

/-- The pattern. -/
structure Pat (rs rs' : List Rule) (K : List Nat) (El C D cb ne ne' t f y k c : Nat) (fC fC2 g : E) : Prop where
  hE : rs[El]? = some (.branch cb ne t f)
  hE' : rs'[El]? = some (.branch cb ne' t f)
  hC : rs[C]? = some (.comp [y, k] c fC)
  hC' : rs'[C]? = some (.comp [y, k] c fC2)
  hD : rs[D]? = none
  hD' : rs'[D]? = some (.comp [ne] ne' g)
  hsame : ∀ l, l ≠ El → l ≠ C → l ≠ D → rs'[l]? = rs[l]?
  hcompat : ∀ l ru, l ≠ El → l ≠ C → rs[l]? = some ru → compatB K ru = true
  hins : ∀ l ru, l ≠ El → l ≠ C → rs[l]? = some ru → ∀ ch ∈ ru.insL, ch ≠ ne ∧ ch ≠ ne'
  houts : ∀ l ru, l ≠ El → l ≠ C → rs[l]? = some ru → ∀ ch ∈ ru.outsL, ch ≠ ne'
  tK : t ∈ K
  fK : f ∈ K
  kK : k ∈ K
  cbK : cb ∉ K
  yK : y ∉ K
  cK : c ∉ K
  neK : ne ∉ K
  nepK : ne' ∉ K
  ne_nep : ne ≠ ne'
  cb_ne : cb ≠ ne
  cb_nep : cb ≠ ne'
  y_ne : y ≠ ne
  y_nep : y ≠ ne'
  c_ne : c ≠ ne
  c_nep : c ≠ ne'
  hH : ∀ v w, fC2.eval [v, g.eval [w]] = fC.eval [v, w]

section Pattern

variable {rs rs' : List Rule} {El C D cb ne ne' t f y k c : Nat} {fC fC2 : E}

theorem memK_ne {a b : Nat} (ha : a ∈ K) (hb : b ∉ K) : a ≠ b := by
  rintro rfl; exact hb ha

theorem El_C (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) : El ≠ C := by
  rintro rfl; have h := P.hE.symm.trans P.hC; simp at h

theorem D_El (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) : D ≠ El := by
  rintro rfl; have h := P.hD.symm.trans P.hE; simp at h

theorem D_C (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) : D ≠ C := by
  rintro rfl; have h := P.hD.symm.trans P.hC; simp at h

/-! ## Lockstep for every rule but the entry and the conversion -/

/-- Either the rule at `l` is disabled in both graphs, or it fires in both and the relation is kept. -/
def Lock (rs rs' : List Rule) (Rl : Store Nat Nat → Store Nat Nat → Prop) (l : Nat) (σ σ' : Store Nat Nat) :
    Prop :=
  (step (graph rs) σ l = none ∧ step (graph rs') σ' l = none) ∨
  ∃ σ1 σ1', step (graph rs) σ l = some σ1 ∧ step (graph rs') σ' l = some σ1' ∧ Rl σ1 σ1'

/-- A compatible rule, the same in both graphs, reading neither `ne` nor `ne'` and not writing `ne'`. -/
theorem lock_compat (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) {σ σ' : Store Nat Nat} {l : Nat}
    (lE : l ≠ El) (lC : l ≠ C) (lD : l ≠ D) (hRel : Rel K ne ne' g σ σ') :
    Lock rs rs' (Rel K ne ne' g) l σ σ' := by
  obtain ⟨hR, h0, hEq⟩ := hRel
  have hs := P.hsame l lE lC lD
  cases hr : rs[l]? with
  | none => exact Or.inl ⟨step_graph_none hr σ, step_graph_none (by rw [hs, hr]) σ'⟩
  | some ru =>
    have hr' : rs'[l]? = some ru := by rw [hs]; exact hr
    have hcp := P.hcompat l ru lE lC hr
    have hin := P.hins l ru lE lC hr
    have hout := P.houts l ru lE lC hr
    have hmap : ∀ ch ∈ ru.insL, σ' ch = (σ ch).map (phiK K g ch) :=
      fun ch hch => hR ch (hin ch hch).1 (hin ch hch).2
    have hfire := fire_compat (g := g) hcp hmap
    have nin_ne : ne ∉ ru.insL := fun h => (hin ne h).1 rfl
    have nin_nep : ne' ∉ ru.insL := fun h => (hin ne' h).2 rfl
    have nout_nep : ne' ∉ ru.outsL := fun h => hout ne' h rfl
    cases hf : ru.fire natVI σ with
    | none =>
      exact Or.inl ⟨by rw [step_graph hr, hf]; rfl, by rw [step_graph hr', hfire, hf]; rfl⟩
    | some fr =>
      have hf' : ru.fire natVI σ' = some (mapF (phiK K g) fr) := by rw [hfire, hf]; rfl
      refine Or.inr ⟨_, _, by rw [step_graph hr, hf]; rfl, by rw [step_graph hr', hf']; rfl, ?_, ?_, ?_⟩
      · intro ch k1 k2
        simp only [applyF, mapF]
        rw [hR ch k1 k2, List.map_append, List.map_drop]
      · rw [applyF_keep hf nin_nep nout_nep, h0]
      · have p0 : fr.1 ne = 0 := (ru.node natVI).pop_ins σ fr ne hf nin_ne
        have p1 : fr.1 ne' = 0 := (ru.node natVI).pop_ins σ fr ne' hf nin_nep
        have q1 : fr.2 ne' = [] := (ru.node natVI).push_outs σ fr ne' hf nout_nep
        simp only [applyF, mapF, p0, p1, q1, List.drop_zero, List.map_nil, List.append_nil, List.map_append,
          phiK_notin P.neK, List.map_id, hEq, List.append_assoc]

/-- The compare: `fC2` on the mapped bound gives `fC` on the original one. -/
theorem lock_cmp (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) {σ σ' : Store Nat Nat}
    (hRel : Rel K ne ne' g σ σ') : Lock rs rs' (Rel K ne ne' g) C σ σ' := by
  obtain ⟨hR, h0, hEq⟩ := hRel
  have y_k : y ≠ k := memK_ne P.kK P.yK |>.symm
  have k_ne : k ≠ ne := memK_ne P.kK P.neK
  have k_nep : k ≠ ne' := memK_ne P.kK P.nepK
  have ey : σ' y = σ y := relc_outK hR P.y_ne P.y_nep P.yK
  have ek : σ' k = (σ k).map (G g) := by rw [hR k k_ne k_nep, phiK_in P.kK]
  cases ha : σ y with
  | nil =>
    exact Or.inl ⟨step_none_strict P.hC (by intro _ _ _ _ h; cases h) (ch := y) (by simp [Rule.insL]) ha,
      step_none_strict P.hC' (by intro _ _ _ _ h; cases h) (ch := y) (by simp [Rule.insL]) (by rw [ey, ha])⟩
  | cons a as =>
  cases hw : σ k with
  | nil =>
    exact Or.inl ⟨step_none_strict P.hC (by intro _ _ _ _ h; cases h) (ch := k) (by simp [Rule.insL]) hw,
      step_none_strict P.hC' (by intro _ _ _ _ h; cases h) (ch := k) (by simp [Rule.insL]) (by rw [ek, hw]; rfl)⟩
  | cons w ws =>
    have ha' : σ' y = a :: as := by rw [ey, ha]
    have hw' : σ' k = G g w :: ws.map (G g) := by rw [ek, hw]; rfl
    refine Or.inr ⟨_, _, step_comp2 P.hC y_k ha hw, step_comp2 P.hC' y_k ha' hw', ?_, ?_, ?_⟩
    · exact relc_push (relc_upd (relc_upd hR P.y_ne P.y_nep (by simp [phiK_notin P.yK]))
        k_ne k_nep (by simp [phiK_in P.kK])) P.c_ne P.c_nep (by simp [phiK_notin P.cK, G, P.hH])
    · simp [push, upd, P.c_nep.symm, P.y_nep.symm, k_nep.symm, h0]
    · simp [push, upd, P.c_nep.symm, P.y_nep.symm, k_nep.symm, P.c_ne.symm, P.y_ne.symm, k_ne.symm, hEq]

/-- Every rule but the entry and the conversion fires in lockstep. -/
theorem lockAll (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) {σ σ' : Store Nat Nat} {l : Nat}
    (lE : l ≠ El) (lD : l ≠ D) (hRel : Rel K ne ne' g σ σ') : Lock rs rs' (Rel K ne ne' g) l σ σ' := by
  by_cases lC : l = C
  · subst lC; exact lock_cmp P hRel
  exact lock_compat P lE lC lD hRel

/-! ## The entry, and the conversion -/

/-- The original entry branch fires; once the rewritten graph has converted every entry token
(`σ' ne = []`), its entry fires the same way, on `ne'`. -/
theorem entry_fwd (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) {σ σ' σ1 : Store Nat Nat}
    (hRel : Rel K ne ne' g σ σ') (hne : σ' ne = []) (h : step (graph rs) σ El = some σ1) :
    ∃ σ1', step (graph rs') σ' El = some σ1' ∧ Rel K ne ne' g σ1 σ1' := by
  obtain ⟨hR, h0, hEq⟩ := hRel
  have ecb : σ' cb = σ cb := relc_outK hR P.cb_ne P.cb_nep P.cbK
  have hne' : σ' ne' = (σ ne).map (G g) := by rw [hEq, hne]; simp
  cases hb : σ cb with
  | nil =>
    rw [step_none_strict P.hE (by intro _ _ _ _ h; cases h) (ch := cb) (by simp [Rule.insL]) hb] at h; cases h
  | cons b bs =>
  cases hx : σ ne with
  | nil =>
    rw [step_none_strict P.hE (by intro _ _ _ _ h; cases h) (ch := ne) (by simp [Rule.insL]) hx] at h; cases h
  | cons x xs =>
    obtain ⟨o, ho, hoo⟩ : ∃ o, (if b % 2 = 1 then t else f) = o ∧ (o = t ∨ o = f) :=
      ⟨_, rfl, by split <;> simp⟩
    have oK : o ∈ K := by
      rcases hoo with rfl | rfl
      · exact P.tK
      · exact P.fK
    have o_ne : o ≠ ne := memK_ne oK P.neK
    have o_nep : o ≠ ne' := memK_ne oK P.nepK
    rw [step_branch P.hE P.cb_ne hb hx ho] at h; cases h
    have hb' : σ' cb = b :: bs := by rw [ecb, hb]
    have hx' : σ' ne' = G g x :: xs.map (G g) := by rw [hne', hx]; rfl
    refine ⟨_, step_branch P.hE' P.cb_nep hb' hx' ho, ?_, ?_, ?_⟩
    · exact relc_push (relc_updR (relc_updL (relc_upd hR P.cb_ne P.cb_nep (by simp [phiK_notin P.cbK]))
        (Or.inl rfl)) (Or.inr rfl)) o_ne o_nep (by simp [phiK_in oK])
    · simp [push, upd, o_nep.symm, P.ne_nep.symm, P.cb_nep.symm, h0]
    · simp [push, upd, o_nep.symm, o_ne.symm, P.ne_nep, P.ne_nep.symm, P.cb_nep.symm, P.cb_ne.symm, hne]

/-- The rewritten entry fires; the original's fires the same way. -/
theorem entry_bwd (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) {σ σ' σ1' : Store Nat Nat}
    (hRel : Rel K ne ne' g σ σ') (h : step (graph rs') σ' El = some σ1') :
    ∃ σ1, step (graph rs) σ El = some σ1 ∧ Rel K ne ne' g σ1 σ1' := by
  obtain ⟨hR, h0, hEq⟩ := hRel
  have ecb : σ' cb = σ cb := relc_outK hR P.cb_ne P.cb_nep P.cbK
  cases hb' : σ' cb with
  | nil =>
    rw [step_none_strict P.hE' (by intro _ _ _ _ h; cases h) (ch := cb) (by simp [Rule.insL]) hb'] at h; cases h
  | cons b bs =>
  cases hx' : σ' ne' with
  | nil =>
    rw [step_none_strict P.hE' (by intro _ _ _ _ h; cases h) (ch := ne') (by simp [Rule.insL]) hx'] at h; cases h
  | cons y0 ys =>
    obtain ⟨o, ho, hoo⟩ : ∃ o, (if b % 2 = 1 then t else f) = o ∧ (o = t ∨ o = f) :=
      ⟨_, rfl, by split <;> simp⟩
    have oK : o ∈ K := by
      rcases hoo with rfl | rfl
      · exact P.tK
      · exact P.fK
    have o_ne : o ≠ ne := memK_ne oK P.neK
    have o_nep : o ≠ ne' := memK_ne oK P.nepK
    rw [step_branch P.hE' P.cb_nep hb' hx' ho] at h; cases h
    have hb : σ cb = b :: bs := by rw [← ecb, hb']
    cases hx : σ ne with
    | nil => rw [hx, hx'] at hEq; simp at hEq
    | cons x xs =>
      rw [hx, hx'] at hEq
      simp only [List.map_cons, List.cons_append, List.cons.injEq] at hEq
      obtain ⟨hx0, hxs⟩ := hEq
      subst hx0
      refine ⟨_, step_branch P.hE P.cb_ne hb hx ho, ?_, ?_, ?_⟩
      · exact relc_push (relc_updR (relc_updL (relc_upd hR P.cb_ne P.cb_nep (by simp [phiK_notin P.cbK]))
          (Or.inl rfl)) (Or.inr rfl)) o_ne o_nep (by simp [phiK_in oK])
      · simp [push, upd, o_nep.symm, P.ne_nep.symm, P.cb_nep.symm, h0]
      · simp [push, upd, o_nep.symm, o_ne.symm, P.ne_nep, P.ne_nep.symm, P.cb_nep.symm, P.cb_ne.symm, hxs]

/-- The rewritten graph's flush: convert every entry token. -/
theorem flush (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) {σ σ' : Store Nat Nat}
    (hRel : Rel K ne ne' g σ σ') :
    ∃ τ n, Run (step (graph rs')) σ' n τ ∧ Rel K ne ne' g σ τ ∧ τ ne = [] := by
  obtain ⟨hR, h0, hEq⟩ := hRel
  obtain ⟨n, hrun⟩ := drain_comp1 P.hD' P.ne_nep (σ' ne) σ' rfl
  refine ⟨_, n, hrun, ⟨relc_updR (relc_updR hR (Or.inl rfl)) (Or.inr rfl), h0, ?_⟩, ?_⟩
  · simp [upd, P.ne_nep, P.ne_nep.symm, hEq, G]
  · simp [upd, P.ne_nep]

/-! ## Forward and backward simulation -/

theorem fwd_step (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) :
    ∀ σ σ' l σ1, Rel K ne ne' g σ σ' → step (graph rs) σ l = some σ1 →
      ∃ σ1' n, Run (step (graph rs')) σ' n σ1' ∧ Rel K ne ne' g σ1 σ1' := by
  intro σ σ' l σ1 hRel hst
  by_cases lE : l = El
  · subst lE
    obtain ⟨τ, n, hrun, hτ, hτne⟩ := flush P hRel
    obtain ⟨σ1', h1, hR1⟩ := entry_fwd P hτ hτne hst
    exact ⟨σ1', n + 1, run_trans hrun (run_one h1), hR1⟩
  by_cases lD : l = D
  · subst lD; rw [step_graph_none P.hD] at hst; cases hst
  rcases lockAll P lE lD hRel with ⟨h1, -⟩ | ⟨σ1x, σ1', h1, h2, hR1⟩
  · rw [h1] at hst; cases hst
  · rw [h1] at hst; cases hst; exact ⟨σ1', 1, run_one h2, hR1⟩

theorem bwd_step (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) :
    ∀ σ' σ l σ1', Rel K ne ne' g σ σ' → step (graph rs') σ' l = some σ1' →
      ∃ σ1 n, Run (step (graph rs)) σ n σ1 ∧ Rel K ne ne' g σ1 σ1' := by
  intro σ' σ l σ1' hRel hst
  by_cases lE : l = El
  · subst lE
    obtain ⟨σ1, h1, hR1⟩ := entry_bwd P hRel hst
    exact ⟨σ1, 1, run_one h1, hR1⟩
  by_cases lD : l = D
  · subst lD
    obtain ⟨hR, h0, hEq⟩ := hRel
    cases hn : σ' ne with
    | nil => rw [step_comp1_none P.hD' hn] at hst; cases hst
    | cons x xs =>
      rw [step_comp1 P.hD' P.ne_nep hn] at hst; cases hst
      refine ⟨σ, 0, Run.refl _, relc_updR (relc_updR hR (Or.inl rfl)) (Or.inr rfl), h0, ?_⟩
      rw [hEq, hn]; simp [upd, P.ne_nep, P.ne_nep.symm, G]
  rcases lockAll P lE lD hRel with ⟨-, h2⟩ | ⟨σ1, σ1x, h1, h2, hR1⟩
  · rw [h2] at hst; cases hst
  · rw [h2] at hst; cases hst; exact ⟨σ1, 1, run_one h1, hR1⟩

/-- Channels outside the class and the entry pair. -/
def Outside (K : List Nat) (ne ne' ch : Nat) : Prop := ch ∉ K ∧ ch ≠ ne ∧ ch ≠ ne'

theorem fwd_term (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) :
    ∀ t0 σ', Rel K ne ne' g t0 σ' → Terminal (step (graph rs)) t0 →
      ∃ τ n, Run (step (graph rs')) σ' n τ ∧ Terminal (step (graph rs')) τ ∧
        ∀ ch, Outside K ne ne' ch → τ ch = t0 ch := by
  intro t0 σ' hRel ht
  obtain ⟨τ, n, hrun, hτ, hτne⟩ := flush P hRel
  refine ⟨τ, n, hrun, ?_, fun ch hch => relc_outK hτ.1 hch.2.1 hch.2.2 hch.1⟩
  intro l
  by_cases lE : l = El
  · rw [lE]
    cases h : step (graph rs') τ El with
    | none => rfl
    | some σ1' => obtain ⟨_, h1, -⟩ := entry_bwd P hτ h; rw [ht El] at h1; cases h1
  by_cases lD : l = D
  · subst lD; exact step_comp1_none P.hD' hτne
  rcases lockAll P lE lD hτ with ⟨-, h2⟩ | ⟨_, _, h1, -, -⟩
  · exact h2
  · rw [ht l] at h1; cases h1

theorem bwd_term (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g) :
    ∀ t' σ, Rel K ne ne' g σ t' → Terminal (step (graph rs')) t' →
      ∃ τ n, Run (step (graph rs)) σ n τ ∧ Terminal (step (graph rs)) τ ∧
        ∀ ch, Outside K ne ne' ch → τ ch = t' ch := by
  intro t' σ hRel ht
  have tne : t' ne = [] := term_comp1 P.hD' P.ne_nep ht
  refine ⟨σ, 0, Run.refl _, ?_, fun ch hch => (relc_outK hRel.1 hch.2.1 hch.2.2 hch.1).symm⟩
  intro l
  by_cases lE : l = El
  · rw [lE]
    cases h : step (graph rs) σ El with
    | none => rfl
    | some σ1 => obtain ⟨_, h2, -⟩ := entry_fwd P hRel tne h; rw [ht El] at h2; cases h2
  by_cases lD : l = D
  · subst lD; exact step_graph_none P.hD σ
  rcases lockAll P lE lD hRel with ⟨h1, -⟩ | ⟨_, _, -, h2, -⟩
  · exact h1
  · rw [ht l] at h2; cases h2

theorem rel_init {σ0 : Store Nat Nat} (h0 : σ0 ne' = []) (hK : ∀ ch ∈ K, σ0 ch = []) :
    Rel K ne ne' g σ0 σ0 := by
  refine ⟨?_, h0, by rw [h0]; rfl⟩
  intro ch _ _
  by_cases hk : ch ∈ K
  · rw [hK ch hk]; rfl
  · simp [phiK_notin hk]

/-! ## The theorems -/

/-- Every complete run of the original graph, from a store whose class channels and `ne'` are empty, is matched by
a complete run of the rewritten graph that ends in the same store outside the class, `ne` and `ne'`. -/
theorem forward (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g)
    {σ0 t0 : Store Nat Nat} {n : Nat} (h0 : σ0 ne' = []) (hK : ∀ ch ∈ K, σ0 ch = [])
    (hr : Run (step (graph rs)) σ0 n t0) (ht : Terminal (step (graph rs)) t0) :
    ∃ t' m, Run (step (graph rs')) σ0 m t' ∧ Terminal (step (graph rs')) t' ∧
      ∀ ch, Outside K ne ne' ch → t' ch = t0 ch :=
  sim_complete (Rel K ne ne' g) (fun t0 t' => ∀ ch, Outside K ne ne' ch → t' ch = t0 ch)
    (fwd_step P) (fwd_term P) hr ht σ0 (rel_init h0 hK)

/-- Every complete run of the rewritten graph, from such a store, is matched by a complete run of the original
graph that ends in the same store outside the class, `ne` and `ne'`. -/
theorem backward (P : Pat rs rs' K El C D cb ne ne' t f y k c fC fC2 g)
    {σ0 t' : Store Nat Nat} {n : Nat} (h0 : σ0 ne' = []) (hK : ∀ ch ∈ K, σ0 ch = [])
    (hr : Run (step (graph rs')) σ0 n t') (ht : Terminal (step (graph rs')) t') :
    ∃ t0 m, Run (step (graph rs)) σ0 m t0 ∧ Terminal (step (graph rs)) t0 ∧
      ∀ ch, Outside K ne ne' ch → t0 ch = t' ch :=
  sim_complete (fun σ' σ => Rel K ne ne' g σ σ')
    (fun t' t0 => ∀ ch, Outside K ne ne' ch → t0 ch = t' ch)
    (bwd_step P) (bwd_term P) hr ht σ0 (rel_init h0 hK)

end Pattern

end Formal.Rewrite.ClassMap
