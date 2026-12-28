#!/usr/bin/env python3
"""cone.py ROUTED_JSON CELLNAME PIN [DEPTH]: print the combinational fan-in cone of a cell pin, back to flops."""
import json, sys
j = json.load(open(sys.argv[1])); m = list(j['modules'].values())[0]
cells, nets = m['cells'], m['netnames']
b2n = {}
for n, v in nets.items():
    for b in v['bits']:
        if isinstance(b, int):
            o = b2n.get(b)
            if o is None or (o.startswith('$') and not n.startswith('$')) or (o.startswith('$') == n.startswith('$') and len(n) < len(o)):
                b2n[b] = n
drv = {}
for cn, c in cells.items():
    for p, d in c.get('port_directions', {}).items():
        if d == 'output':
            for b in c['connections'].get(p, []):
                if isinstance(b, int): drv[b] = (cn, p)
def show(b, ind, depth, seen):
    if b not in drv: print(ind + '%s <- (no driver / const)' % b2n.get(b, b)); return
    cn, p = drv[b]; c = cells[cn]; t = c['type']
    attrs = c.get('attributes', {}); par = c.get('parameters', {})
    tag = '%s.%s [%s %s]' % (cn, p, t, attrs.get('X_ORIG_TYPE', ''))
    if t in ('SLICE_FFX',) or depth == 0 or cn in seen:
        print(ind + '%s <- %s%s' % (b2n.get(b, b), tag, ' (seen)' if cn in seen else '')); return
    seen.add(cn)
    init = par.get('INIT', '')
    print(ind + '%s <- %s INIT=%s' % (b2n.get(b, b), tag, init[-16:] if isinstance(init, str) else init))
    for ip, d in c.get('port_directions', {}).items():
        if d == 'input':
            for bb in c['connections'].get(ip, []):
                if isinstance(bb, int):
                    print(ind + '  .%s:' % ip); show(bb, ind + '    ', depth - 1, seen)
cn = sys.argv[2]; pin = sys.argv[3]; depth = int(sys.argv[4]) if len(sys.argv) > 4 else 6
for b in cells[cn]['connections'][pin]:
    show(b, '', depth, set())
