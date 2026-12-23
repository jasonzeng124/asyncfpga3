import Formal.Band.Inst.Item47V13Hold

/-!
# Formal.Band.Inst.Item47V13HoldControls -- negative controls for board item 47 v13's hold instances (shard A, 2026-11-29)

**Problem, plainly.** `HoldRace.instOK` is the whole side condition of `Item47V13Hold.hold_0`. Does it reject the
instance when the argument does not apply?

**Proved:**
- `control_kappa`: the same tables at scatter 1/4: `instOK = false`.
- `control_sender`: the sender latch's row without its feedback pin (`fb := none`): `instOK = false` (a closed latch
  holds its bit only through its own output).
- `control_pol`: the receiving latch's enable claimed active-low (`pe := true`): `instOK = false`.
- `control_ok`: the unmutated tables pass.
-/

namespace Formal.Band.Inst.Item47V13HoldControls
open Formal.Target Formal.Band.TabMem Formal.Band.HoldRace Formal.Band.Inst.Item47V13Hold

def cKappa : HInst := { I_0 with kn := 1, kd := 4 }

theorem control_kappa : instOK cKappa = false := by decide +kernel

def r0 : List MRow := I_0.rowsA.getD 0 []
def sRow : MRow := r0.getLast?.getD default

theorem sRow_is : sRow.gate.out = I_0.nS ∧ sRow.fb.isSome = true := by decide +kernel

def cSender : HInst := { I_0 with rowsA := I_0.rowsA.set 0 (r0.set (r0.length - 1) { sRow with fb := none }) }

theorem control_sender : instOK cSender = false := by decide +kernel

def cPol : HInst := { I_0 with pe := true }

theorem control_pol : instOK cPol = false := by decide +kernel

theorem control_ok : instOK I_0 = true := hI_0

end Formal.Band.Inst.Item47V13HoldControls
