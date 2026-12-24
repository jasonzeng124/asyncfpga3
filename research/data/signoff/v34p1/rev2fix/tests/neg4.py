#!/usr/bin/env python3
"""neg4.py TREE signoff_size-args... -- P4's NEG: TREE's signoff_size.py, with every arc line matching $NEG4_PAT dropped
from the corner's MIN SDF only (signoff_min.sdf): those arcs are in the MAX map and not in the MIN map, so the twin
reads them at MAX on the must-be-later side (MIN-map misses).  HEAD: counted only (signoff.txt); P4: a GATE row (X)."""
import os, re, sys, pathlib
tree, pat = sys.argv[1], re.compile(os.environ["NEG4_PAT"])
sys.path.insert(0, tree + "/research/tools")
sys.path.insert(0, tree + "/cells/verify")
sys.argv = [tree + "/research/tools/signoff_size.py"] + sys.argv[2:]
import signoff_audit as SO
o = SO.write_corner
def wc(xsdf, out, io_col, ic_col):
    n = o(xsdf, out, io_col, ic_col)
    if pathlib.Path(out).name == "signoff_min.sdf":
        lines = open(out).read().splitlines(True)
        keep = [l for l in lines if not (("(INTERCONNECT" in l or "(IOPATH" in l) and pat.search(l))]
        open(out, "w").writelines(keep)
        print("neg4: dropped %d arc line(s) from %s" % (len(lines) - len(keep), out), file=sys.stderr)
    return n
SO.write_corner = wc
import signoff_size
sys.exit(signoff_size.main())
