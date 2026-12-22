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


RX_C = re.compile(r"^(?P<c>.*\.ctl\.u\.u)\$LUT(?P<h>[56])$")   # a bd_c2n_split C-element's two halves


def parse(p, ci):
    """arcs[a][b] = (kind, rise, fall) at corner index ci.  Names as the rules use them (tighten.py's documented
    convention, re-implemented here): '<C>$LUT6/p' -> '<C>/p'; the O5 half's output '<C>$LUT5/O5' -> '<C>/O6' with
    its lag (max over shared inputs of IOPATH5 - IOPATH6) added to each of its INTERCONNECTs; the O5 half's own
    inputs and IOPATHs dropped."""
    arcs = defaultdict(dict)
    inst = half = None
    io = defaultdict(dict)
    held = []
    rx_i = re.compile(r"^\s*\(INSTANCE\s*(.*?)\)\s*$")
    rx_ic = re.compile(r"^\s*\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\(([^)]*)\)\s+\(([^)]*)\)")
    rx_io = re.compile(r"^\s*\(IOPATH\s+(\S+)\s+(\S+)\s+\(([^)]*)\)\s+\(([^)]*)\)")
    un = lambda s: s.replace("\\", "")
    val = lambda t: int(float(t.split(":")[ci])) if t else 0

    def split(i):
        m = RX_C.match(i)
        return (m.group("c"), m.group("h")) if m else (i, None)

    def put(a, b, k, r, f):
        old = arcs[a].get(b)
        if old is None or r < old[1]:
            arcs[a][b] = (k, r, f)
    for l in open(p):
        m = rx_i.match(l)
        if m:
            inst, half = split(un(m.group(1).strip()))
            continue
        m = rx_io.match(l)
        if m and inst is not None:
            a, z, r, f = un(m.group(1)), un(m.group(2)), val(m.group(3)), val(m.group(4))
            if half:
                io[(inst, half)][a] = max(r, io[(inst, half)].get(a, 0))
                if half == "5":
                    continue
            put(inst + "/" + a, inst + "/" + z, "IO", r, f)
            continue
        m = rx_ic.match(l)
        if m:
            a, b, r, f = un(m.group(1)), un(m.group(2)), val(m.group(3)), val(m.group(4))
            ia, pa = a.rpartition("/")[0], a.rpartition("/")[2]
            ib, pb = b.rpartition("/")[0], b.rpartition("/")[2]
            ba, ha = split(ia)
            bb, hb = split(ib)
            if hb == "5":
                continue                     # an input of the O5 half: not a pin of the rules' C-element
            b2 = bb + "/" + pb
            if ha == "5":
                if pa == "O5":
                    held.append((ba, b2, r, f))
                continue
            a2 = ba + "/" + pa
            put(a2, b2, "IC", r, f)
    for base, b, r, f in held:
        lag = max([io[(base, "5")][x] - io[(base, "6")][x] for x in io[(base, "5")] if x in io[(base, "6")]] + [0])
        put(base + "/O6", b, "IC5+%d" % lag, r + lag, f + lag)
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


RX_CH = re.compile(r"^(?P<b>.+\.chain\.g\[)(?P<i>\d+)(?P<t>\]\.u)/")


def prune_ff(arcs):
    """The rising request's arc set: drop every arc into a delay-chain element g[k] (k >= 1) that does not come from
    g[k-1] (each element is AND(previous stage, side input), INIT 1000: the side input only speeds the FALLING edge)."""
    out = defaultdict(dict)
    for a, bs in arcs.items():
        for b, x in bs.items():
            m = RX_CH.match(b)
            if m and int(m.group("i")) >= 1 and x[0].startswith("IC"):
                prev = "%s%d%s/" % (m.group("b"), int(m.group("i")) - 1, m.group("t"))
                if not a.startswith(prev):
                    continue
            out[a][b] = x
    return out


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
    pruned = prune_ff(arcs)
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
            print("  independent Dijkstra without the chains' fast-fall side arcs (the rising request's arc set): %s ps" %
                  dijkstra(pruned, pr[0][1], r["rp"]))


if __name__ == "__main__":
    main()
