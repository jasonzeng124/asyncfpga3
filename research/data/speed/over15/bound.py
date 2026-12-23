#!/usr/bin/env python3
"""bound.py GRAPHDIR [NAME=EDIT ...] -- optimistic bounds on a timed event graph (eventgraph.py's nodes.tsv / arcs.tsv).
Read-only use of research/tools/eventgraph (whatif.G, maxplus): nothing there is edited (memo key).
An EDIT zeroes the weight of every arc INTO a node whose instance (or cell path) matches a regex, optionally only on
rising (R) or falling (F) edges:  re:<regex>[:R|:F], several joined by ' AND '.
Zeroing an element's arcs is an UPPER BOUND on what removing that element could gain: nothing is added back for what a
real change would put in its place (wire, a wider latch, a longer line).  Prints the period and the critical cycle's
instances (rise / fall ps per instance) after each edit."""
import sys, re, os, collections
sys.path.insert(0, os.environ.get("EGTOOLS", "research/tools/eventgraph"))
import whatif, maxplus

def apply(g, spec):
    g = g.copy()
    for part in spec.split(" AND "):
        bits = part.split(":")
        assert bits[0] == "re", part
        rx = re.compile(bits[1]); edge = bits[2] if len(bits) > 2 else None
        for a in g.arcs:
            v = g.nodes[a["v"]]
            if rx.search(v["inst"]) or rx.search(v.get("cell", "")):
                if edge is None or v["edge"] == edge:
                    a["w"] = 0
    return g

def cycle_desc(g):
    arcs = maxplus.normalize(len(g.nodes), g.arcs)
    lam, cyc = maxplus.mcr(len(g.nodes), g.arcs, lenient=True)
    per = collections.OrderedDict()
    for i in cyc:
        v = g.nodes[arcs[i]["v"]]
        k = v["inst"] or v.get("net", "?")
        r, f = per.get(k, (0, 0))
        per[k] = (r + arcs[i]["w"], f) if v["edge"] == "R" else (r, f + arcs[i]["w"])
    return lam, ", ".join("%s %d/%d" % (k, r, f) for k, (r, f) in per.items() if r or f)

def main():
    d = sys.argv[1]
    g = whatif.G(d)
    lam0, desc = cycle_desc(g)
    print("graph %s (period in check.txt %d ps)" % (d, g.P))
    print("%-22s %8.0f ps            cycle: %s" % ("base", lam0, desc))
    for e in sys.argv[2:]:
        name, spec = e.split("=", 1)
        lam, desc = cycle_desc(apply(g, spec))
        print("%-22s %8.0f ps  %+6.2f %%  cycle: %s" % (name, lam, 100.0 * (lam - lam0) / lam0, desc))
        print("%-22s   edit: %s" % ("", spec))

main()
