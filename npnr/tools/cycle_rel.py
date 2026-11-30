#!/usr/bin/env python3
"""cycle_rel.py TEMPLATE ROUTED_JSON: each critical-cycle arc of a route (template with C lines) by its class, edge
(E lines), the placement relation of its driver and sink, its wire, and whether its route uses a direct
LOGIC_OUTS -> IMUX pip."""
import json, re, sys, os
from collections import defaultdict
sys.path.insert(0, os.path.expanduser("~/dev2/proj/afpga-npnr/repo/npnr/tools"))
import cycle_mix as cm
tp, rj = sys.argv[1], sys.argv[2]
P, cell, arcs, nets = cm.load(tp)
edge = {}
for l in open(tp):
    f = l.rstrip("\n").split("\t")
    if f[0] == "E":
        edge[int(f[1])] = f[2]
n = 1 + max(max(a[0], a[1]) for a in arcs)
lam = cm.mcr(n, arcs, P)
cyc = cm.pos_cycle(n, arcs, lam - 1.0)
j = json.load(open(rj))
m = [v for k, v in j['modules'].items()][0]
bel = {k: c.get('attributes', {}).get('NEXTPNR_BEL', '') for k, c in m['cells'].items()}
LB = re.compile(r'^SLICE_X(\d+)Y(\d+)/([A-D])([56])LUT$')
routing = {k: v.get('attributes', {}).get('ROUTING', '') for k, v in m['netnames'].items()}
def conn_direct(rt, sink_bel):
    """the route into sink_bel's LUT (any physical pin): does it enter through a direct LOGIC_OUTS -> IMUX pip with no
    other switch-tile pip?  ROUTING is wire;pip;strength triplets, the pip driving the wire"""
    f = rt.split(';')
    parent = {}
    for i in range(0, len(f) - 2, 3):
        w, pip = f[i], f[i + 1]
        if pip and '->' in pip:
            parent[w] = pip.split('->')[0]
    mb = LB.match(sink_bel)
    site = sink_bel.split('/')[0]
    best = None
    for k in range(1, 7):
        w = 'SITEWIRE/%s/%s%d' % (site, mb.group(3), k)
        if w not in parent:
            continue
        path, cur = [], w
        for _ in range(40):
            if cur not in parent:
                break
            path.append(parent[cur] + '->' + cur)
            cur = parent[cur]
        ints = [x for x in path if x.split('->')[0].startswith('INT_') and x.split('->')[1].startswith('INT_')]
        d = len(ints) == 1 and 'LOGIC_OUTS' in ints[0] and 'IMUX' in ints[0]
        best = d if best is None else (best or d)
    return bool(best)

tot = defaultdict(lambda: [0, 0])
for i in cyc:
    u, v, t, c, w, sink = arcs[i]
    k = cm.classify(cell, arcs[i])
    src = cell.get(u, '-')
    bs, bd = bel.get(src, ''), bel.get(sink, '')
    a, b = LB.match(bs), LB.match(bd)
    if a and b:
        xs, ys, xd, yd = int(a.group(1)), int(a.group(2)), int(b.group(1)), int(b.group(2))
        if (xs, ys) == (xd, yd): r = 'slice'
        elif xs // 2 == xd // 2 and ys == yd: r = 'clb'
        elif abs(xs // 2 - xd // 2) + abs(ys - yd) <= 1: r = 'adj'
        else: r = 'far'
    else:
        r = 'nonlut'
    rt = routing.get(nets.get(u, ''), '')
    direct = conn_direct(rt, bd) if b else False
    e = edge.get(v, '?')
    tot[(r, direct)][0] += 1; tot[(r, direct)][1] += w
    if os.environ.get('LIST'):
        print('%-5s %s %-6s direct %d wire %4d  %s %s -> %s %s' % (k, e, r, direct, w, src.replace('bridge_i.udut.', ''), bs, sink.replace('bridge_i.udut.', ''), bd))
print('P %.0f, cycle arcs %d' % (lam, len(cyc)))
for key in sorted(tot):
    print('  %-6s direct=%d  arcs %3d  wire %6d  mean %4.0f' % (key[0], key[1], tot[key][0], tot[key][1], tot[key][1] / tot[key][0]))
