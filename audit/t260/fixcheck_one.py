#!/usr/bin/env python3
"""fixcheck_one.py CODE_EGDIR GRAPHDIR SIZES -- audit T260 follow-up: with CODE_EGDIR's whatif/search (one of: v27 without
the fix, research's fix ae8d32e5fa, the audit's own minimal fix in node_of only), every --all-sites --buildable-only
candidate's single-edit prediction on GRAPHDIR (period, or the ValueError text), then search.py's own greedy choice.
Prints one line per candidate:  CAND <edit> <period ps | ERR text>, then the census of link C nodes, then CHOSEN."""
import sys, os, io, contextlib
code, G, sizes = sys.argv[1], sys.argv[2], sys.argv[3]
sys.path.insert(0, code)
sys.argv = ["search.py", G, sizes, "--all-sites", "--buildable-only", "--wire", "1000"]
import search, whatif
g = search.G(G); g.use_aliases = True; g.stage_wire = search.WIRE
cands = search.candidates(g, sizes)
for c in cands:
    try:
        (lam, cyc), _ = search.predict(g, [c]); print("CAND %s %.3f" % (c, lam))
    except ValueError as x:
        print("CAND %s ERR %s" % (c, str(x)[:160].replace("\n", " ")))
cells = [n.get("cell", "") for n in g.nodes]
print("NODES ctl.u.u %d  $LUT6 %d  $LUT5 %d  total %d" % (sum(c.endswith(".ctl.u.u") for c in cells),
      sum(c.endswith(".ctl.u.u$LUT6") for c in cells), sum(c.endswith(".ctl.u.u$LUT5") for c in cells), len(cells)))
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    search.main()
for l in buf.getvalue().splitlines():
    if l.startswith(("all sites", "chosen", "ENV", "base", "step")): print("SEARCH " + l)
