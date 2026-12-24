#!/usr/bin/env python3
"""whatif_short.py GRAPHDIR EDIT... -- research/tools/eventgraph/whatif.py's edits plus one more, on a timed event graph:
    short:INST:N    INST's matched-delay lines (udly / rdly / uack / us chains) keep only their first N elements: every
                    arc INTO chain element g[k], k >= N, costs 0 on both edges (the line as if built N long; the wire
                    into the line's reader is kept).  An ESTIMATE: a shorter line would also be placed and routed anew.
Prints the base and the edited period (max cycle ratio), and the edited critical cycle by stage."""
import sys, os, re
sys.path.insert(0, os.path.join(os.environ.get("VT_REPO", "/tmp/bot/vtrace/wt"), "research/tools/eventgraph"))
import whatif  # noqa: E402

CH = re.compile(r"\.(udly|rdly|uack|us)\.chain\.g\[(\d+)\]")


def short(g, inst, n):
    k = 0
    for a in g.arcs:
        nv = g.nodes[a["v"]]
        m = CH.search(nv.get("cell", ""))
        if nv["inst"] == inst and m and int(m.group(2)) >= n:
            a["w"] = 0
            k += 1
    if not k:
        raise ValueError("short: no chain element of %s at index >= %d" % (inst, n))
    return g


g = whatif.G(sys.argv[1])
base, _ = g.period()
g2 = g.copy()
for ed in sys.argv[2:]:
    p = ed.split(":")
    if p[0] == "short":
        short(g2, p[1], int(p[2]))
    else:
        g2.apply(ed)
lam, cyc = g2.period()
by, flips = g2.describe(cyc)
print("base %.0f ps  edited %.0f ps  delta %+.0f ps  (%s)" % (base, lam, lam - base, " ".join(sys.argv[2:])))
print("  cycle by stage (rise/fall ps): %s" % ", ".join("%s %d/%d" % (k, v[0], v[1]) for k, v in by.items()))
