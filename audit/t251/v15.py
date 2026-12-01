#!/usr/bin/env python3
"""T251 (audit, own code): research's flow v15 paragraph (db08fee61b, 2026-11-30 23:42 UTC) from the farm's result
lines at a claude/cluster commit. v15 = every suite13t_s5a_v15_* part (not v15u2), v14 = every suite13t_s5a_v14_<n><a|b>
part with its resumes / _dsp (not v14tp / v14ps); a later part supersedes an earlier one for the same (kernel, seed).
usage: v15.py CLUSTER_REF"""
import re, subprocess, sys, statistics as st, math
ref = sys.argv[1]
def git(*a): return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
allp = git('ls-tree', '--name-only', ref + ':results').split()
def rank(p): m = re.search(r'_(dsp|r\d)$', p); return 0 if not m else (1 if m.group(1) == 'dsp' else 1 + int(m.group(1)[1:]))
def load(rx):
    ps = sorted([p for p in allp if re.match(rx, p)], key=lambda p: (re.sub(r'_(dsp|r\d)$', '', p), rank(p))); out = {}
    for p in ps:
        for t in git('ls-tree', '--name-only', '%s:results/%s' % (ref, p)).split():
            l = git('show', '%s:results/%s/%s/result.txt' % (ref, p, t)).split('\n')[0]; w = l.split()
            if len(w) < 3 or not w[1].isdigit(): continue
            kv = dict(re.findall(r'(\w+)=(\S+)', l)); kv['_ok'] = kv.get('status') == 'PASS' and kv.get('rule') == 'clean' and kv.get('bits') == 'EQUIVALENT' and kv.get('P', '').isdigit()
            kv['_part'] = '%s/%s' % (p, t); out[(w[0], w[1])] = kv
    return ps, out
p15, v15 = load(r'suite13t_s5a_v15_\d[ab](_r\d)?$'); p14, v14 = load(r'suite13t_s5a_v14_\d[ab](_dsp|_r\d)?$')
print('v15 parts: %s' % ' '.join(p15))
st15 = {}
for k, kv in v15.items(): st15[kv.get('status')] = st15.get(kv.get('status'), 0) + 1
print('v15 routes %d, status %s, draws %s, draw model(s) %s' % (len(v15), st15, sorted(set(kv.get('draws') for kv in v15.values())), sorted(set(kv.get('draw_model', kv.get('dm', '?')) for kv in v15.values()))))
keys = sorted(k for k in v15 if k in v14 and v15[k]['_ok'] and v14[k]['_ok'])
r = [int(v15[k]['P']) / int(v14[k]['P']) for k in keys]
gm = math.exp(sum(map(math.log, r)) / len(r))
print('P clean pairs %d over %d kernels: geomean %+.1f %%, median %+.1f %%, faster %d slower %d equal %d' % (len(r), len(set(k[0] for k in keys)), 100 * (gm - 1), 100 * (st.median(r) - 1), sum(x < 1 for x in r), sum(x > 1 for x in r), sum(x == 1 for x in r)))
for k, x in sorted(zip(keys, r), key=lambda a: a[1]):
    if x != 1: print('   P %-22s s%s %+6.1f %%  (%s %s vs %s %s)' % (k[0], k[1], 100 * (x - 1), v14[k]['P'], v14[k]['_part'], v15[k]['P'], v15[k]['_part']))
both = [k for k in v15 if k in v14 and v15[k].get('lat_call_sum_ns', 'NA').isdigit() and v14[k].get('lat_call_sum_ns', 'NA').isdigit()]
same = [k for k in both if v15[k].get('sdf') == v14[k].get('sdf')]; chg = [k for k in both if v15[k].get('sdf') != v14[k].get('sdf')]
def cs(k): return int(v15[k]['lat_call_sum_ns']) / int(v14[k]['lat_call_sum_ns'])
rs = [cs(k) for k in same]; rc = [cs(k) for k in chg]
print('v15 routes with a v14 partner and both call sums: %d; same sdf %d, changed %d' % (len(both), len(same), len(chg)))
if rs: print('same sdf: call sum ratio min %+.1f %% max %+.1f %% median %+.2f %%' % (100 * (min(rs) - 1), 100 * (max(rs) - 1), 100 * (st.median(rs) - 1)))
for k in sorted(same, key=cs)[:3] + sorted(same, key=cs)[-5:]: print('   same %-20s s%s %+5.1f %%' % (k[0], k[1], 100 * (cs(k) - 1)))
if rc: print('changed: call sum geomean %+.1f %%, median %+.1f %%, faster %d slower %d equal %d' % (100 * (math.exp(sum(map(math.log, rc)) / len(rc)) - 1), 100 * (st.median(rc) - 1), sum(x < 1 for x in rc), sum(x > 1 for x in rc), sum(x == 1 for x in rc)))
for k in sorted(chg, key=cs): print('   chg %-20s s%s %+6.1f %%  P %s -> %s' % (k[0], k[1], 100 * (cs(k) - 1), v14[k]['P'], v15[k]['P']))
nop = [k for k in v15 if k not in v14]; print('v15 routes without a v14 partner: %d %s' % (len(nop), sorted(nop)[:10]))
