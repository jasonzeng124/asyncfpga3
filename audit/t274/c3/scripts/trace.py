#!/usr/bin/env python3
"""trace.py CORNER_SDF FROM_PIN TO_PIN [prefix] -- auditor helper c3: longest path FROM -> TO over the SDF graph built
by HEAD's tighten.parse_sdf (the rules' own reader), within the sub-graph that is both reachable from FROM and reaches
TO (cycles broken at DFS back edges), confined to instances under prefix (default bridge_i.udut.). Prints the path."""
import sys, pathlib, collections
sys.path.insert(0, '/tmp/bot/t274/c3/rs/cells/verify')
import tighten as T
sdf, src, dst = sys.argv[1:4]; pre = sys.argv[4] if len(sys.argv) > 4 else 'bridge_i.udut.'
edges, celltype, nio, nic = T.parse_sdf(pathlib.Path(sdf))[:4]
PRE = tuple(pre.split(','))
ok = lambda p: p.startswith(PRE) or p == dst
fw = {src}; st = [src]
while st:
    p = st.pop()
    for q, d in edges.get(p, ()):
        if ok(q) and q not in fw: fw.add(q); st.append(q)
rev = collections.defaultdict(list)
for p, l in edges.items():
    for q, d in l: rev[q].append((p, d))
bw = {dst}; st = [dst]
while st:
    p = st.pop()
    for q, d in rev.get(p, ()):
        if ok(q) and q not in bw: bw.add(q); st.append(q)
S = fw & bw
print('reachable: fw %d bw %d both %d; target reached: %s' % (len(fw), len(bw), len(S), dst in fw))
sys.setrecursionlimit(100000)
memo = {}; onst = set()
def lp(p):
    if p == dst: return (0, None)
    if p in memo: return memo[p]
    onst.add(p); best = None
    for q, d in edges.get(p, ()):
        if q in S and q not in onst:
            r = lp(q)
            if r[0] is not None and (best is None or d + r[0] > best[0]): best = (d + r[0], q, d)
    onst.discard(p); memo[p] = best if best else (None, None)
    return memo[p]
r = lp(src)
print('longest %s -> %s = %s ps' % (src, dst, r[0]))
p = src; acc = 0
while p != dst and p is not None:
    m = memo.get(p)
    if not m or m[1] is None: break
    acc += m[2]; print('  %6d  +%4d  %s' % (acc, m[2], m[1])); p = m[1]
