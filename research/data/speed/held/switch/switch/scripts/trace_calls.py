#!/usr/bin/env python3
"""trace_calls.py REPO ROOT... -- static reachability of script mentions from request bodies, and the vvp / iverilog
call sites among the reachable files. A file "calls" another when its code (comments stripped) names the other's
basename (resolved: a repo path in the token; else the same directory; else every file of that name, flagged '?').
Over-approximates (a name in a string or a usage message counts): every site it lists is then read by hand."""
import os, re, sys, collections
REPO = os.path.abspath(sys.argv[1]); roots = sys.argv[2:]
SKIP = {'dynamatic', 'circt', '.git', 'build', 'node_modules'}
files = []
for d, ds, fs in os.walk(REPO):
    rel = os.path.relpath(d, REPO)
    ds[:] = [x for x in ds if x not in SKIP and not (rel == '.' and x in SKIP)]
    for f in fs:
        if f.endswith(('.sh', '.py', '.tcl')):
            files.append(os.path.relpath(os.path.join(d, f), REPO))
byname = collections.defaultdict(list)
for f in files: byname[os.path.basename(f)].append(f)
def code(f):
    try: t = open(os.path.join(REPO, f), errors='replace').read()
    except Exception: return ''
    out = []
    for l in t.split('\n'):
        s = l.lstrip()
        if s.startswith('#'): continue
        l = re.sub(r'(^|\s)#(?![!{]).*$', '', l)
        out.append(l)
    return '\n'.join(out)
TOK = re.compile(r'[A-Za-z0-9_./${}-]*?([A-Za-z0-9_-]+\.(?:sh|py|tcl))\b')
edges = {}
for f in files:
    c = code(f); outs = set()
    for m in TOK.finditer(c):
        tok, base = m.group(0), m.group(1)
        if base not in byname or base == os.path.basename(f): continue
        cands = byname[base]
        hit = [p for p in cands if tok.endswith(p) or ('/' + p) in tok]
        if not hit:
            same = os.path.join(os.path.dirname(f), base)
            hit = [same] if same in cands else (cands if len(cands) == 1 else [p + '?' for p in cands])
        outs.update(hit)
    edges[f] = outs
VV = re.compile(r'(^|[\s;|&(`"\'])(vvp|iverilog)(\s|$)')
def vsites(f):
    c = code(f); r = []
    for i, l in enumerate(open(os.path.join(REPO, f), errors='replace').read().split('\n'), 1):
        s = l.lstrip()
        if s.startswith('#'): continue
        l2 = re.sub(r'(^|\s)#(?![!{]).*$', '', l)
        if VV.search(l2) or re.search(r"\[['\"](vvp|iverilog)['\"]", l2): r.append(i)
    return r
# BFS
prev = {}; q = collections.deque()
for r in roots: prev[r] = None; q.append(r)
while q:
    f = q.popleft()
    for g in sorted(edges.get(f.rstrip('?'), ())):
        if g not in prev: prev[g] = f; q.append(g)
def chain(f):
    c = []
    while f is not None: c.append(f); f = prev[f]
    return ' <- '.join(c)
print('# reachable files: %d' % len(prev))
for f in sorted(prev):
    s = vsites(f.rstrip('?'))
    if s: print('VVP %s lines %s\n    chain: %s' % (f, ','.join(map(str, s[:12])), chain(f)))
