#!/usr/bin/env python3
"""s_inject.py TREE FAULT corner_audit-args... -- TREE's corner_audit.py main() in this process with one defect injected
(the pattern of research/data/signoff/tests/inject_ca.py).  FAULT:
  c_cannot   every rule C row in tighten's log replaced by its "cannot pair with a RAM in its own instance" line (rule
             C did not measure; rule S, which continues rule C, must not pair either: the latch keeps G I-capture)
  none       nothing injected (the control)"""
import contextlib, io, os, re, sys
tree, fault = sys.argv[1], sys.argv[2]
sys.argv = [sys.argv[0]] + sys.argv[3:]
os.environ["CA_FAST"] = "1"
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
import corner_audit as CA                                   # noqa: E402
_orig_worker = CA.worker


def worker(sdf, spec):
    sys.path.insert(0, str(CA.VERIFY))
    saved = sys.argv
    sys.argv = [sys.argv[0], str(sdf)]
    import tighten as T                                     # noqa: E401
    sys.argv = saved
    if not getattr(T, "_sinj", False):
        T._sinj = True
        om_t = T.main

        def t_main():
            b = io.StringIO()
            with contextlib.redirect_stdout(b):
                rc = om_t()
            t = b.getvalue()
            if fault == "c_cannot":
                t, n = re.subn(r"^  (\S+): \d+ links, ack trails the clock edge by -?\d+ ps, t_co -?\d+ -> margin -?\d+ ps.*$",
                               lambda m: "  %s: cannot pair with a RAM in its own instance (%s)"
                               % (m.group(1), m.group(1).rpartition(".")[0]), t, flags=re.M)
                print("s_inject: %d rule C row(s) replaced" % n, file=sys.stderr)
                rc = 1
            sys.stdout.write(t)
            return rc
        T.main = t_main
    return _orig_worker(sdf, spec)


CA.worker = worker
sys.exit(CA.main())
