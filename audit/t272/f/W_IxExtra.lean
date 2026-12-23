import Formal.Signoff.Ix
/-! Ix.lean's docstring item 5 says the arbiter's state waits on its request pins for BOTH edges; the file proves only
the rise. The fall facts, decided here from the same INIT (32'hFFF0FFB2, q held 1, rst 0): -/
namespace AuditF.IxExtra
open Formal.Signoff.Ix
theorem arbiter_q_fall :
    Needs 5 0xFFF0FFB2 (fx [(2, true), (3, false)]) 0 false true ∧
    Needs 5 0xFFF0FFB2 (fx [(2, true), (3, false)]) 1 true true ∧
    Needs 5 0xFFF0FFB2 (fx [(2, true), (3, false)]) 4 false true := by decide
/-- station mutation that is NOT equivalent (I6 changed bit 16, an I4 = 1 address the Lean holds at 0 -- an
equivalent mutant): bit 0 set (p_req = 1 with joined = 0) breaks "p_req's rise needs joined" -/
theorem station_mut_breaks : ¬ Needs 5 0x0C0C0C0D (fx [(3, false), (4, false)]) 1 true false := by decide
end AuditF.IxExtra
