#!/usr/bin/env python3
"""uhold_skew.py TREE CORNER_SDF [GUARD_LO GUARD_HI] -- formal A118 Q-DIV1: the one physical inequality the ack cut
still rests on, per divider uhold (one fractured LUT6_2: O5 = joined | ack, O6 = ack), on a routed corner SDF.

  margin = GUARD_LO * (d6 + L + d0) - GUARD_HI * d1
  d1 = the ack pin -> O5 arc, d6 = the same pin -> O6 arc, d0 = joined's pin -> O5 arc,
  L  = the shortest path, any arc, any storage node fired when reached, from O6 back to joined's pin on the O5 half
       (O6 -> the senders' controllers -> their requests -> bd_join -> joined).  bd_join falls only when EVERY sender
       has fallen, so the shortest path (through the fastest sender) is a lower bound on the real loop.
Lean: formal/lean/Formal/Signoff/DivIx.lean `race_of_shared_pin` (d1 <= d6 + L + d0 => the masked rise) and
`o5_holds`.  Read-only: imports TREE/cells/verify/tighten.py.  Untrusted."""
import heapq, math, os, re, sys, pathlib, json
tree, sdf = sys.argv[1], sys.argv[2]
glo, ghi = (float(sys.argv[3]), float(sys.argv[4])) if len(sys.argv) > 4 else (1.0, 1.0)
sys.path.insert(0, os.path.join(tree, "cells/verify"))
sys.argv = [sys.argv[0], sdf]
import tighten as T
edges, back, stops = T.routed_graph(pathlib.Path(sdf))
jp = pathlib.Path(sdf).with_name(pathlib.Path(sdf).stem + "_routed.json")
cells = list(json.load(open(jp))["modules"].values())[0]["cells"]
arc = {}
for s, l in edges.items():
    for d, w in l:
        arc[(s, d)] = min(w, arc.get((s, d), math.inf))
units = sorted({m.group(1) for c in cells for m in [re.match(r"^(.+)\.uhold\$LUT5$", c)] if m})
for u in units:
    c5, c6 = cells[u + ".uhold$LUT5"], cells[u + ".uhold$LUT6"]
    p5 = {v: k for k, v in c5["attributes"].items() if k.startswith("X_ORIG_PORT_A")}
    p6 = {v: k for k, v in c6["attributes"].items() if k.startswith("X_ORIG_PORT_A")}
    ack5, ack6, j5 = p5.get("I1", "")[len("X_ORIG_PORT_"):], p6.get("I1", "")[len("X_ORIG_PORT_"):], p5.get("I0", "")[len("X_ORIG_PORT_"):]
    n5, n6 = u + ".uhold$LUT5", u + ".uhold$LUT6"
    d1, d6, d0 = arc.get((n5 + "/" + ack5, n5 + "/O5")), arc.get((n6 + "/" + ack6, n6 + "/O6")), arc.get((n5 + "/" + j5, n5 + "/O5"))
    src, dst = n6 + "/O6", n5 + "/" + j5
    best, heap = {src: 0}, [(0, src)]
    while heap:
        t, p = heapq.heappop(heap)
        if t > best.get(p, math.inf) or p == dst:
            continue
        for d, w in edges.get(p, ()):
            if t + w < best.get(d, math.inf):
                best[d] = t + w
                heapq.heappush(heap, (t + w, d))
    L = best.get(dst)
    same = ack5 == ack6
    if None in (d1, d6, d0, L):
        print("%s: ack pin %s/%s joined %s: missing (d1 %s d6 %s d0 %s L %s)" % (u, ack5, ack6, j5, d1, d6, d0, L))
        continue
    m = glo * (d6 + L + d0) - ghi * d1
    print("%s: ack on %s (O5) / %s (O6)%s, joined on %s: d1 %d, d6 %d, d0 %d, loop %d -> margin %+d ps (guards %.3f / %.3f)"
          % (u, ack5, ack6, "" if same else " NOT ONE PIN", j5, d1, d6, d0, L, m, glo, ghi))
