import Formal.Band.Inst.Item38Br4

/-!
# Formal.Band.Inst.Item38Br4Controls -- negative controls for board item 38's steer instance (shard A, 2026-11-29)

**Problem, plainly.** `SteerRace.instOK` is the whole side condition of `Item38Br4.setup`. Does it reject the
instance when the race is lost or the argument does not apply?

**Proved:**
- `control_kappa`: the same tables at scatter 1/4: `instOK = false` (the windows no longer fit the delays).
- `control_join`: the steer's join (`ucond_br4_j`, a C-element) treated as a plain gate (no feedback pin): `instOK =
  false` (its request pin at 0 alone does not force it to 0; the hold through its own output is needed).
- `control_enable`: one opened operand latch claimed with its enable at 0 instead of 1: `instOK = false` (the enable
  is the launch, known to be 1 in the window).
- `control_ok`: the unmutated tables pass.
-/

namespace Formal.Band.Inst.Item38Br4Controls
open Formal.Target Formal.Band.TabMem Formal.Band.TabStable Formal.Band.SteerRace Formal.Band.Inst.Item38Br4

def cKappa : SInst := { I with kn := 1, kd := 4 }

theorem control_kappa : instOK cKappa = false := by decide +kernel

def r0 : List MRow := I.rowsR.getD 0 []
def joinRow : MRow := r0.getLast?.getD default

theorem joinRow_is : joinRow.gate.name = "SLICE_X25Y38.DLUT.O6" ∧ joinRow.fb = some 4 := by decide +kernel

def cJoin : SInst := { I with rowsR := I.rowsR.set 0 (r0.set (r0.length - 1) { joinRow with fb := none }) }

theorem control_join : instOK cJoin = false := by decide +kernel

def s0 : List SRow := I.rowsS.getD 0 []
def latIdx : Nat := s0.findIdx fun r => r.ks.contains (1, true)
def latRow : SRow := s0.getD latIdx default

theorem latRow_is : latRow.ks.contains (1, true) = true := by decide +kernel

def cEnable : SInst :=
  { I with rowsS := I.rowsS.set 0 (s0.set latIdx { latRow with ks := latRow.ks.map fun e => if e = (1, true) then (1, false) else e }) }

theorem control_enable : instOK cEnable = false := by decide +kernel

theorem control_ok : instOK I = true := hI

end Formal.Band.Inst.Item38Br4Controls
