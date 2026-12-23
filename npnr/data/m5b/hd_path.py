# hd_path.py RES SDF -- run tighten.py (RES's) on SDF; for each hold_delta call print the shortest raw path and its false arcs
import sys, heapq, io, contextlib
RES, SDF = sys.argv[1], sys.argv[2]
sys.argv = ["tighten.py", SDF]
sys.path.insert(0, RES + "/cells/verify")
import tighten as T
CAP = {}
op = T.prune_dead
def pd(edges, dead):
    CAP["dead"] = dead
    return op(edges, dead)
T.prune_dead = pd
oh = T.hold_delta
def hd(edges, ack, ram, limit=200000):
    best, pred, heap = {ack: 0}, {ack: None}, [(0, ack)]
    while heap:
        t, p = heapq.heappop(heap)
        if t > best.get(p, t): continue
        if p.startswith(ram + "/") and T.RE_PAYLOAD.search(p):
            path = [p]
            while pred[path[-1]] is not None: path.append(pred[path[-1]])
            path.reverse()
            dead = CAP.get("dead")
            print("HD ack %s ram %s delta %s pin %s" % (ack, ram, t, p), file=sys.stderr)
            for u, v in zip(path, path[1:]):
                w = [d for x, d in edges.get(u, ()) if x == v]
                isd = dead is not None and ((u, v) in dead if not isinstance(dead, dict) else v in dead.get(u, ()))
                print("HD   %s -> %s  %s%s" % (u, v, w, "  DEAD" if isd else ""), file=sys.stderr)
            break
        if p.endswith("/CLKARDCLK"): continue
        for d, w in edges.get(p, ()):
            if d not in best or t + w < best[d]:
                best[d] = t + w; pred[d] = p; heapq.heappush(heap, (t + w, d))
    return oh(edges, ack, ram, limit)
T.hold_delta = hd
with contextlib.redirect_stdout(io.StringIO()):
    try:
        T.main()
    except SystemExit:
        pass
print("dead type %s n %d sample %s" % (type(CAP.get("dead")).__name__, len(CAP.get("dead") or ()), list(CAP.get("dead") or ())[:2]), file=sys.stderr)
