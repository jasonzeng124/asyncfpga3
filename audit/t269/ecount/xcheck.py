#!/usr/bin/env python3
"""T269 ecount: cross-check of rule-E rows by summing the SDF arcs along the two legs myself.

usage: xcheck.py XRAY_SDF DUMP_JSONL CORNER_INDEX [RP ...]
XRAY_SDF: the route's prjxray SDF (xray_delay.py, triples FAST_MIN:SLOW_MIN:SLOW_MAX); CORNER_INDEX 0 = FAST_MIN.
DUMP_JSONL: the request / select walks skew.py itself recorded for the row (path_to() of its own predecessor pointers;
written by an instrumented COPY of skew.py, catree_x, env XC_DUMP / XC_PINS -- the only change: a dump line).
For each leg: every consecutive pin pair must be ONE arc of the SDF (an INTERCONNECT, or an IOPATH of one instance);
the leg's arrival is the sum of those arcs at the corner (rise and fall both printed; FAST_MIN has rise = fall).
Also an independent Dijkstra over every arc of the SDF from the launch to the request pin: the shortest physical path
(a lower bound for skew.py's earliest request arrival, which uses the lap-cut / fast-fall-pruned arc set).
"""
import heapq, json, re, sys
from collections import defaultdict


def parse(p, ci):
    arcs = defaultdict(dict)   # a -> {b: (rise, fall)}
    inst = None
    rx_i = re.compile(r"^\s*\(INSTANCE\s*(.*?)\)\s*$")
    rx_ic = re.compile(r"^\s*\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(([^)]*)\)\s+\(([^)]*)\)")
    rx_io = re.compile(r"^\s*\(IOPATH\s+(\S+)\s+(\S+)\s+\(([^)]*)\)\s+\(([^)]*)\)")
    un = lambda s: s.replace("\\", "")
    val = lambda t: int(float(t.split(":")[ci])) if t else 0
    for l in open(p):
        m = rx_i.match(l)
        if m:
            inst = un(m.group(1).strip())
            continue
        m = rx_ic.match(l)
        if m:
            a, b = un(m.group(1)), un(m.group(2))
            arcs[a][b] = ("IC", val(m.group(3)), val(m.group(4)))
            continue
        m = rx_io.match(l)
        if m and inst is not None:
            a, b = inst + "/" + un(m.group(1)), inst + "/" + un(m.group(2))
            old = arcs[a].get(b)
            r, f = val(m.group(3)), val(m.group(4))
            if old is None or r < old[1]:
                arcs[a][b] = ("IO", r, f)
    return arcs


def leg(arcs, path):
    tot_r = tot_f = 0
    hops = []
    for (la, a), (lb, b) in zip(path, path[1:]):
        x = arcs.get(a, {}).get(b)
        if x is None:
            hops.append("%s -> %s : NO ARC" % (a, b))
            return None, None, hops
        tot_r += x[1]
        tot_f += x[2]
        hops.append("%-2s %5d %5d  %s -> %s" % (x[0], x[1], x[2], a, b))
    return tot_r, tot_f, hops


def dijkstra(arcs, src, dst):
    d = {src: 0}
    pq = [(0, src)]
    while pq:
        t, u = heapq.heappop(pq)
        if u == dst:
            return t
        if t > d.get(u, 1 << 60):
            continue
        for v, x in arcs.get(u, {}).items():
            w = min(x[1], x[2])
            if t + w < d.get(v, 1 << 60):
                d[v] = t + w
                heapq.heappush(pq, (t + w, v))
    return None


def main():
    sdf, dump, ci = sys.argv[1], sys.argv[2], int(sys.argv[3])
    want = set(sys.argv[4:])
    arcs = parse(sdf, ci)
    seen = set()
    for l in open(dump):
        r = json.loads(l)
        if want and r["rp"] not in want:
            continue
        pr = [tuple(x) for x in r["pr"]] if r["pr"] else None
        ps = [tuple(x) for x in r["ps"]] if r["ps"] else None
        key = (r["rp"], r["sp"], pr[0][1] if pr else None)
        if key in seen:
            continue
        seen.add(key)
        print("== row: req %s  sel %s  launch %s" % (r["rp"], r["sp"], pr[0][1] if pr else "?"))
        for nm, p in (("request (earliest)", pr), ("select (latest)", ps)):
            if not p:
                print("  %s: no path recorded" % nm)
                continue
            tr, tf, hops = leg(arcs, p)
            print("  %s: %d hops, sum rise %s fall %s ps, storage levels %s" % (nm, len(p) - 1, tr, tf,
                                                                              sorted({x[0] for x in p})))
            for h in hops:
                print("     " + h)
        n = 0
        for a, b in zip(pr or [], ps or []):
            if a != b:
                break
            n += 1
        print("  shared prefix: %d pin(s), last %s" % (n, (pr[n - 1][1] if n else "-")))
        if pr:
            print("  independent Dijkstra (all arcs, min(rise, fall)) launch -> req pin: %s ps" %
                  dijkstra(arcs, pr[0][1], r["rp"]))


if __name__ == "__main__":
    main()
