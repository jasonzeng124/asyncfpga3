#!/usr/bin/env python3
"""T254 (audit, own code): flow B against flow A on the same (kernel, seed) from the farm's result lines at a
claude/cluster commit. Parts are picked by regex; within a flow the parts are read base first, then _dsp / _pr, then
_r1, _r1b, _r2 ...: a later part's line supersedes an earlier one for the same (kernel, seed) whatever its status.
P pairs: both lines status=PASS rule=clean bits=EQUIVALENT with a numeric P. Latency pairs: both PASS (same filters)
with a numeric lat_call_sum_ns; pairs whose nvec differ are listed (their sums cover different call counts).
usage: ab.py CLUSTER_REF A_REGEX B_REGEX [SEEDS e.g. 1 or 2,3]"""
import re, subprocess, sys, statistics as st, math
ref, ra, rb = sys.argv[1], sys.argv[2], sys.argv[3]
seeds = set(sys.argv[4].split(',')) if len(sys.argv) > 4 else None
def git(*a): return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
allp = git('ls-tree', '--name-only', ref + ':results').split()
def rank(p):
    m = re.search(r'_(dsp|pr|r(\d+)(b?))$', p)
    if not m: return (0, 0)
    if m.group(1) in ('dsp', 'pr'): return (1, 0)
    return (2 + int(m.group(2)), 1 if m.group(3) else 0)
def base(p): return re.sub(r'_(dsp|pr|r\d+b?)$', '', p)
def load(rx):
    ps = sorted([p for p in allp if re.fullmatch(rx, p)], key=lambda p: (base(p), rank(p))); out = {}
    for p in ps:
        for t in git('ls-tree', '--name-only', '%s:results/%s' % (ref, p)).split():
            l = git('show', '%s:results/%s/%s/result.txt' % (ref, p, t)).split('\n')[0]; w = l.split()
            if len(w) < 3 or not w[1].isdigit(): continue
            if seeds and w[1] not in seeds: continue
            kv = dict(re.findall(r'(\w+)=(\S+)', l)); kv['_part'] = '%s/%s' % (p, t)
            kv['_ok'] = kv.get('status') == 'PASS' and kv.get('rule') == 'clean' and kv.get('bits') == 'EQUIVALENT'
            out[(w[0], w[1])] = kv
    return ps, out
pa, A = load(ra); pb, B = load(rb)
print('ref %s\nA parts: %s\nB parts: %s' % (git('rev-parse', '--short', ref).strip(), ' '.join(pa), ' '.join(pb)))
for nm, D in (('A', A), ('B', B)):
    c = {}
    for kv in D.values(): c[kv.get('status')] = c.get(kv.get('status'), 0) + 1
    print('%s lines %d, status %s, ok(PASS clean EQUIV) %d' % (nm, len(D), dict(sorted(c.items(), key=str)), sum(kv['_ok'] for kv in D.values())))
lost = sorted(k for k in A if A[k].get('status') == 'PASS' and k in B and B[k].get('status') != 'PASS')
print('A PASS but B not: %s' % ['%s s%s %s (%s)' % (k[0], k[1], B[k].get('status'), B[k]['_part']) for k in lost])
def summ(name, key):
    ks = sorted(k for k in A if k in B and A[k]['_ok'] and B[k]['_ok'] and A[k].get(key, '').isdigit() and B[k].get(key, '').isdigit())
    r = [int(B[k][key]) / int(A[k][key]) for k in ks]
    if not r: print('%s: no pairs' % name); return ks, r
    gm = math.exp(sum(map(math.log, r)) / len(r))
    print('%s pairs %d over %d kernels: geomean %.4f (%+.1f %%), median %+.1f %%, B faster %d slower %d equal %d' % (name, len(r), len(set(k[0] for k in ks)), gm, 100 * (gm - 1), 100 * (st.median(r) - 1), sum(x < 1 for x in r), sum(x > 1 for x in r), sum(x == 1 for x in r)))
    return ks, r
kp, rp = summ('P', 'P'); kl, rl = summ('lat_call_sum_ns', 'lat_call_sum_ns')
lo = [k for k in kl if not (A[k].get('P', '').isdigit() and B[k].get('P', '').isdigit())]
for key in ('lat_call_sum_ns', 'lat_call_med_ns'):
    r2 = [int(B[k][key]) / int(A[k][key]) for k in lo if A[k].get(key, '').isdigit() and B[k].get(key, '').isdigit()]
    if r2: print('latency-only pairs (P NA on a side) by %s: %d, geomean %.4f, median %.4f, faster %d slower %d' % (key, len(r2), math.exp(sum(map(math.log, r2)) / len(r2)), st.median(r2), sum(x < 1 for x in r2), sum(x > 1 for x in r2)))
nv = [(k, A[k].get('nvec'), B[k].get('nvec')) for k in kl if A[k].get('nvec') != B[k].get('nvec')]
print('latency pairs with different nvec: %d %s' % (len(nv), ['%s s%s %s/%s' % (k[0], k[1], a, b) for k, a, b in nv]))
if '-v' in sys.argv or True:
    for k, x in sorted(zip(kp, rp), key=lambda a: a[1]):
        if abs(x - 1) > 0.08: print('   P %-22s s%s %+6.1f %%  (%s %s | %s %s)' % (k[0], k[1], 100 * (x - 1), A[k]['P'], A[k]['_part'], B[k]['P'], B[k]['_part']))
