#!/usr/bin/env python3
"""time_srow.py TREE TIMES_FILE corner_audit-args... -- TREE's corner_audit main() in this process with
station_row.rows wrapped by a timer: every call (the base run and any forked run) appends "pid seconds rows" to
TIMES_FILE. The runtime rule S adds to a corner_audit run is the sum."""
import os, sys, time
tree, tf = sys.argv[1], sys.argv[2]
sys.argv = [os.path.join(tree, "research", "tools", "corner_audit.py")] + sys.argv[3:]
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
import station_row                                          # noqa: E402
_rows = station_row.rows


def rows(*a, **k):
    t0 = time.time()
    r = _rows(*a, **k)
    with open(tf, "a") as f:
        f.write("%d %.2f %d\n" % (os.getpid(), time.time() - t0, len(r[0])))
    return r


station_row.rows = rows
import corner_audit as CA                                   # noqa: E402
sys.exit(CA.main())
