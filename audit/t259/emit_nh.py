#!/usr/bin/env python3
"""T259: bdc's emit.py main, with the 12-07 handoff links taken out (the state between bdc's two fixes) -- the NH arm,
to test that MIRS's hits are the deadlocks. usage: BDC=<bdc dir> emit_nh.py <emit.py args>"""
import os
import sys
sys.path.insert(0, os.environ["BDC"])
sys.argv[0] = os.path.join(os.environ["BDC"], "emit.py")
import emit  # noqa: E402
_rw = emit.mem_xblock_rewrite


def _rw2(func):
    plan = _rw(func)
    func._bdc_xblock_handoff = set()
    return plan


emit.mem_xblock_rewrite = _rw2
sys.exit(emit.main())
