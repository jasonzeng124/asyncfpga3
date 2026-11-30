#!/usr/bin/env python3
"""T234 (audit, own code): an npnr A/B arm against flow v14 on the same seed, with the route scatter to judge it by.
Per (kernel, seed 1): the arm's route against v14's (status=PASS, rule=clean, bits=EQUIVALENT): P (the timed period)
where both have one, else the median call latency (lat_call_med_ns) as a secondary column. Scatter: for every kernel
with >= 3 judged v14 seeds (parts 1a..4b), the standard deviation of log P across seeds; the suite figure is the median
over kernels, and the geomean's own scatter is that / sqrt(n pairs).
usage: ab_eval.py CLUSTER_REF ARM_PART"""
import math, re, statistics as st, subprocess, sys
ref, arm = sys.argv[1], sys.argv[2]
def git(*a): return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
def lines(part):
    out = {}
    for t in git('ls-tree', '--name-only', '%s:results/%s' % (ref, part)).split():
        l = git('show', '%s:results/%s/%s/result.txt' % (ref, part, t)).split('\n')[0]
        w = l.split(); kv = dict(re.findall(r'(\w+)=(\S+)', l))
        if len(w) < 2 or kv.get('status') != 'PASS' or kv.get('rule') != 'clean' or kv.get('bits') != 'EQUIVALENT': continue
        out[(w[0], w[1])] = (int(kv['P']) if kv.get('P', '').isdigit() else None, int(kv['lat_call_med_ns']) if kv.get('lat_call_med_ns', '').isdigit() else None)
    return out
V = {}
for p in ['suite13t_s5a_v14_%s' % x for x in ['1a', '1a_r1', '1b', '1b_pr', '1b_r1', '2a', '2a_r1', '2b', '2b_r1', '3a', '3b', '4a', '4b']]:
    V.update(lines(p))
A = lines(arm)
per, lat = [], []
for (k, s), (P, L) in sorted(A.items()):
    v = V.get((k, s))
    if not v: continue
    if P and v[0]: per.append((k, s, v[0], P, P / v[0]))
    elif L and v[1]: lat.append((k, s, v[1], L, L / v[1]))
sc = {}
for k in set(k for k, s in V):
    ps = [V[(k, s)][0] for s in '1234' if (k, s) in V and V[(k, s)][0]]
    if len(ps) >= 3: sc[k] = st.pstdev([math.log(x) for x in ps])
print("arm %s at %s: %d judged routes, %d P pairs with v14 (same seed), %d latency-only pairs" % (arm, ref, len(A), len(per), len(lat)))
if per:
    r = [x[4] for x in per]; g = math.exp(sum(map(math.log, r)) / len(r))
    print("P: geomean %+.1f %%, median %+.1f %%, faster %d / slower %d" % (100 * (g - 1), 100 * (st.median(r) - 1), sum(x < 1 for x in r), sum(x > 1 for x in r)))
    s = st.median(sc.values()) if sc else float('nan')
    print("route scatter: median per-kernel sd of log P over v14 seeds %.1f %% (%d kernels); the geomean's: %.1f %%" % (100 * s, len(sc), 100 * s / math.sqrt(len(r))))
    for k, s_, a, b, x in sorted(per, key=lambda t: t[4]):
        print("  %-18s s%s v14 %6d  arm %6d  %+6.1f %%   (kernel's own seed sd %s)" % (k, s_, a, b, 100 * (x - 1), ('%.1f %%' % (100 * sc[k])) if k in sc else 'n/a'))
if lat:
    r = [x[4] for x in lat]; g = math.exp(sum(map(math.log, r)) / len(r))
    print("latency-only (P=NA): geomean %+.1f %% over %d" % (100 * (g - 1), len(r)))
