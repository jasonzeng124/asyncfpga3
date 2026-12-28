#!/usr/bin/env python3
"""inject_ca.py TREE FAULT corner_audit-args... -- run TREE's research/tools/corner_audit.py main() in this process
(CA_FAST=1: its base run is in-process) with one audit defect injected, for the verdict tests (gates_test.sh).
FAULT:
  skew_rc2      skew.main prints its "Rule E did not run" abort and returns 2 (no E row at all)
  arb_raise     arb_fork.main raises (corner_audit records rc 2)
  j_neg         arb_fork prints one extra VIOLATED client row, guarded -5, and returns 1
  j_unres       arb_fork prints one NOT RESOLVED client and returns 1 (a violation's rc 1 hides arb_fork's gap rc 2)
  f_gap         tighten's log gets a rule F line "-- not audited" (a sized rule not measured)
  unknown_rule  tighten's log gets a section "Z." with one row at margin -7 (a rule letter nobody placed)
  ch_short      tighten's rule C hold bound reads 100 ps vs 667 ps needed (TOO SHORT)
  none          nothing injected (the control)"""
import contextlib, io, os, re, sys
tree, fault = sys.argv[1], sys.argv[2]
sys.argv = [sys.argv[0]] + sys.argv[3:]
os.environ["CA_FAST"] = "1"
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
import corner_audit as CA                                   # noqa: E402
sdf_arg = None
_orig_worker = CA.worker


def worker(sdf, spec):
    # the audits are imported inside worker(); wrap them on first use
    sys.path.insert(0, str(CA.VERIFY))
    saved = sys.argv
    sys.argv = [sys.argv[0], str(sdf)]
    import skew, tighten as T, arb_fork                     # noqa: E401
    sys.argv = saved
    if not getattr(T, "_inj", False):
        T._inj = True
        om_t, om_s, om_a = T.main, skew.main, arb_fork.main

        def t_main():
            b = io.StringIO()
            with contextlib.redirect_stdout(b):
                rc = om_t()
            t = b.getvalue()
            if fault == "f_gap":
                t += "\nF. a fast-fall line is flushed before its input can rise again\n" \
                     "  bridge_i.udut.injected_fastfall.udly       1234 -- not audited\n"
                rc = 1
            elif fault == "unknown_rule":
                t += "\nZ. an injected rule nobody placed\n  bridge_i.udut.injected_cell  margin -7\n"
                rc = 1
            elif fault == "ch_short":
                t = re.sub(r"hold is bounded below by best \+ delta: \d+ ps vs (\d+) ps needed  ok",
                           r"hold is bounded below by best + delta: 100 ps vs \1 ps needed  TOO SHORT", t, count=1)
                rc = 1
            sys.stdout.write(t)
            return rc

        def s_main():
            if fault == "skew_rc2":
                print("rule E       injected")
                print("\n  ABORT: the walk from injected did not settle.")
                print("         Rule E did not run.  This is a gap, not a pass.")
                return 2
            return om_s()

        def a_main(argv):
            if fault == "arb_raise":
                raise KeyError("injected: no arbiter JSON")
            rc = om_a(argv)
            if fault == "j_neg":
                print("  VIOLATED bridge_i.udut.injected_merge.uarb1 client 1: A0 late 900 ps, grant early 800 ps, "
                      "shared 0 ps, raw -100, guarded -5")
                return 1
            if fault == "j_unres":
                print("  bridge_i.udut.injected_merge.uarb1 client 2: NOT RESOLVED (KeyError injected) -- a gap, not a pass")
                print("  VIOLATED bridge_i.udut.injected_merge.uarb1 client 1: A0 late 900 ps, grant early 950 ps, "
                      "shared 0 ps, raw +50, guarded +0")
                return 1
            return rc
        T.main, skew.main, arb_fork.main = t_main, s_main, a_main
    return _orig_worker(sdf, spec)


CA.worker = worker
CA.main()
