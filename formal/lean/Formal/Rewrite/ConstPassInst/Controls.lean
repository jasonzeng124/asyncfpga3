import Formal.Rewrite.ConstPassInst.Lfsrfind

/-!
# Formal.Rewrite.ConstPassInst.Controls -- negative controls for the constant-bound pass (shard A, 2026-11-29)

**Problem, plainly.** `ConstPass.check` is the side condition. Does it reject the graphs where the move is wrong?

**Proved:**
- `control_wide`: lfsrfind with its counter's zero-extension widened from 8 to 9 bits (rule 26, `extui 8` ->
  `extui 9`): `check = false`. The mutation is really unsafe (`control_wide_values`): a 9-bit counter can hold 511,
  where `ult(511 + 1, 256)` (the increment wraps to 0) is true and `ult(511, 255)` is false.
- `control_cst0`: the certificate claiming a bound of 0: `check = false` (`c - 1` would wrap).
- `control_na0`: a certificate claiming no input channels fails `check`.
- `control_ok`: the unmutated pair passes.
-/

namespace Formal.Rewrite.ConstPassInst.Controls

open Formal.Net.Kahn Formal.Net.GcdHw Formal.Rewrite.ConstPass

def rulesWide : List Rule := Lfsrfind.rulesIn.set 26 (.comp [36] 44 (.un .extui 9 (.var 0)))

theorem control_wide : check rulesWide Lfsrfind.cX = false := by decide +kernel

theorem control_wide_values :
    (fUltInc 9 256).eval [511, 0] % 2 = 1 ∧ (fUlt 9 255).eval [511, 0] % 2 = 0 := by decide

def cZero : Cert := { Lfsrfind.cX with cst := 0 }

theorem control_cst0 : check Lfsrfind.rulesIn cZero = false := by decide +kernel

def cNa0 : Cert := { Lfsrfind.cX with na := 0 }

theorem control_na0 : check Lfsrfind.rulesIn cNa0 = false := by decide +kernel

theorem control_ok : check Lfsrfind.rulesIn Lfsrfind.cX = true := Lfsrfind.hcheck

end Formal.Rewrite.ConstPassInst.Controls
