import json, sys
j, line = sys.argv[1], sys.argv[2]
d = json.load(open(j)); mods = d['modules']; m = mods[max(mods, key=lambda k: len(mods[k]['cells']))]
cells = m['cells']; drv = {}
for cn, c in cells.items():
    for p, bits in c['connections'].items():
        if c.get('port_directions', {}).get(p) == 'output':
            for b in bits:
                if isinstance(b, int): drv[b] = cn
link = line.rsplit('.uack', 1)[0]
# the line's input = the net driving g[0]; its driver = the link's C node; list the C node's live input drivers
g0 = [cn for cn in cells if cn.startswith(line + '.chain.g[0]')]
src = drv.get(cells[g0[0]]['connections'].get('A6', cells[g0[0]]['connections'].get(list(cells[g0[0]]['connections'])[0]))[0]) if g0 else None
out = []
if src:
    for p, bits in cells[src]['connections'].items():
        if cells[src]['port_directions'].get(p) == 'input' and bits and isinstance(bits[0], int):
            dc = drv.get(bits[0], '?')
            out.append('%s<-%s(%s)' % (p, dc.replace('bridge_i.udut.', '')[-48:], cells.get(dc, {}).get('type', '?')))
print(line.replace('bridge_i.udut.', ''), 'src', (src or '?').replace('bridge_i.udut.', ''), ' '.join(out))
