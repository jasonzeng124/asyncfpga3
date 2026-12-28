# MIRS in bdc: the audit's check of the 2026-12-07 deadlock class, as a refusal (2026-12-08)

bdc/mirs_check.py is a port of the independent audit's audit/t259/mirs.py (claude/audit, T259, ON CALL 2026-12-08): one
fork reaching two inputs of one merge with no storage on either path (the kmp deadlock of 2026-12-07; the class and its
limits are in the module's docstring). emit_func runs it on every emission and refuses on a hit, as xblock_ring_check
refuses; a walk too large to decide (20000 states) is printed as a warning, not passed silently. No knob.

Before adoption (all in the flow's exact form = auto.py, then BDC_AUTO=1 + flow v24's BDC_ switches, and plain):
- **No emission changes.** ident.txt (ident1.sh: HEAD 192fc5906f's bdc against the working tree's, 149 fixtures =
  cloud/fixtures/frontend 111 + xblock/fixtures 26 + frontend_u4 12): plain 106 identical + 43 refused by both with the
  same error; flow 106 identical + 43 refused the same. So MIRS refuses nothing that emits today. Emit time +2 % in the
  flow form (largest added: 1.9 s on covariance plain).
- **It can fail.** nohandoff.py takes the cross-block token's handoff links out (the state between the two 12-07 fixes, the
  audit's MIRS_NOHANDOFF=1): bdc refuses exactly kmp, nested_conditionals_1 / 2, test_memory_13 / 14 / 15 / 16, wrap_if --
  the 8 that deadlocked 5 / 5 in the FA0 RTL runs -- and none of the other 18 xblock fixtures (nohandoff.txt).
- The audit's own script on the same 149 (audit_mirs_all_fixtures.txt): 0 hits on all 106 that emit.
- bdc pytest: the same 3 pre-existing failures, 66 pass.
Not shown: that the class is the only way these circuits deadlock (it is a check of one class, not a liveness proof).
