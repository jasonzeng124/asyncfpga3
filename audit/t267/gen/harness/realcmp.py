#!/usr/bin/env python3
"""realcmp.py DIR -- compare a real route's traces (DIR/v.tr from vvp+nettrace.vpi, DIR/g.tr gen default, DIR/gf.tr
gen -faithful, all from DIR/netlist_split.v) with the audit's own cmp.py.  Default mode: the ICBUF outputs gen collapses
(read by exactly one LUT/MUX/CARRY4/LAT pin; gen_sim.py ic_coll) are excluded, they keep their t=0 value in gen."""
import sys, os, json, collections
sys.path.insert(0, '/tmp/bot/t267/gen/src')
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import netparse, cmp

d = sys.argv[1]
nf = os.path.join(d, 'netlist_split.v')
ir = netparse.parse(nf if os.path.exists(nf) else os.path.join(d, 'netlist_baked.v'))
rd = collections.defaultdict(list)
for typ, name, pd, pt, ln in ir['cells']:
    if typ == 'ICBUF':
        continue
    for p, s in pt.items():
        if s:
            rd[s].append(typ)
coll = []
for typ, name, pd, pt, ln in ir['cells']:
    if typ == 'ICBUF':
        r = rd.get(pt['O'], [])
        if len(r) == 1 and r[0] in ('SLICE_LUTX', 'SELMUX2_1', 'CARRY4', 'SLICE_LATX'):
            coll.append(pt['O'])
if len(sys.argv) > 2 and sys.argv[2].endswith('.tr'):     # realcmp.py DIR A.tr B.tr [collapsed]: one pair
    pairs = [('%s_vs_%s' % (sys.argv[2], sys.argv[3]), sys.argv[2], sys.argv[3], len(sys.argv) > 4)]
    tmax = None
    jout = None
else:
    tmax = int(sys.argv[2]) if len(sys.argv) > 2 else None
    pairs = [('default', 'v.tr', 'g.tr', True), ('faithful', 'v.tr', 'gf.tr', False)]
    jout = os.path.join(d, 'realcmp.json')
out = dict(collapsed_excluded=len(coll))
for k, a, b, ex in pairs:
    out[k] = cmp.compare(os.path.join(d, a), os.path.join(d, b), exclude=coll if ex else (), tmax=tmax, pref=('n', 'w'))
for k, a, b, ex in pairs:
    r = out[k]
    print(k, r['verdict'], 'nets', r['nets'], 'chg v/g', r['chg_v'], r['chg_g'], 'L1', r['L1_nets_diff'], 'L2',
          r['L2_nets_diff'], 'L3 %d/%d' % (r['L3_steps_diff'], r['L3_steps']), 't0same', r['t0_order_same'])
    for x in r['L1_first'][:3] + r['L2_first'][:3] + r['L3_first'][:3]:
        print('   ', x[:300])
if jout:
    json.dump(out, open(jout, 'w'), indent=1)
