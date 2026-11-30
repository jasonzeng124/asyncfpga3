#!/usr/bin/env python3
"""cycle_mix.py TEMPLATE.tsv [...] -- what the critical cycle of a route is made of, from its event-graph template
(npnr/tools/mk_template.py: P, N, C and A lines; arc weight = cell ps + wire ps, tokens).  The cycle is recomputed:
the maximum cycle ratio by bisection, then the positive cycle at (P - 1 ps) found by Bellman-Ford with predecessors.
Each arc u -> v of the cycle (u's net enters v's driver cell) is put in one class:
  line      into a matched-delay element from the element before it in the same line (X.chain.g[i-1] -> g[i])
  entry     into a matched-delay element from anything else (the request entering its line, possibly mid-line after
            a trim, through the line input net's side-tap tree)
  exit      out of a matched-delay element into a non-element (the line's output into its latch / controller)
  ctrl      everything else (controllers, latches, joins, forks, memory ports)
and the wire of each class is split into the part above a 'short hop' (the cycle's own shortest wire into that class,
a floor for what placement can do) and the rest.  Prints one row per kernel and the suite's totals; CYCLE_LIST=1 also
lists each cycle's arcs (class, wire, cell, the arc's net and sink cell)."""
import os
import re
import sys

CH = re.compile(r"^(.*)\.chain\.g\[(\d+)\]\.u$")


def load(path):
    P, cell, arcs, nets = None, {}, [], {}
    for l in open(path):
        f = l.rstrip("\n").split("\t")
        if f[0] == "P":
            P = int(f[1])
        elif f[0] == "N":
            nets[int(f[1])] = f[2]
        elif f[0] == "C":
            cell[int(f[1])] = f[2]
        elif f[0] == "A":
            arcs.append((int(f[1]), int(f[2]), int(f[3]), int(f[4]), int(f[5]), f[7]))
    return P, cell, arcs, nets


def pos_cycle(n, arcs, lam):
    """a cycle of positive w - lam * tokens, or None (Bellman-Ford, longest paths from a virtual source)"""
    d = [0.0] * n
    pred = [-1] * n
    x = -1
    for _ in range(n + 1):
        x = -1
        for i, (u, v, t, c, w, _) in enumerate(arcs):
            g = c + w - lam * t
            if d[u] + g > d[v] + 1e-9:
                d[v] = d[u] + g
                pred[v] = i
                x = v
        if x < 0:
            return None
    for _ in range(n):
        x = arcs[pred[x]][0]
    cyc, v = [], x
    while True:
        a = pred[v]
        cyc.append(a)
        v = arcs[a][0]
        if v == x:
            break
    return cyc[::-1]


def mcr(n, arcs, hi):
    lo = 0.0
    hi = float(hi) * 1.5 + 1000
    while hi - lo > 0.5:
        m = (lo + hi) / 2
        if pos_cycle(n, arcs, m) is None:
            hi = m
        else:
            lo = m
    return lo


def classify(cell, a):
    u, v, t, c, w, sink = a
    ms, mu = CH.match(sink), CH.match(cell.get(u, "") or "")
    if ms:
        if mu and mu.group(1) == ms.group(1) and int(mu.group(2)) == int(ms.group(2)) - 1:
            return "line"
        return "entry"
    if mu:
        return "exit"
    return "ctrl"


def main():
    K = ("line", "entry", "exit", "ctrl")
    tot = {k: [0, 0, 0, 0] for k in K}
    tP = 0
    print("%-22s %6s %6s | %s" % ("kernel", "P", "P*", "  ".join("%-26s" % ("%s n cell wire >floor" % k) for k in K)))
    for path in sys.argv[1:]:
        P, cell, arcs, nets = load(path)
        n = 1 + max(max(a[0], a[1]) for a in arcs)
        lam = mcr(n, arcs, P)
        cyc = pos_cycle(n, arcs, lam - 1.0)
        if cyc is None:
            print("%s: no cycle" % path)
            continue
        tok = sum(arcs[i][2] for i in cyc)
        W = sum(arcs[i][3] + arcs[i][4] for i in cyc)
        s = {k: [0, 0, 0, []] for k in K}
        for i in cyc:
            k = classify(cell, arcs[i])
            s[k][0] += 1
            s[k][1] += arcs[i][3]
            s[k][2] += arcs[i][4]
            s[k][3].append(arcs[i][4])
        name = re.sub(r"_s\d+\.tsv$", "", path.rsplit("/", 1)[-1])
        if os.environ.get("CYCLE_LIST"):
            for i in cyc:
                u, v, t, c, w, sink = arcs[i]
                print("  %-5s wire %5d cell %4d tok %d  %s -> %s" % (classify(cell, arcs[i]), w, c, t,
                                                               nets.get(u, "?"), sink))
        cols = []
        for k in K:
            fl = min(s[k][3]) if s[k][3] else 0
            above = sum(x - fl for x in s[k][3])
            cols.append("%-26s" % ("%2d %5d %6d %6d" % (s[k][0], s[k][1] / tok, s[k][2] / tok, above / tok)))
            tot[k][0] += s[k][0]
            tot[k][1] += s[k][1] / tok
            tot[k][2] += s[k][2] / tok
            tot[k][3] += above / tok
        tP += W / tok
        print("%-22s %6d %6d | %s  tokens %d" % (name, P, round(W / tok), "  ".join(cols), tok))
    print("suite sum of P %d ps; per class (cell, wire, wire above the class floor) as %% of it:" % tP)
    for k in K:
        print("  %-6s arcs %4d  cell %5.1f %%  wire %5.1f %%  above floor %5.1f %%" % (
            k, tot[k][0], 100 * tot[k][1] / tP, 100 * tot[k][2] / tP, 100 * tot[k][3] / tP))


if __name__ == "__main__":
    main()
