import Formal.Rewrite.PlainRoutePassInst.Brhash

/-!
# Formal.Rewrite.PlainRoutePassInst.Controls -- negative controls for the routed plain-move pass (shard A, 2026-11-29)

**Problem, plainly.** `PlainRoutePass.check` is the whole side condition of the pass. A check that cannot fail is
worth nothing, so: does it reject graphs where the routed move is wrong or where its argument does not apply?
Each control below is brhash's import (`Brhash.rulesIn`, the graph the pass proves) or its certificate `Brhash.cX`
with one defect, and Lean evaluates `check` on it.

**Proved:**
- `control_guard_ne`: brhash with its loop guard `n > 0` replaced by `n != 0`: `check = false`. The mutation is
  really unsafe (`control_guard_ne_values`): at `n = INT_MIN` the guard lets the loop in, the original first test
  `slt(0 + 1, n)` is false and the plain test `slt(0, n - 1)` is true, so the two graphs run a different number of
  iterations.
- `control_class_drop`: the certificate with one channel of the bound's class left out: `check = false` (a routing
  rule would then mix mapped and unmapped tokens).
- `control_compute`: brhash with the sink of the guard's false output replaced by a computation on it (a class
  channel computed on, so `n - 1` would become observable): `check = false`.
- `control_na0` (added after audit T190): a certificate claiming no input channels fails `check`.
- `control_ok`: the unmutated pair passes (`check = true`), so the failures come from the defects.

**Not covered:** these are three defects, not every possible one; the pass's soundness is the theorem
`PlainRoutePass.route_forward` / `route_backward`, not these controls.
-/

namespace Formal.Rewrite.PlainRoutePassInst.Controls

open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.IncCmp Formal.Rewrite.PlainRoutePass

/-- brhash's loop guard compare (rule 3) with `sgt` replaced by `ne`. -/
def rulesGuardNe : List Rule :=
  Brhash.rulesIn.set 3 (.comp [8, 9] 10 (.bin (.cmpi .ne) 32 (.var 0) (.lit 0)))

theorem control_guard_ne : check rulesGuardNe Brhash.cX = false := by decide +kernel

/-- At `n = INT_MIN` the mutated guard is true, the original first test false, the plain one true. -/
theorem control_guard_ne_values :
    (E.bin (.cmpi .ne) 32 (.var 0) (.lit 0)).eval [2147483648, 0] % 2 = 1 ∧
    fSlt.eval [fInc.eval [0], 2147483648] % 2 = 0 ∧
    fSlt.eval [0, gDec.eval [2147483648]] % 2 = 1 := by decide

/-- The certificate with channel 35 (a class channel: the loop header mux's output) left out of the class. -/
def cDrop : Cert := { Brhash.cX with K := Brhash.cX.K.erase 35 }

theorem control_class_drop : check Brhash.rulesIn cDrop = false := by decide +kernel

/-- brhash with the sink of the guard's false output (rule 11, `sink 22`) replaced by a computation on it. -/
def rulesCompute : List Rule :=
  Brhash.rulesIn.set 11 (.comp [22] 95 (.bin .addi 32 (.var 0) (.lit 1)))

theorem control_compute : check rulesCompute Brhash.cX = false := by decide +kernel

/-- The certificate claiming no input channels (which would make the theorems vacuous): `check = false` (T190). -/
def cNa0 : Cert := { Brhash.cX with na := 0 }

theorem control_na0 : check Brhash.rulesIn cNa0 = false := by decide +kernel

theorem control_ok : check Brhash.rulesIn Brhash.cX = true := Brhash.hcheck

end Formal.Rewrite.PlainRoutePassInst.Controls
