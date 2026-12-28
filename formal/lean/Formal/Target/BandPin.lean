import Formal.Target.Spec

/-!
# Formal.Target.BandPin -- the board's measured band as Spec's own delay model (shard A, 2026-11-29)

**Problem, plainly.** The board has measured where this die sits in prjxray's band (BOARD-QUEUE item 36 and the
August 128-ring route re-measured, 2026-11-29): LUT / wire / site-pip arcs at research's band position p ~ 0.23
tonight and ~ 0.29 in August, CARRY4 at ~ 0.37, MUXF7 at ~ 0.32, and the whole die 7.7 % slower in August than tonight.
Formal's race bounds (B's SettleAll / ChainHold / SteerSettle, used by tools-B/auto/steersafe.py, outsafe.py,
tools-A/race/*.py) are lemmas about `Spec.Adm` on a decoded net's arcs. Can "the delays are in the MEASURED band" be
stated as `Adm` on rewritten arcs, so that those lemmas speak about it unchanged?

**Defined and proved.**
* `pin lo hi`: an arc whose `Adm` window at corner `c` is the single point `lerp lo hi c` widened by kappa and g
  (`adm_pin`): with `lo` = the arc's delay at tonight's lowest measured position and `hi` = at August's highest, `c` walks
  the die's operating point from tonight (`c = 0`) to August (`c = 1`), one `c` for the whole die (the 128 rings moved
  by one factor), and kappa is the within-die scatter around the measured position.
* `full e`: an unmeasured arc keeps prjxray's whole band `[FAST_MIN, SLOW_MAX]` at every corner (`adm_full`).
* `pin_ok` / `full_ok`: both are ordered arcs (what `Net.WF` asks of every arc), so a net whose arcs are rewritten by
  `pin` / `full` (tools-A/band/pin_band.py) is well formed whenever the original is (`wf_rearc`).
* `HBand p N' x := Behaves p N' x` on the rewritten net `N'`: the band hypothesis is literally `Behaves` there.

**Not covered.** The numbers `lo`, `hi` per arc (computed by pin_band.py from band_1129.json: untrusted arithmetic,
rounded outward: lo down, hi up); that the measured positions are right (the board's fit, item 36: per-ring residual
median 0.89 %, max 5.57 %); per-arc spread around the measured position (only kappa covers it). The race bounds
themselves are B's lemmas; this file only makes their delay hypothesis the measured band.
-/

namespace Formal.Target.BandPin

open Formal.Target

/-- A measured arc: `lo` ps at tonight's low end, `hi` ps at August's high end. -/
def pin (lo hi : Nat) : Arc := { fmin := lo, fmax := lo, smin := hi, smax := hi }

/-- An unmeasured arc: prjxray's whole band at every corner. -/
def full (e : Arc) : Arc := { fmin := e.fmin, fmax := e.smax, smin := e.fmin, smax := e.smax }

/-- Arc order, as `Net.WF` asks of every arc. -/
def Ordered (e : Arc) : Prop := e.fmin ≤ e.fmax ∧ e.smin ≤ e.smax ∧ e.fmin ≤ e.smin ∧ e.fmax ≤ e.smax

theorem pin_ok {lo hi : Nat} (h : lo ≤ hi) : Ordered (pin lo hi) := by
  simp [Ordered, pin, h]

theorem full_ok {e : Arc} (h : e.fmin ≤ e.smax) : Ordered (full e) := by
  simp [Ordered, full, h]

theorem lerp_self (a : Nat) (c : ℚ) : lerp a a c = a := by
  simp only [lerp]; rw [← add_mul, sub_add_cancel, one_mul]

/-- **On a pinned arc, `Adm` is the measured window at operating point `c`.** -/
theorem adm_pin (p : DelayPar) (c : ℚ) (lo hi d : Nat) :
    Adm p c (pin lo hi) d ↔
      (1 - p.κ) * lerp lo hi c / p.g ≤ d ∧ (d : ℚ) ≤ (1 + p.κ) * lerp lo hi c * p.g := by
  simp [Adm, pin]

/-- **On an unmeasured arc, `Adm` is prjxray's whole band at every corner** (scatter and guard included). -/
theorem adm_full (p : DelayPar) (c : ℚ) (e : Arc) (d : Nat) :
    Adm p c (full e) d ↔ (1 - p.κ) * e.fmin / p.g ≤ d ∧ (d : ℚ) ≤ (1 + p.κ) * e.smax * p.g := by
  simp [Adm, full, lerp_self]

/-- A net with its arcs replaced, gate by gate, pin by pin. -/
def Net.rearc (N : Net) (f : Gate → List Arc) : Net :=
  { N with gates := N.gates.map fun g => { g with arcs := f g } }

/-- **Rewriting arcs keeps a net well formed**, if every new arc list has the gate's length and is ordered. -/
theorem wf_rearc {N : Net} (hN : N.WF) (f : Gate → List Arc)
    (hlen : ∀ g ∈ N.gates, (f g).length = g.k) (hord : ∀ g ∈ N.gates, ∀ e ∈ f g, Ordered e) :
    (Net.rearc N f).WF := by
  obtain ⟨h1, h2⟩ := hN
  refine ⟨?_, ?_⟩
  · intro g' hg'
    simp only [Net.rearc, List.mem_map] at hg'
    obtain ⟨g, hg, rfl⟩ := hg'
    obtain ⟨a1, -, a3, a4, a5, -⟩ := h1 g hg
    exact ⟨a1, hlen g hg, a3, a4, a5, fun e he => hord g hg e he⟩
  · simpa [Net.rearc, List.map_map, Function.comp_def] using h2

/-- **H_BAND(g, kappa)**: on the rewritten net, the die behaves as Spec says. -/
def HBand (p : DelayPar) (N' : Net) (x : Beh) : Prop := Behaves p N' x

end Formal.Target.BandPin
