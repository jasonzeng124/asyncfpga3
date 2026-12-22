#!/usr/bin/env python3
"""edge38_replay.py ENGINE [J] -- research/tools/dyn38/edge38.sh's search (8acc13adfc), re-implemented for audit T267, run
on one engine's verdicts for the fibcall s1 route: ladder A top-down in batches of J (default 4), stopped after the first
batch with a failure; then the refinement loop (window = every 25 ps step strictly between FIRST_FAIL and EDGE, plus
EDGE; META 0, 1, 2; a step that failed is not run at later METAs); then the negative control 0.5 x STA(b).  A run not
yet in RUNS/ENGINE is made with dynrun.sh.  STA(b) = 8753.8 ps (the farm's sta.txt for val_dyn_s1m/1)."""
import os, re, subprocess, sys, collections
E = sys.argv[1]; J = int(sys.argv[2]) if len(sys.argv) > 2 else 4
S = os.path.dirname(os.path.abspath(__file__)); RD = os.environ.get('DR', '/tmp/bot/t267/bar/dyn/runs')
mb = 8753.8
per = lambda x: int(round(mb * x / 10.0)) * 10
runs = []
def verdict(p, m):
    j = os.path.join(RD, E, 'p%d_m%d.judge' % (p, m))
    if not os.path.exists(j) or 'VERDICT' not in open(j).read():
        subprocess.run([os.path.join(S, 'dynrun.sh'), E, str(p), str(m)], stdout=subprocess.DEVNULL, check=True)
    v = re.search(r'VERDICT (\w+)', open(j).read()).group(1)
    runs.append((p, m, v)); return v
ok = collections.defaultdict(lambda: True); seen = set()
def run(p, m):
    if (p, m) in seen: return
    seen.add((p, m)); ok[p] &= (verdict(p, m) == 'PASS')
def edge_of():
    ps = sorted(ok, reverse=True); e = ff = None
    for p in ps:
        if ok[p]: e = p
        else: ff = p; break
    return e, ff
A = [per(x) for x in [1.5, 1.4, 1.3, 1.2, 1.1, 1.0] + [0.98 - 0.02 * i for i in range(20)] + [0.55, 0.50]]
i = 0
while i < len(A):
    b = A[i:i + J]; i += J
    for p in b: run(p, 0)
    if any(not ok[p] for p in b): break
eA, fA = edge_of()
if eA is None:
    for x in (2.0, 3.0):
        run(per(x), 0)
        if ok[per(x)]: break
    eA, fA = edge_of()
conv = 'no'
for it in range(1, 13):
    e, ff = edge_of()
    if e is None: break
    win = ([q for q in range(ff + 25, e, 25)] if ff is not None else []) + [e]
    todo = 0
    for ms in (0, 1, 2):
        u = [q for q in win if ok[q] and (q, ms) not in seen]
        if not u: continue
        todo = 1
        for q in u: run(q, ms)
    if not todo: conv = 'yes, iteration %d' % it; break
e, ff = edge_of()
neg = per(0.50); run(neg, 0)
print('%s: ladder A edge %s first fail %s; EDGE %s FIRST_FAIL %s (converged: %s); negctl %d: %s; runs %d' % (
    E, eA, fA, e, ff, conv, neg, 'FAIL' if not ok[neg] else 'PASS', len(seen)))
print('%s runs: %s' % (E, ' '.join('%d/m%d:%s' % r for r in sorted(runs))))
