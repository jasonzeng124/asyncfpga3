import Formal.Band.Inst.Dot2X0Y11
import Formal.Band.Inst.Dot2X0Y11K8

/-!
# Formal.Band.Inst.Dot2X0Y11Controls -- negative controls for the dot2 RAMB18_X0Y11 setup instances (shard A, 2026-11-29)

**Problem, plainly.** `RamSetup.instOK` is the whole side condition of `Dot2X0Y11.setup` and `Dot2X0Y11K8.setup`.
A check that cannot fail is worth nothing: does it reject the instance when the race is lost, or when the argument
does not apply?

**Proved** (each on the kappa = 1/20 instance unless said otherwise):
- `control_su`: every setup time 149 ps longer (the instance's margin is 148 ps): `instOK = false`.
- `control_host`: in corner slice 0, address pin ADDRARDADDR6's mux LUT (`SLICE_X9Y14.CLUT`) without the premise
  that the host port's request (its pin 1) is 0: `instOK = false`. With the host request free, the host's address
  bit (pin 4) can reach the RAM, so the LUT is not forced to the port's address bit.
- `control_chain`: in slice 0, the delay line's element (`SLICE_X5Y6.BLUT`) claimed to be held by its pin 3 instead
  of its chain pin 0: `instOK = false` (pin 3 at 0 does not force it).
- `control_kappa`: the kappa = 2/25 instance's tables with the scatter raised to 9/100: `instOK = false`.
- `control_ok`, `control_ok8`: the unmutated tables pass.
-/

namespace Formal.Band.Inst.Dot2X0Y11Controls
open Formal.Target Formal.Band.TabTree Formal.Band.RamSetup

open Formal.Band.Inst.Dot2X0Y11 in
def cSu : Inst := { I with su := I.su.map (· + 149) }

theorem control_su : instOK cSu = false := by decide +kernel

open Formal.Band.Inst.Dot2X0Y11 in
def rows6 : List Row := (I.rowsA.getD 0 []).getD 2 []
def mux6 : Row := rows6.getD 1 default

theorem mux6_is : mux6.gate.name = "SLICE_X9Y14.CLUT.O6" ∧ mux6.ps = [0, 1, 2, 5, 3] ∧
    (mux6.pcs.getD 1 ⟨0, []⟩).src = 21892 ∧ (mux6.pcs.getD 4 ⟨0, []⟩).src ≠ 21892 := by decide +kernel

open Formal.Band.Inst.Dot2X0Y11 in
def cHost : Inst :=
  { I with rowsA := I.rowsA.set 0 ((I.rowsA.getD 0 []).set 2 (rows6.set 1 { mux6 with ps := mux6.ps.erase 1 })) }

theorem control_host : instOK cHost = false := by decide +kernel

open Formal.Band.Inst.Dot2X0Y11 in
def lineRow : Row := (I.rowsC.getD 0 []).getD 6 default

theorem lineRow_is : lineRow.gate.name = "SLICE_X5Y6.BLUT.O6" ∧ lineRow.ps = [0, 1, 2, 4, 5] := by decide +kernel

open Formal.Band.Inst.Dot2X0Y11 in
def cChain : Inst := { I with rowsC := I.rowsC.set 0 ((I.rowsC.getD 0 []).set 6 { lineRow with ps := [3, 1, 2, 4, 5] }) }

theorem control_chain : instOK cChain = false := by decide +kernel

def cKappa : Inst := { Formal.Band.Inst.Dot2X0Y11K8.I with kn := 9, kd := 100 }

theorem control_kappa : instOK cKappa = false := by decide +kernel

theorem control_ok : instOK Formal.Band.Inst.Dot2X0Y11.I = true := Formal.Band.Inst.Dot2X0Y11.hI

theorem control_ok8 : instOK Formal.Band.Inst.Dot2X0Y11K8.I = true := Formal.Band.Inst.Dot2X0Y11K8.hI

end Formal.Band.Inst.Dot2X0Y11Controls
