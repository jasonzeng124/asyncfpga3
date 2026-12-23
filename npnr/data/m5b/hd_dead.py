# hd_dead.py RES SDF -- per hold_delta call: delta on the raw arcs, on the pruned arcs, and on the raw arcs with every
# false arc at 0 ps (and that path's false arcs): is there a false-arc shortcut to make?
import sys, heapq, io, contextlib
RES, SDF = sys.argv[1], sys.argv[2]
sys.argv = ["tighten.py", SDF]
sys.path.insert(0, RES + "/cells/verify")
import tighten as T
CAP = {}
op = T.prune_dead
def pd(edges, dead):
    CAP["dead"] = set(dead)
    return op(edges, dead)
T.prune_dead = pd
def dij(edges, ack, ram, wf):
    best, pred, heap = {ack: 0}, {ack: None}, [(0, ack)]
    while heap:
        t, p = heapq.heappop(heap)
        if t > best.get(p, t): continue
        if p.startswith(ram + "/") and T.RE_PAYLOAD.search(p):
            path = [p]
            while pred[path[-1]] is not None: path.append(pred[path[-1]])
            return t, path[::-1]
        if p.endswith("/CLKARDCLK"): continue
        for d, w in edges.get(p, ()):
            w = wf(p, d, w)
            if w is None: continue
            if d not in best or t + w < best[d]:
                best[d] = t + w; pred[d] = p; heapq.heappush(heap, (t + w, d))
    return None, []
oh = T.hold_delta
def hd(edges, ack, ram, limit=200000):
    D = CAP["dead"]
    r, _ = dij(edges, ack, ram, lambda u, v, w: w)
    p, _ = dij(edges, ack, ram, lambda u, v, w: None if (u, v) in D else w)
    z, path = dij(edges, ack, ram, lambda u, v, w: 0 if (u, v) in D else w)
    print("HD %s: raw %s pruned %s raw+dead0 %s; dead on that path: %s" % (ack, r, p, z,
          [(u, v) for u, v in zip(path, path[1:]) if (u, v) in D]), file=sys.stderr)
    return oh(edges, ack, ram, limit)
T.hold_delta = hd
with contextlib.redirect_stdout(io.StringIO()):
    try: T.main()
    except SystemExit: pass
