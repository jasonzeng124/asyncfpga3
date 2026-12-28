#!/usr/bin/env python3
"""nohandoff.py AUTO.mlir -- the negative control for bdc's MIRS refusal (bdc/mirs_check.py): emit with the cross-block
token's handoff links taken out (the state between bdc's two fixes of 2026-12-07, as the audit's MIRS_NOHANDOFF=1 does),
in the emission environment given. MIRS must refuse exactly the force-mc tests that deadlocked in the FA0 runs.
Prints one line: refused by MIRS / refused otherwise / emitted."""
import os
import sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../../../bdc"))
import emit  # noqa: E402

_rw = emit.mem_xblock_rewrite


def _rw2(func):
    plan = _rw(func)
    func._bdc_xblock_handoff = set()
    return plan


emit.mem_xblock_rewrite = _rw2
emit.HOST_MEM = True
name = sys.argv[2] if len(sys.argv) > 2 else sys.argv[1]
try:
    emit.generate(sys.argv[1], top=False)
    print(f"{name}: emitted")
except emit.EmitError as e:
    print(f"{name}: {'REFUSED BY MIRS' if 'MIRS' in str(e) else 'refused otherwise'}: {str(e)[:200]}")
