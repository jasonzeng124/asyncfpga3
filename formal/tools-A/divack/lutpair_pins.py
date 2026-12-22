#!/usr/bin/env python3
"""For every LUT site holding a 5LUT and a 6LUT cell in a routed nextpnr-xilinx JSON: does each net shared by the
two halves enter on ONE physical pin (same A<k> in both cells)?  Prints counts and every exception."""
import json, re, sys, collections
j = json.load(open(sys.argv[1]))
m = j['modules']
mod = [m[k] for k in m if m[k].get('attributes', {}).get('top')] or list(m.values())
cells = mod[0]['cells']
nets = {}
for n, d in mod[0]['netnames'].items():
    for b in d['bits']:
        nets.setdefault(b, n)
site = collections.defaultdict(dict)
for name, c in cells.items():
    bel = c.get('attributes', {}).get('NEXTPNR_BEL', '')
    mm = re.match(r'^(SLICE_X\d+Y\d+)/([A-D])([56])LUT$', bel)
    if mm:
        site[(mm.group(1), mm.group(2))][mm.group(3)] = name
pairs = [(k, v) for k, v in site.items() if '5' in v and '6' in v]
bad = []; same_split = 0; shared_total = 0
for k, v in pairs:
    c5, c6 = cells[v['5']], cells[v['6']]
    def pinmap(c):
        r = {}
        for p, bits in c['connections'].items():
            if re.match(r'^A[1-6]$', p) and bits and isinstance(bits[0], int):
                r.setdefault(bits[0], set()).add(p)
        return r
    p5, p6 = pinmap(c5), pinmap(c6)
    for net in set(p5) & set(p6):
        if net in (0, 1): continue
        shared_total += 1
        if p5[net] != p6[net]:
            bad.append((k, v['5'], v['6'], nets.get(net, net), sorted(p5[net]), sorted(p6[net])))
    # also: same physical pin, different nets (would be a site conflict)
    for pin in ['A1', 'A2', 'A3', 'A4', 'A5']:
        b5 = c5['connections'].get(pin) or []; b6 = c6['connections'].get(pin) or []
        if b5 and b6 and b5[0] != b6[0] and not (isinstance(b5[0], str) or isinstance(b6[0], str)):
            bad.append((k, v['5'], v['6'], 'PIN %s carries two nets' % pin, nets.get(b5[0]), nets.get(b6[0])))
print('sites with 5LUT+6LUT:', len(pairs), ' shared nets:', shared_total, ' exceptions:', len(bad))
for b in bad[:40]:
    print('  ', b)
for name in cells:
    if 'uhold' in name:
        c = cells[name]
        print(name, c['attributes'].get('NEXTPNR_BEL'), {p: nets.get(b[0], b[0]) for p, b in c['connections'].items() if b},
              {a: x for a, x in c['attributes'].items() if a.startswith('X_ORIG_PORT')})
