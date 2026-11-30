#!/usr/bin/env python3
"""pin_whatif.py GRAPHDIR ROUTED_JSON [BAND]   (PIN_WHATIF_NOCHAIN=1: the delay chains keep their pins;
PIN_WHATIF_NOA6=1: no arc moves onto A6 -- the chipdb has no permutation pip from physical A6, so the router alone
cannot put an input there) -- the period a route would have if every LUT's event-graph inputs entered
on the fastest pins it has free, the routes otherwise unchanged: the judge's site-pin delay (prjxray-db SLICEL,
fast_min + band (slow_max - fast_min)) of each arc's pin is swapped for the pin it would get.  Per sink LUT, its graph
arcs take pins in order of slack (critical first): A6 when the LUT sits alone in its site's LUT6 slot (no 5LUT used
beside it), then A5, A4, A3, A2, A1.  An upper bound in one way (no routing detours, no IMUX conflict) and a lower
bound in another (data inputs, which the flow sizes its chains to, keep their pins)."""
import csv
import json
import os
import re
import sys

FMIN = {"A1": .172, "A2": .170, "A3": .107, "A4": .086, "A5": .033, "A6": .002}
SMAX = {"A1": .516, "A2": .507, "A3": .344, "A4": .284, "A5": .112, "A6": .005}


def mcr(n, arcs):
    """max cycle ratio sum(w) / sum(tok) by bisection with Bellman-Ford (positive cycle at lam => ratio > lam)"""
    lo, hi = 0.0, sum(max(0, w) for _, _, w, _ in arcs)
    for _ in range(60):
        lam = (lo + hi) / 2
        d = [0.0] * n
        pos = False
        for it in range(n + 1):
            ch = False
            for u, v, w, t in arcs:
                x = d[u] + w - lam * t
                if x > d[v] + 1e-9:
                    d[v] = x; ch = True
            if not ch:
                break
        else:
            pos = True
        if pos:
            lo = lam
        else:
            hi = lam
        if hi - lo < 0.5:
            break
    return hi


def main():
    g, rj = sys.argv[1], sys.argv[2]
    band = float(sys.argv[3]) if len(sys.argv) > 3 else 0.288
    nochain = os.environ.get("PIN_WHATIF_NOCHAIN") == "1"   # leave the delay chains' pins as routed
    noa6 = os.environ.get("PIN_WHATIF_NOA6") == "1"         # A6 not available (the router alone: no A6 permutation)
    J = {p: 1000 * (FMIN[p] + band * (SMAX[p] - FMIN[p])) for p in FMIN}
    Jc = {p: 1000 * (FMIN[p] + 0.21 * (SMAX[p] - FMIN[p])) for p in FMIN}
    nodes = list(csv.DictReader(open(os.path.join(g, "nodes.tsv")), delimiter="\t"))
    arcs = list(csv.DictReader(open(os.path.join(g, "arcs.tsv")), delimiter="\t"))
    m = json.load(open(rj))["modules"]
    m = m[list(m)[0]]
    bel = {n: c.get("attributes", {}).get("NEXTPNR_BEL", "") for n, c in m["cells"].items()}
    used = set(bel.values())
    CH = re.compile(r"\.chain\.g\[\d+\]\.u$")
    by_sink = {}
    for i, a in enumerate(arcs):
        by_sink.setdefault(nodes[int(a["v"])]["cell"], []).append(i)
    neww = {}
    stat = {"a6": 0, "moved": 0}
    for cell, idx in by_sink.items():
        b = bel.get(cell, "")
        mm = re.match(r"(.*)/([A-D])([56])LUT$", b)
        if not mm or (nochain and CH.search(cell)):
            continue
        alone6 = mm.group(3) == "6" and ("%s/%s5LUT" % (mm.group(1), mm.group(2))) not in used and not noa6
        order = (["A6"] if alone6 else []) + ["A5", "A4", "A3", "A2", "A1"]
        # one pin per distinct driving net (several graph arcs can share a net: rise and fall edges)
        nets = []
        for i in sorted(idx, key=lambda i: int(arcs[i]["slack_ps"])):
            net = nodes[int(arcs[i]["u"])]["name"]
            if net not in nets:
                nets.append(net)
        pin_of = {net: order[k] for k, net in enumerate(nets) if k < len(order)}
        for i in idx:
            a = arcs[i]; p = a["pin"]
            if p not in J:
                continue
            q = pin_of.get(nodes[int(a["u"])]["name"], p)
            T = Jc if CH.search(cell) else J
            neww[i] = int(a["w_ps"]) - T[p] + T[q]
            stat["moved"] += p != q; stat["a6"] += q == "A6"
    A = [(int(a["u"]), int(a["v"]), int(a["w_ps"]), int(a["offset"])) for a in arcs]
    B = [(u, v, neww.get(i, w), t) for i, (u, v, w, t) in enumerate(A)]
    p0, p1 = mcr(len(nodes), A), mcr(len(nodes), B)
    print("%s: period %.0f -> %.0f ps (%+.1f %%) with pins reassigned (%d arcs moved, %d onto A6)" % (
        os.path.basename(os.path.dirname(os.path.normpath(g))), p0, p1, 100 * (p1 / p0 - 1), stat["moved"], stat["a6"]))


if __name__ == "__main__":
    main()
