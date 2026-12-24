#!/usr/bin/env python3
"""fdiag.py TREE XRAY_SDF ROUTED_JSON CORNER WORKDIR [--paths] [--only BASE] -- rule F rows of one route at one sign-off
corner (signoff_audit.install_twin: shortest walks on MIN arcs, longest on MAX), t_back two ways on the SAME graph:
HEAD (shortest_to, polarity-blind) and PATCHED (shortest_to_pol, needs TREE's patched tighten.py).  One TSV row per F
line: corner base links t_flush t_exit t_back_head t_back_pol margin_head margin_pol taps_crossed(head path)."""
import sys, os, pathlib, heapq, json
tree, xsdf, rjson, corner, wd = sys.argv[1:6]
paths = "--paths" in sys.argv
only = sys.argv[sys.argv.index("--only") + 1] if "--only" in sys.argv else None
tree = pathlib.Path(tree).resolve(); wd = pathlib.Path(wd); wd.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, str(tree / "research/tools")); sys.path.insert(0, str(tree / "cells/verify"))
import signoff_audit as SA
lo, hi = SA.CORNERS[corner]
mn, mx = wd / f"{corner}_min.sdf", wd / f"{corner}_max.sdf"
if not mx.exists():
    SA.write_corner(xsdf, mn, lo, lo); SA.write_corner(xsdf, mx, hi, hi)
j = wd / f"{corner}_max_routed.json"
if not j.exists():
    os.symlink(os.path.abspath(rjson), j)
sys.argv = [sys.argv[0], str(mx)]
os.environ.pop("CA_FAST", None)
import skew
import tighten as T
import corner_audit as CA
SA.install_twin(T, skew, CA, str(mn), str(mx), False)
T.req_guard = lambda p, t: 0 + T.SLACK          # the sign-off: guards 0 (corner_audit worker, a_frac = a_min = 0)
edges, _, _, _ = T.parse_sdf(mx)
dead, jp = T.false_arcs(edges)
T.prune_dead(edges, dead)
back = T.back_map(edges)
stops = T.storage_nodes(edges)
timing = T.Timing(edges, stops)
chains = T.find_chains(edges)
unate = T.arc_unateness() if hasattr(T, "arc_unateness") else {}
has_pol = hasattr(T, "shortest_to_pol")
rec = {}
o_pol = getattr(T, "shortest_to_pol", None)
def head_walk(edges_, back_, tail, sr, src, tr, unate_, limit=400000, sides=None):
    t = T.shortest_to(edges_, tail, src)
    rec[(tail, src)] = rec.get((tail, src), {}); rec[(tail, src)]["head"] = t
    return t
def pol_walk(edges_, back_, tail, sr, src, tr, unate_, limit=400000, sides=None):
    t = o_pol(edges_, back_, tail, sr, src, tr, unate_, limit, sides)
    rec[(tail, src)] = rec.get((tail, src), {}); rec[(tail, src)]["pol"] = t
    return t
T.shortest_to_pol = head_walk
rows_h = T.audit_fastfall(edges, back, chains, timing, unate) if has_pol else T.audit_fastfall(edges, back, chains, timing)
rows_p = None
if has_pol:
    T.shortest_to_pol = pol_walk
    rows_p = T.audit_fastfall(edges, back, chains, timing, unate)
fr = T.fastrise_side_arcs(edges); ff = T.fastfall_side_arcs(edges)
def blind_path(start, target):
    best, prev, heap = {start: 0}, {}, [(0, start)]
    while heap:
        t, p = heapq.heappop(heap)
        if p == target: break
        if t > best.get(p, t): continue
        for d, w in edges.get(p, ()):
            v = t + T.arc_later(p, d, w)
            if d not in best or v < best[d]:
                best[d] = v; prev[d] = p; heapq.heappush(heap, (v, d))
    if target not in best: return None, []
    path = [target]
    while path[-1] != start: path.append(prev[path[-1]])
    return best[target], path[::-1]
print("#corner\tbase\tlinks\tt_flush\tt_reuse_head\tt_reuse_pol\tmargin_head\tmargin_pol\ttaps_on_head_path\tunate_arcs=%d" % len(unate))
for i, rh in enumerate(rows_h):
    base = rh[0]
    if only and base != only: continue
    rp = rows_p[i] if rows_p else rh
    taps = "-"
    if rh[-1] is not None and (paths or only):
        links = chains.get(base, []); head, tail = T.chain_endpoints(edges, back, links)
        side = [s for s, d in ff if T.RE_LINK.match(T.pin_split(d)[0]).group("base") == base]
        src = side[0]
        t, path = blind_path(tail, src)
        crossed = sorted({T.RE_LINK.match(T.pin_split(b)[0]).group("base") + ("(FR)" if (a, b) in fr else "(FF)")
                          for a, b in zip(path, path[1:]) if (a, b) in fr or (a, b) in ff})
        taps = ",".join(crossed) or "none"
        if only:
            print("# head path", t, len(path), "pins")
            for p in path: print("#   ", p)
    f = lambda x: "NA" if x is None else str(int(x))
    print("\t".join([corner, base, str(rh[1]), f(rh[2]) if rh[-1] is not None else str(rh[2]).replace(" ", "_"),
                     f(rh[3]), f(rp[3]), f(rh[5]), f(rp[5]), taps]))
