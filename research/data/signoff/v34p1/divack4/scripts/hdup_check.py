#!/usr/bin/env python3
"""hdup_check.py TREE: a rule H label printed twice in tighten's log (worst -50, then +20).  R1's worker read the H rows
from parse_logs' constraints with a dict comprehension (the LAST row of a label wins: +20, fail open); the patched worker
and D12's _gap_ackdec read _hrows_from_log (the worst per label: -50).  Exit 0 iff the patched reading is the worst and
the R1 reading shows the defect (the check can fail both ways)."""
import os, sys
TREE = sys.argv[1]
sys.path[:0] = [os.path.join(TREE, "cells/verify"), os.path.join(TREE, "research/tools")]
import corner_audit as CA          # noqa: E402
import tighten as T                # noqa: E402
log = "\n".join(["H. ack hold", "  top.ulink_x.ctl.u.u: ack 100 hold 50 margin -50", "  top.ulink_y.ctl.u.u: margin 30",
                 "  top.ulink_x.ctl.u.u: ack 200 hold 180 margin 20", ""])
out = {"tighten_log": log, "skew_log": "", "arb_log": ""}
try:
    cons = CA.parse_logs(out, [], T)
except Exception as e:             # parse_logs needs more of out on this tree: build the H keys as it does
    print("parse_logs raised %s: %s; keys built as put() does" % (type(e).__name__, e))
    cons = {"H top.ulink_x.ctl.u.u": {"margin": -50, "text": "top.ulink_x.ctl.u.u: ack 100 hold 50 margin -50"},
            "H top.ulink_y.ctl.u.u": {"margin": 30, "text": "top.ulink_y.ctl.u.u: margin 30"},
            "H top.ulink_x.ctl.u.u #2": {"margin": 20, "text": "top.ulink_x.ctl.u.u: ack 200 hold 180 margin 20"}}
r1 = {c["text"].split()[0].rstrip(":"): c["margin"] for k, c in cons.items() if k.startswith("H ")}
new = CA._hrows_from_log(log)
print("constraint keys:", sorted(k for k in cons if k.startswith("H ")))
print("R1 reading:", r1, " patched reading:", new)
ok = new.get("top.ulink_x.ctl.u.u") == -50 and r1.get("top.ulink_x.ctl.u.u") == 20 and new.get("top.ulink_y.ctl.u.u") == 30
print("PASS" if ok else "FAIL"); sys.exit(0 if ok else 1)
