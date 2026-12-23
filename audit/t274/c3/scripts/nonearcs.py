#!/usr/bin/env python3
"""nonearcs.py ROUTE_DIR -- examples of live input pins with no outgoing IOPATH in xray.sdf (CARRY4 S/CIN, LUT A):
which outputs of the cell are connected (live), so: is the missing arc a dead end that matters."""
import json, re, sys, glob, collections
sys.path.insert(0, '/tmp/bot/t274/c3/scripts')
RE_IO = re.compile(r'\(IOPATH\s+(\S+)\s+(\S+)\s'); RE_INST = re.compile(r'\(INSTANCE\s+(\S*?)\)')
R = sys.argv[1]
rj = glob.glob(R + '/hw/*_routed.json')[0]; xs = R + '/r/xray.sdf'
top = json.load(open(rj))['modules']['top']
b2n = {}
for n, v in top['netnames'].items():
    if v['bits'] and isinstance(v['bits'][0], int): b2n.setdefault(v['bits'][0], n)
io = collections.defaultdict(set); inst = None
for line in open(xs):
    m = RE_INST.search(line)
    if m: inst = m.group(1).replace('\\', ''); continue
    m = RE_IO.search(line)
    if m and inst: io[inst].add((m.group(1), m.group(2)))
def live(c, p):
    b = c['connections'].get(p, [])
    if not b or not isinstance(b[0], int): return False
    n = b2n.get(b[0], '')
    return not n.startswith('$PACKER_') and bool(top['netnames'].get(n, {}).get('attributes', {}).get('ROUTING'))
cnt = collections.Counter(); ex = {}
for cn, c in top['cells'].items():
    t = c['type']
    if t not in ('CARRY4', 'SLICE_LUTX'): continue
    outs = [p for p, d in c['port_directions'].items() if d == 'output' and c['connections'].get(p)]
    lo = [p for p in outs if live(c, p)]
    for p, d in c['port_directions'].items():
        if d != 'input' or not live(c, p): continue
        if any(a == p for a, z in io.get(cn, ())): continue
        key = (t, re.sub(r'\d', '', p), c['attributes'].get('X_ORIG_TYPE', ''), 'live outs: ' + ','.join(sorted(lo)) if lo else 'no live out', 'conn outs: ' + ','.join(sorted(outs)))
        cnt[key] += 1; ex.setdefault(key, (cn, p, b2n.get(c['connections'][p][0]), c['attributes'].get('NEXTPNR_BEL'), sorted(io.get(cn, ()))[:6], c.get('parameters')))
for k, v in sorted(cnt.items(), key=lambda kv: -kv[1])[:30]:
    print(v, k); print('     e.g.', ex[k])
