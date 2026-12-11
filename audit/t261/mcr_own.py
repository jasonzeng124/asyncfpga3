#!/usr/bin/env python3
"""mcr_own.py -- audit T261: the maximum cycle ratio (sum w / sum o over a cycle) of an event graph, by the audit's own
method (not research/tools/eventgraph/maxplus.py): bisection on lam with a vectorised Bellman-Ford longest-path test
(a cycle with sum(w - lam*o) > 0 exists iff lam < lam*), then the critical cycle read from the predecessor graph and
its exact ratio checked by one more test at lam = that ratio.  Offsets may be negative (any labelling); a positive
cycle at every lam (a cycle with <= 0 tokens and positive weight) gives inf.
    mcr(n, U, V, W, O) -> (lam, [arc indices of a critical cycle])"""
import numpy as np

def _positive_cycle(n, U, V, C, want_cycle=False):
    d = np.zeros(n); pred = np.full(n, -1, dtype=np.int64)
    for it in range(n + 1):
        cand = d[U] + C
        nd = d.copy(); np.maximum.at(nd, V, cand)
        ch = nd > d + 1e-9
        if not ch.any():
            return None
        # predecessor of each changed node: an arc achieving the new max
        idx = np.nonzero(ch[V] & (np.abs(cand - nd[V]) < 1e-9))[0]
        pred[V[idx]] = idx
        d = nd
    if not want_cycle:
        return True
    # walk predecessors n times from a node changed in the last round: we land on a cycle
    x = int(np.nonzero(ch)[0][0])
    for _ in range(n):
        x = int(U[pred[x]])
    cyc, y = [], x
    while True:
        a = int(pred[y]); cyc.append(a); y = int(U[a])
        if y == x: break
        if len(cyc) > n: return True
    return list(reversed(cyc))

def mcr(n, U, V, W, O, tol=1e-4):
    U = np.asarray(U, dtype=np.int64); V = np.asarray(V, dtype=np.int64)
    W = np.asarray(W, dtype=np.float64); O = np.asarray(O, dtype=np.float64)
    hi = float(np.abs(W).sum()) + 1.0
    if _positive_cycle(n, U, V, W - hi * O):
        return float("inf"), _positive_cycle(n, U, V, W - hi * O, True)
    lo = 0.0
    if not _positive_cycle(n, U, V, W - lo * O):
        return 0.0, []
    while hi - lo > tol:
        mid = (lo + hi) / 2
        if _positive_cycle(n, U, V, W - mid * O): lo = mid
        else: hi = mid
    cyc = _positive_cycle(n, U, V, W - lo * O, True)
    if not isinstance(cyc, list):
        return hi, []
    ws, os_ = W[cyc].sum(), O[cyc].sum()
    lam = ws / os_ if os_ > 0 else float("inf")
    # exactness: no cycle beats the one read back
    assert not _positive_cycle(n, U, V, W - (lam + 1e-6) * O), "read-back cycle is not critical"
    return lam, cyc

def load(d):
    import os
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(d, "nodes.tsv"))]
    nh = rows[0]; nodes = [dict(zip(nh, r)) for r in rows[1:]]
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(d, "arcs.tsv"))]
    ah = rows[0]; arcs = [dict(zip(ah, r)) for r in rows[1:]]
    return nodes, arcs

def graph_mcr(d, extra=()):
    nodes, arcs = load(d)
    U = [int(a["u"]) for a in arcs] + [e[0] for e in extra]; V = [int(a["v"]) for a in arcs] + [e[1] for e in extra]
    W = [int(a["w_ps"]) for a in arcs] + [e[2] for e in extra]; O = [int(a["offset"]) for a in arcs] + [e[3] for e in extra]
    return mcr(len(nodes), U, V, W, O), nodes, arcs

if __name__ == "__main__":
    import sys
    for d in sys.argv[1:]:
        (lam, cyc), nodes, arcs = graph_mcr(d)
        print("%s\tnodes %d\tarcs %d\tmcr %.3f\tcycle arcs %d" % (d, len(nodes), len(arcs), lam, len(cyc)))
