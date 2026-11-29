#!/usr/bin/env python3
"""hops.py GRAPHDIR ROUTED_JSON [--all] -- the critical cycle of a timed event graph (research/tools/eventgraph:
nodes.tsv / arcs.tsv / check.txt), hop by hop, with where nextpnr put each end.

For every arc of the critical cycle: the kind (inter: between kernel instances, intra: inside one, chain: inside a
matched delay), the wire and cell delay, the driving and the sink cell, their slices (NEXTPNR_BEL in the routed json
nextpnr wrote, original cell names) and the distance between them in CLB columns (two slices per CLB) and rows.
Then a summary: wire per hop by distance class -- how much of the cycle's wire is distance (placement) and how much
is the fixed cost of leaving one slice for another.

--all: also every arc of the graph (not only the critical cycle) summarised by distance class.
"""
import json
import os
import re
import sys
from collections import defaultdict

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../research/tools/eventgraph"))
import maxplus  # noqa: E402

CHAIN = re.compile(r"\.chain\.g\[\d+\]")
SL = re.compile(r"SLICE_X(\d+)Y(\d+)")


def inst_of(cell):
    if not cell.startswith("bridge_i.udut."):
        return cell
    return cell[len("bridge_i.udut."):].split(".")[0].split("$")[0]


def load_graph(d):
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(d, "nodes.tsv"))]
    nodes = [dict(zip(rows[0], r)) for r in rows[1:]]
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(d, "arcs.tsv"))]
    arcs = []
    for r in rows[1:]:
        a = dict(zip(rows[0], r))
        arcs.append(dict(u=int(a["u"]), v=int(a["v"]), w=int(a["w_ps"]), o=int(a["offset"]),
                         wire=int(a["wire_ps"]), arc=int(a["arc_ps"]), pin=a.get("pin", ""),
                         typ=a.get("typ", ""), slack=float(a.get("slack_ps", 0) or 0)))
    m = re.search(r"period P = (\d+)", open(os.path.join(d, "check.txt")).read())
    return nodes, arcs, int(m.group(1)) if m else None


def load_bels(rj):
    j = json.load(open(rj))
    m = j["modules"][list(j["modules"])[0]]
    bel = {}
    for name, c in m["cells"].items():
        b = c.get("attributes", {}).get("NEXTPNR_BEL", "")
        s = SL.search(b)
        if s:
            bel[name] = (int(s.group(1)), int(s.group(2)), b.split("/")[-1])
        elif b:
            bel[name] = (None, None, b)
    return bel


def dist(bel, a, b):
    pa, pb = bel.get(a), bel.get(b)
    if not pa or not pb or pa[0] is None or pb[0] is None:
        return None
    return abs(pa[0] // 2 - pb[0] // 2), abs(pa[1] - pb[1]), pa[0] == pb[0] and pa[1] == pb[1]


def dclass(d):
    if d is None:
        return "?"
    dx, dy, same = d
    if same:
        return "same slice"
    if dx == 0 and dy == 0:
        return "same CLB"
    m = dx + dy
    return "1-2" if m <= 2 else "3-5" if m <= 5 else "6-10" if m <= 10 else ">10"


def main():
    av = sys.argv[1:]
    d, rj = av[0], av[1]
    nodes, arcs, P = load_graph(d)
    bel = load_bels(rj)
    lam, cyc = maxplus.mcr(len(nodes), arcs)
    tok = sum(arcs[i]["o"] for i in cyc)
    print(f"P={P} lambda={lam:.0f} cycle arcs={len(cyc)} tokens={tok}")
    summ = defaultdict(lambda: [0, 0, 0])
    tot = defaultdict(int)
    for i in cyc:
        a = arcs[i]
        nu, nv = nodes[a["u"]], nodes[a["v"]]
        cu, cv = nu["cell"], nv["cell"]
        k = "inter" if inst_of(cu) != inst_of(cv) else ("chain" if CHAIN.search(cu) and CHAIN.search(cv) else "intra")
        if cu == cv:
            k = "self"
        dd = dist(bel, cu, cv)
        dc = dclass(dd) if cu != cv else "-"
        tot["wire"] += a["wire"]; tot["cell"] += a["arc"]; tot[k] += a["wire"]
        if cu != cv:
            s = summ[(k, dc)]; s[0] += 1; s[1] += a["wire"]
        ds = "" if dd is None else f"dx{dd[0]:>2} dy{dd[1]:>2}"
        print(f"  {k:5s} wire {a['wire']:5d} cell {a['arc']:4d} o{a['o']} {ds:10s} {dc:10s} "
              f"{nu['name'][-38:]:38s}{nu['edge']} -> {cv[-44:]}/{a['pin']}")
    print(f"cycle: wire {tot['wire']} cell {tot['cell']} (inter {tot['inter']}, intra {tot['intra']}, "
          f"chain {tot['chain']})")
    print("wire per hop by distance (kind, class: hops, wire ps, mean):")
    for (k, dc), s in sorted(summ.items()):
        print(f"  {k:5s} {dc:10s} {s[0]:3d} hops {s[1]:6d} ps  mean {s[1] / s[0]:6.0f}")
    if "--all" in av:
        alls = defaultdict(lambda: [0, 0])
        for a in arcs:
            cu, cv = nodes[a["u"]]["cell"], nodes[a["v"]]["cell"]
            if cu == cv or not cu or not cv:
                continue
            dc = dclass(dist(bel, cu, cv))
            alls[dc][0] += 1; alls[dc][1] += a["wire"]
        print("every arc between cells, by distance class:")
        for dc, s in sorted(alls.items()):
            print(f"  {dc:10s} {s[0]:5d} arcs  mean wire {s[1] / s[0]:6.0f} ps")


if __name__ == "__main__":
    main()
