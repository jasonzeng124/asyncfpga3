#!/usr/bin/env python3
"""delta_rp.py TREE SDF... -- per uco line of each (all-MIN band) SDF: rule Ch's delta (tighten.hold_delta, TREE) on the
raw arc set (parse_sdf, no false-arc pruning: what formal's chold.py walks) and on tighten main's graph (false arcs cut),
and the false arcs on the raw shortest path."""
import os, pathlib, sys
tree = sys.argv[1]
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.argv = [sys.argv[0], sys.argv[2]] + sys.argv[2:]
import tighten as T                           # noqa: E402
import heapq                                  # noqa: E402


def path(edges, ack, ram):
    best, pred, h = {ack: 0}, {ack: None}, [(0, ack)]
    while h:
        t, u = heapq.heappop(h)
        if t > best[u]:
            continue
        if u.startswith(ram + "/") and T.RE_PAYLOAD.search(u):
            p = [u]
            while pred[p[-1]]:
                p.append(pred[p[-1]])
            return t, p[::-1]
        if u.endswith("/CLKARDCLK"):
            continue
        for v, w in edges.get(u, ()):
            if v not in best or t + w < best[v]:
                best[v], pred[v] = t + w, u
                heapq.heappush(h, (t + w, v))
    return None, []


for sdf in sys.argv[2:]:
    T.SDF = pathlib.Path(sdf)
    raw, _, _, _ = T.parse_sdf(T.SDF)
    pr, _, _, _ = T.parse_sdf(T.SDF)
    dead, _ = T.false_arcs(pr)
    T.prune_dead(pr, dead)
    dead = set(dead)
    ch = T.find_chains(raw)
    back = T.back_map(raw)
    print("==", sdf)
    for b in sorted(ch):
        if not b.endswith(".uco"):
            continue
        ack = T.chain_endpoints(raw, back, ch[b])[1]
        ram = b.rpartition(".")[0] + ".uram"
        r, rp = T.hold_delta(raw, ack, ram)
        q, qp = T.hold_delta(pr, ack, ram)
        _, pth = path(raw, ack, ram)
        fa = [(a, c) for a, c in zip(pth, pth[1:]) if (a, c) in dead]
        print("  %s: delta raw %s (%s), false arcs cut %s (%s), +%s ps%s" % (
            b.replace("bridge_i.udut.", ""), r, (rp or "-").rsplit("/", 1)[-1], q, (qp or "-").rsplit("/", 1)[-1],
            (q - r) if None not in (q, r) else "?",
            "; raw path's false arc(s): " + ", ".join("%s %s>%s" % (a.rsplit("/", 1)[0].replace("bridge_i.udut.", ""),
                                                      a.rsplit("/", 1)[1], c.rsplit("/", 1)[1]) for a, c in fa) if fa else ""))
