#!/usr/bin/env python3
"""coverage.py ROUTED_JSON DI_SDF [ROUTE_LABEL] -- auditor helper c3 (T274). For every live CARRY4 DI<i> pin in the
kernel (bridge_i.udut.), driven by a LUT O5 (L5): for every input pin A_k with an arc A_k -> O5 and every connected output
Z, the DI path from that pin, IO(L5 A_k->O5) + IC(L5/O5 -> C/DI_i) + DI_i->Z, against its S twin through the SAME
physical LUT pin (LUT6_2 shares A1-A5): IO(L6 A_k->O6) + IC(L6/O6 -> C/S_i) + S_i->Z, L6 = the driver of S_i, plus the
difference of the two INTERCONNECTs into A_k. excess = DI - twin, per corner column (FAST_MIN, SLOW_MIN, SLOW_MAX,
FAST_MAX). excess > 0: the walk (no DI arc) under-reads a MAX leg through this pin by up to excess; excess < 0: a MIN
leg's walk over-reads by up to -excess. 'no twin': L6 has no arc from A_k (or S_i is not a LUT O6)."""
import json, re, sys, collections
rj, sdf = sys.argv[1:3]; lab = sys.argv[3] if len(sys.argv) > 3 else ''
def unesc(s): return re.sub(r'\\(.)', r'\1', s)
RE_INST = re.compile(r'\(INSTANCE\s+(\S*?)\)')
RE_A = re.compile(r'\((IOPATH|INTERCONNECT)\s+(\S+)\s+(\S+)\s+\((-?\d+):(-?\d+):(-?\d+)\)[^/]*(?:/\* FAST_MAX (-?\d+) \*/)?')
io = {}; ic = {}; inst = None
for line in open(sdf):
    m = RE_INST.search(line)
    if m: inst = unesc(m.group(1)); continue
    m = RE_A.search(line)
    if not m: continue
    k, a, z = m.group(1), unesc(m.group(2)), unesc(m.group(3))
    v = tuple(int(m.group(i)) for i in (4, 5, 6)); fm = int(m.group(7)) if m.group(7) else v[2]
    v = (v[0], v[1], v[2], fm)
    if k == 'IOPATH': io[(inst, a, z)] = v
    else: ic[(a, z)] = v
top = json.load(open(rj))['modules']['top']; cells = top['cells']
b2n = {}; drv = {}; sinks = collections.defaultdict(list)
for n, v in top['netnames'].items():
    if v['bits'] and isinstance(v['bits'][0], int): b2n.setdefault(v['bits'][0], n)
for cn, c in cells.items():
    for p, d in c.get('port_directions', {}).items():
        for b in c['connections'].get(p, []):
            if not isinstance(b, int): continue
            if d == 'output': drv[b] = (cn, p)
            else: sinks[b].append((cn, p))
def live(b):
    n = b2n.get(b, ''); return isinstance(b, int) and not n.startswith('$PACKER_') and bool(top['netnames'].get(n, {}).get('attributes', {}).get('ROUTING'))
COLS = ('FAST_MIN', 'SLOW_MIN', 'SLOW_MAX', 'FAST_MAX')
st = collections.Counter(); worst = [None] * 4; best = [None] * 4; rows = []
for cn, c in cells.items():
    if c['type'] != 'CARRY4' or not cn.startswith('bridge_i.udut.'): continue
    conn = c['connections']
    for i in range(4):
        b = (conn.get('DI%d' % i) or [None])[0]
        if not live(b): continue
        L5, p5 = drv.get(b, (None, None))
        if L5 is None or cells[L5]['type'] != 'SLICE_LUTX' or p5 != 'O5': st['di_driver_not_lut_o5'] += 1; continue
        sb = (conn.get('S%d' % i) or [None])[0]
        L6, p6 = drv.get(sb, (None, None)) if isinstance(sb, int) else (None, None)
        ins5 = [(a, z) for (x, a, z) in io if x == L5]
        for (a, _) in ins5:
            ab = (cells[L5]['connections'].get(a) or [None])[0]
            src = drv.get(ab)
            for z in ['CO%d' % j for j in range(i, 4)] + ['O%d' % j for j in range(i + 1, 4)]:
                zb = (conn.get(z) or [None])[0]
                if zb is None or not live(zb): continue
                dz = io.get((cn, 'DI%d' % i, z))
                if dz is None: st['no_di_arc_in_sdf'] += 1; continue
                di = [io[(L5, a, 'O5')][k] + ic.get((L5 + '/O5', cn + '/DI%d' % i), (0, 0, 0, 0))[k] + dz[k] for k in range(4)]
                if L6 is None or p6 != 'O6' or cells[L6]['type'] != 'SLICE_LUTX' or (L6, a, 'O6') not in io or (cells[L6]['connections'].get(a) or [None])[0] != ab:
                    st['no_twin'] += 1
                    rows.append((lab, cn, 'DI%d' % i, z, a, L5, 'NO-TWIN', L6, p6) + tuple(di)); continue
                tw = [io[(L6, a, 'O6')][k] + ic.get((L6 + '/O6', cn + '/S%d' % i), (0, 0, 0, 0))[k] + io[(cn, 'S%d' % i, z)][k] for k in range(4)]
                icd = [0] * 4
                if src:
                    s5 = ic.get((src[0] + '/' + src[1], L5 + '/' + a)); s6 = ic.get((src[0] + '/' + src[1], L6 + '/' + a))
                    if s5 and s6: icd = [s5[k] - s6[k] for k in range(4)]
                    else: st['twin_ic_missing'] += 1
                ex = [di[k] - tw[k] + icd[k] for k in range(4)]
                st['pairs'] += 1
                for k in range(4):
                    if ex[k] > 0: st['excess>0 at ' + COLS[k]] += 1
                    if worst[k] is None or ex[k] > worst[k][0]: worst[k] = (ex[k], cn, 'DI%d' % i, z, a)
                    if best[k] is None or ex[k] < best[k][0]: best[k] = (ex[k], cn, 'DI%d' % i, z, a)
                if any(x != 0 for x in icd): st['twin_ic_differs'] += 1
for k, v in sorted(st.items()): print('%s %-40s %d' % (lab, k, v))
for k in range(4):
    if worst[k]: print('%s %-9s max excess %5d ps (%s %s->%s via %s); min excess %5d ps (%s %s->%s via %s)' % ((lab, COLS[k]) + worst[k] + best[k]))
nt = [r for r in rows if r[6] == 'NO-TWIN']
for r in nt[:5]: print(lab, 'NO-TWIN e.g.', r)
