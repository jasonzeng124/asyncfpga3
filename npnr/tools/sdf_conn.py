#!/usr/bin/env python3
"""sdf_conn.py ROUTED_JSON XRAY_SDF [OUT.tsv]: every slice -> LUT-pin connection of a route with its placement relation and
the judge's wire (xray.sdf INTERCONNECT, min / max: the flow column is min + band x (max - min)), whether its route
enters through a direct LOGIC_OUTS -> IMUX pip, the physical pin, the net's fanout."""
import json, re, sys
from collections import defaultdict
rj, sdf = sys.argv[1], sys.argv[2]
out = open(sys.argv[3], 'w') if len(sys.argv) > 3 else sys.stdout
j = json.load(open(rj)); m = list(j['modules'].values())[0]
bel = {k: c.get('attributes', {}).get('NEXTPNR_BEL', '') for k, c in m['cells'].items()}
ctype = {k: c.get('type', '') for k, c in m['cells'].items()}
LB = re.compile(r'^SLICE_X(\d+)Y(\d+)/(\w+)$')
# net of each driver cell output and its fanout, from the json's netnames / cell connections
drv_of_bit, users_of_bit = {}, defaultdict(int)
for k, c in m['cells'].items():
    for p, d in c.get('port_directions', {}).items():
        for b in c['connections'].get(p, []):
            if not isinstance(b, int):
                continue
            if d == 'output':
                drv_of_bit[b] = (k, p)
            else:
                users_of_bit[b] += 1
net_of_bit = {}
for n, v in m['netnames'].items():
    for b in v['bits']:
        if isinstance(b, int) and (b not in net_of_bit or len(n) < len(net_of_bit[b])):
            net_of_bit[b] = n
routing = {k: v.get('attributes', {}).get('ROUTING', '') for k, v in m['netnames'].items()}
bit_of_out = {}
for b, (k, p) in drv_of_bit.items():
    bit_of_out[(k, p)] = b
parent_cache = {}
def parents(net):
    if net in parent_cache:
        return parent_cache[net]
    f = routing.get(net, '').split(';')
    par = {}
    for i in range(0, len(f) - 2, 3):
        w, pip = f[i], f[i + 1]
        if pip and '->' in pip:
            par[w] = pip.split('->')[0]
    parent_cache[net] = par
    return par
def direct(net, site, letter, phys):
    """the route of `net` into physical pin <letter><phys> of the LUT site: 1 if it enters through one direct
    LOGIC_OUTS -> IMUX pip and no other switch pip, 0 if not, -1 if the route has no such pin.  The route's site wire
    is the LOGICAL pin (SITEWIRE/<site>/<letter><k>); its parent is the CLB tile wire of the PHYSICAL pin (..._<letter><p>)"""
    par = parents(net)
    for k in range(1, 7):
        w = 'SITEWIRE/%s/%s%d' % (site, letter, k)
        if w not in par:
            continue
        tw = par[w]
        mm = re.search(r'_([A-D])([1-6])$', tw)
        if not mm or mm.group(1) != letter or int(mm.group(2)) != phys:
            continue
        path, cur = [], w
        for _ in range(60):
            if cur not in par:
                break
            path.append((par[cur], cur))
            cur = par[cur]
        ints = [x for x in path if x[0].startswith('INT_') and x[1].startswith('INT_')]
        return 1 if (len(ints) == 1 and 'LOGIC_OUTS' in ints[0][0] and 'IMUX' in ints[0][1]) else 0
    return -1
pat = re.compile(r'\(INTERCONNECT (\S+) (\S+) \((\d+):(\d+):(\d+)\)')
def unesc(s):
    return s.replace('\\', '')
print('drv\tdport\tsink\tsport\tdx\tdy\trel\tdirect\tfanout\tmin\tmax\tsink_type', file=out)
n = 0
for l in open(sdf):
    mm = pat.search(l)
    if not mm:
        continue
    src, dst = unesc(mm.group(1)), unesc(mm.group(2))
    sc, sp = src.rsplit('/', 1)
    dc, dp = dst.rsplit('/', 1)
    bs, bd = bel.get(sc, ''), bel.get(dc, '')
    a, b = LB.match(bs), LB.match(bd)
    if not a or not b:
        continue
    xs, ys, xd, yd = int(a.group(1)), int(a.group(2)), int(b.group(1)), int(b.group(2))
    if (xs, ys) == (xd, yd): r = 'slice'
    elif xs // 2 == xd // 2 and ys == yd: r = 'clb'
    else: r = 'other'
    bit = bit_of_out.get((sc, sp))
    net = net_of_bit.get(bit, '') if bit is not None else ''
    fan = users_of_bit.get(bit, 0) if bit is not None else 0
    site = bd.split('/')[0]
    lt = b.group(3)
    dr = -1
    if ctype.get(dc, '') in ('SLICE_LUTX',) and re.match(r'^A[1-6]$', dp):
        dr = direct(net, site, lt[0], int(dp[1])) if net else -1
    print('%s\t%s\t%s\t%s\t%d\t%d\t%s\t%d\t%d\t%s\t%s\t%s' % (sc, sp, dc, dp, abs(xs // 2 - xd // 2), abs(ys - yd), r, dr, fan,
          mm.group(3), mm.group(5), ctype.get(dc, '')), file=out)
    n += 1
print('sdf_conn: %d slice connections' % n, file=sys.stderr)
