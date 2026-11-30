#!/usr/bin/env python3
"""model_prs.py TEMPLATE NEXTPNR_SDF a b NODES DPATH_LOG DPATH_LOG_REF [NEXTPNR_SDF_REF] -- model_p.py's period of a
route with every delay line re-sized to its unit's data path, as the flow would: each arc into, inside or out of a
matched-delay line of unit U (bridge_i.udut.U...) is scaled by D_U / D_U,ref, D from DPATH's routed log
(NEXTPNR_ASYNC_DPATH_LOG=3) of this route and of a reference route of the same netlist (whose lines the template's sizes
are taken to fit).  With NEXTPNR_SDF_REF (the reference route's SDF), a line's arcs are first scaled to the reference
route's total for that line, so this route's own line-hop speed drops out (the flow would only use more or fewer
elements); lines of units without a data path keep the reference total.  A first-order
stand-in for the sizing loop: a fixed-size screen rewards faster line hops, which the flow takes back, and cannot see
longer or shorter data paths, which the flow passes on to the lines."""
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
def dlog(fn):
    d, on = {}, False
    for l in open(fn, errors='replace'):
        if 'async-dpath: (routed delays)' in l:
            on, d = True, {}
            continue
        if on:
            mm = re.search(r'async-dpath: (\S+): line crit ([\d.]+), (\d+) cone cells, (\d+) connections, D (\d+) ps', l)
            if mm:
                d[mm.group(1)] = int(mm.group(5))
            elif 'async-dpath:   ' not in l and d:
                on = False
    return d
CH = re.compile(r'^bridge_i\.udut\.([^.]+)\..*\.chain\.g\[(\d+)\]\.u$')
DA, DR = dlog(sys.argv[6]), dlog(sys.argv[7])
def line_unit(f):
    u, sink = int(f[1]), f[7]
    ms, mu = CH.match(sink), CH.match(drv.get(u, '') or '')
    return ms.group(1) if ms else (mu.group(1) if mu else None)
# the reference route's weight of every arc (same template, its SDF)
WREF = None
if len(sys.argv) > 8:
    nref = {}
    for l in open(sys.argv[8]):
        mm = pat.search(l)
        if mm:
            k = (mm.group(1).replace('\\', '').rsplit('/', 1)[0], mm.group(2).replace('\\', '').rsplit('/', 1)[0])
            nref[k] = max(nref.get(k, 0), int(mm.group(5)))
    bref = {}
    for (sc, dc), d in nref.items():
        bref.setdefault(dc, []).append((sc, d))
    WREF = []
    for f in arcs:
        u, cell, wire0, sink = int(f[1]), float(f[4]), float(f[5]), f[7]
        c = [d for s2, d in bref.get(sink, []) if (u not in drv or s2 == drv[u])]
        WREF.append(cell + (a_ * max(c) + b_ if c and u in drv else wire0))
tot_a, tot_r = {}, {}
for i, f in enumerate(arcs):
    un = line_unit(f)
    if un and WREF is not None:
        tot_a[un] = tot_a.get(un, 0) + A[i]['w']
        tot_r[un] = tot_r.get(un, 0) + WREF[i]
nsc = 0
for i, f in enumerate(arcs):
    un = line_unit(f)
    if not un:
        continue
    k = 1.0
    if WREF is not None and tot_a.get(un, 0) > 0:
        k *= tot_r[un] / tot_a[un]
    if un in DA and un in DR and DR[un] > 0:
        k *= DA[un] / DR[un]
    if k != 1.0:
        A[i]['w'] = int(round(A[i]['w'] * k))
        nsc += 1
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
print("re-sized model P %.0f ps (%d line arcs scaled; units %s)" % (lam, nsc, " ".join("%s %+.1f%%" % (k, 100.0 * (DA[k] / DR[k] - 1)) for k in sorted(DA) if k in DR and DR[k] > 0)))
print("model P %.0f ps (a=%.3f b=%.0f), arcs on template wire %d of %d%s" % (lam, a_, b_, miss, len(A), rf))
