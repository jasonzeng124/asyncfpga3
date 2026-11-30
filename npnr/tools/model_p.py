#!/usr/bin/env python3
"""model_p.py TEMPLATE NEXTPNR_SDF [a b] -- the cycle-time model's period for a route: the template's graph with every
arc's wire taken from nextpnr's routed SDF (max over the connection's pins) mapped to the judge's units as
judge = a * nextpnr + b (default a=0.645 b=128: fitted on binary_search s1's graph arcs, both bands).
Arcs whose connection is not in the SDF keep the template's wire."""
import re, sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../research/tools/eventgraph"))
import maxplus  # noqa
pat = re.compile(r"\(INTERCONNECT (\S+) (\S+) \((\d+):(\d+):(\d+)\)")
tmpl, sdf = sys.argv[1], sys.argv[2]
a_, b_ = (float(sys.argv[3]), float(sys.argv[4])) if len(sys.argv) > 4 else (0.645, 128.0)
npr = {}
for l in open(sdf):
    mm = pat.search(l)
    if mm:
        src = mm.group(1).replace('\\', ''); dst = mm.group(2).replace('\\', '')
        k = (src.rsplit('/', 1)[0], dst.rsplit('/', 1)[0])
        npr[k] = max(npr.get(k, 0), int(mm.group(5)))
names = []; arcs = []; drv = {}
for l in open(tmpl):
    f = l.rstrip('\n').split('\t')
    if f[0] == 'N':
        names.append(f[2:])
    elif f[0] == 'C':
        drv[int(f[1])] = f[2]
    elif f[0] == 'A':
        arcs.append(f)
# a node's net driver: the cell feeding the template's sinks from that net -- take it from the SDF by sink cell and the
# source cell that appears for the same net in the template's other arcs is unknown; use the routed json-free route:
# every SDF source whose connection ends at the sink cell, max delay (a sink cell has one driver per pin; the net is the
# arc's u net, so among the sink's sources pick the one whose name the net's driver carries -- approximated by max).
by_sink = {}
for (sc, dc), d in npr.items():
    by_sink.setdefault(dc, []).append((sc, d))
edge = {}
if len(sys.argv) > 5:
    import csv
    for n in csv.DictReader(open(sys.argv[5]), delimiter='\t'):
        edge[int(n['id'])] = n.get('edge', '?')
        if int(n['id']) not in drv:
            drv[int(n['id'])] = n['cell']
A = []; miss = 0
for f in arcs:
    u, v, o, cell, wire0, band, sink = int(f[1]), int(f[2]), int(f[3]), float(f[4]), float(f[5]), float(f[6]), f[7]
    c = [d for s, d in by_sink.get(sink, []) if (u not in drv or s == drv[u])]
    if c and u in drv:
        w = a_ * max(c) + b_
    else:
        w = wire0; miss += 1
    A.append(dict(u=u, v=v, w=int(round(cell + w)), o=o))
lam, cyc = maxplus.mcr(len(names), A)
rf = ""
if edge and cyc:
    # the critical cycle's weight by the edge each arc makes (R / F): a falling edge is never what a line is sized
    # against, so the F share is what a faster route keeps after the flow re-sizes its lines
    try:
        tot = {}
        for e in cyc:
            a = A[e] if isinstance(e, int) else e
            k = edge.get(a["v"], "?")
            tot[k] = tot.get(k, 0) + a["w"]
        W = sum(tot.values())
        rf = ", cycle " + " ".join("%s %d" % (k, tot[k]) for k in sorted(tot)) + " (F %.1f %%)" % (100.0 * tot.get("F", 0) / max(W, 1))
    except Exception as ex:  # noqa
        rf = ", cycle split n/a (%s)" % ex
print("model P %.0f ps (a=%.3f b=%.0f), arcs on template wire %d of %d%s" % (lam, a_, b_, miss, len(A), rf))
