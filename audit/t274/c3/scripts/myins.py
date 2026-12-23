#!/usr/bin/env python3
"""myins.py ROUTED_JSON XRAY_SDF OUT_SDF [--cls base|worst] -- auditor helper c3 (T274), written independently of the
patch: insert CARRY4 DI<i> -> CO<j>/O<j> IOPATHs from prjxray-db (read here from timings/<TT>.sdf by my own parser; site
-> tile type from xc7z010/tilegrid.json). The CY0 source is read from the DI net's ROUTING string (the site pip
SITEPIP/<site>/<L>CY0/<src>: <L>5LUT_O5 -> class CARRY4_O5, <L>X -> CARRY4_<L>X). --cls worst: the max over the
class and its _LFF / _LBOTH variants (per column). Prints a census; writes OUT_SDF (FAST_MIN:SLOW_MIN:SLOW_MAX, FAST_MAX
comment, as xray.sdf)."""
import json, re, sys, os, collections
DB = os.environ.get('XRAY_DB'); args = sys.argv[1:]
worst = '--cls' in args and args[args.index('--cls') + 1] == 'worst'
rj, xs, out = args[:3]
grid = json.load(open(DB + '/../zynq7/xc7z010/tilegrid.json' if False else os.path.join(DB, 'xc7z010', 'tilegrid.json')))
site2 = {}
for t, v in grid.items():
    for s, st in v.get('sites', {}).items(): site2[s] = (v['type'], st)
def parse_db(tt):
    d = collections.defaultdict(dict); ct = inst = None
    for line in open(os.path.join(DB, 'timings', tt + '.sdf')):
        m = re.search(r'\(CELLTYPE "([^"]*)"\)', line)
        if m: ct = m.group(1); continue
        m = re.search(r'\(INSTANCE\s+([^)]*)\)', line)
        if m: inst = m.group(1).strip(); continue
        m = re.search(r'\(IOPATH (\S+) (\S+) \(([\d.]*)::([\d.]*)\)\(([\d.]*)::([\d.]*)\)\)', line)
        if m and ct:
            d[(ct, inst)][(m.group(1), m.group(2))] = tuple(float(x) for x in m.groups()[2:])
    return d
DBC = {}
def arc(tt, st, cls, a, z):
    if tt not in DBC: DBC[tt] = parse_db(tt)
    vs = [DBC[tt].get((c, st), {}).get((a, z)) for c in ([cls] + ([cls + '_LFF', cls + '_LBOTH'] if worst else []))]
    vs = [v for v in vs if v]
    if not vs: return None
    return tuple(max(v[k] for v in vs) for k in range(4))
top = json.load(open(rj))['modules']['top']
b2n = {}
for n, v in top['netnames'].items():
    if v['bits'] and isinstance(v['bits'][0], int): b2n.setdefault(v['bits'][0], n)
def live(b):
    if not isinstance(b, int): return False
    n = b2n.get(b, '')
    return not n.startswith('$PACKER_') and bool(top['netnames'].get(n, {}).get('attributes', {}).get('ROUTING'))
ins = collections.defaultdict(list); st_ = collections.Counter()
for cn, c in top['cells'].items():
    if c['type'] != 'CARRY4': continue
    site = c['attributes']['NEXTPNR_BEL'].split('/')[0]; tt, stype = site2[site]
    conn = c['connections']
    for i in range(4):
        b = (conn.get('DI%d' % i) or [None])[0]
        if not live(b): continue
        L = 'ABCD'[i]; r = top['netnames'][b2n[b]]['attributes']['ROUTING']
        m = re.search(r'SITEPIP/%s/%sCY0/(\w+)' % (re.escape(site), L), r)
        src = m.group(1) if m else None
        cls = 'CARRY4_O5' if src == L + '5LUT_O5' else ('CARRY4_%sX' % L if src == L + 'X' else None)
        st_['di_live_cy0_' + str(src)] += 1
        if cls is None: continue
        for z in ['CO%d' % j for j in range(i, 4)] + ['O%d' % j for j in range(i + 1, 4)]:
            zb = (conn.get(z) or [None])[0]
            if zb is None: continue
            v = arc(tt, stype, cls, 'DI%d' % i, z)
            if v is None: st_['missing_in_db_%s_DI%d_%s' % (cls, i, z)] += 1; continue
            st_['arcs_%s' % cls] += 1
            st_['arcs_to_live_out' if live(zb) else 'arcs_to_nonlive_out'] += 1
            ins[cn].append((('DI%d' % i), z, v))
def esc(s): return re.sub(r'([^A-Za-z0-9_])', r'\\\1', s)
o = []; inst = None; done = set(); n_ins = 0
for line in open(xs):
    o.append(line)
    m = re.search(r'\(INSTANCE\s+(\S*?)\)', line)
    if m: inst = re.sub(r'\\(.)', r'\1', m.group(1)); continue
    if inst in ins and inst not in done and '(IOPATH' in line:
        done.add(inst); ind = line[:line.index('(IOPATH')]
        for a, z, v in ins[inst]:
            f = lambda x: int(round(x * 1000))
            o.append('%s(IOPATH %s %s (%d:%d:%d) (%d:%d:%d)) /* FAST_MAX %d */\n' % (ind, a, z, f(v[0]), f(v[2]), f(v[3]), f(v[0]), f(v[2]), f(v[3]), f(v[1])))
            n_ins += 1
open(out, 'w').write(''.join(o))
st_['carry4_with_di_arcs_not_placed (no IOPATH in template)'] = len(set(ins) - done)
st_['lines_inserted'] = n_ins
for k, v in sorted(st_.items()): print('%-60s %d' % (k, v))
