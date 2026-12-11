#!/usr/bin/env python3
"""fixcmp.py FCDIR SNAPDIR -- audit T260 follow-up: compare fixcheck_one.py's outputs (pre = 19e37d233d's whatif, fix =
research's ae8d32e5fa, mine = the audit's own minimal fix in node_of's fallback) per graph, and count the h ($LUT5)
nodes' arcs in each real v27 graph (nodes.tsv / arcs.tsv read directly)."""
import sys, os, glob, re, collections
fc, snap = sys.argv[1], sys.argv[2]
def load(p):
    c, s = {}, []
    for l in open(p):
        if l.startswith("CAND "):
            _, e, r = l.rstrip("\n").split(" ", 2); c[e] = r
        elif l.startswith(("SEARCH", "NODES")): s.append(l.rstrip("\n"))
        elif "Traceback" in l or "Error" in l: s.append("PYERR " + l.strip())
    return c, s
for g in sorted(glob.glob(os.path.join(snap, "su_*_0"))):
    b = os.path.basename(g)
    R = {v: load(os.path.join(fc, "%s.%s.txt" % (b, v))) for v in ("pre", "fix", "mine")}
    n = {v: (sum(not r.startswith("ERR") for r in R[v][0].values()), len(R[v][0])) for v in R}
    print("== %s  modelled/candidates: pre %d/%d  fix %d/%d  mine %d/%d" % (b, *n["pre"], *n["fix"], *n["mine"]))
    for e in sorted(set(R["pre"][0]) | set(R["fix"][0])):
        a, f, m = R["pre"][0].get(e), R["fix"][0].get(e), R["mine"][0].get(e)
        if a != f: print("  pre!=fix  %s\n     pre: %s\n     fix: %s" % (e, a, f))
        if f != m: print("  fix!=mine %s\n     fix: %s\n    mine: %s" % (e, f, m))
    for v in ("pre", "fix", "mine"):
        for l in R[v][1]:
            if l.startswith(("SEARCH chosen", "SEARCH ENV", "NODES", "PYERR")): print("  %-4s %s" % (v, l[:200]))
    # h nodes' arcs, from the graph files
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(g, "nodes.tsv"))]
    h = rows[0]; nodes = {int(r[h.index("id")]): dict(zip(h, r)) for r in rows[1:]}
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(g, "arcs.tsv"))]
    ha = rows[0]; arcs = [dict(zip(ha, r)) for r in rows[1:]]
    H = {i for i, x in nodes.items() if x.get("cell", "").endswith(".ctl.u.u$LUT5")}
    Q = {i for i, x in nodes.items() if x.get("cell", "").endswith(".ctl.u.u$LUT6")}
    k = collections.Counter()
    for a in arcs:
        u, v = int(a["u"]), int(a["v"])
        if u in H: k["out_of_h->" + ("q" if v in Q else "h" if v in H else "other")] += 1
        if v in H: k["into_h<-" + ("q" if u in Q else "h" if u in H else "other")] += 1
    print("  graph: %d q nodes, %d h nodes; h arcs %s" % (len(Q), len(H), dict(k)))
