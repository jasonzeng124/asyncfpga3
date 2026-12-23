# spec_repeats.py PROFDIR -- how often the window's tasks rebuilt the same board spec (task.txt names the spec;
# tt_paths.txt / tt_batch.txt = git cat-file --batch of the in-window tasks' task.txt; tasks.tsv from coreh.py)
import re, sys, collections
P = sys.argv[1]
paths = [l.strip().split(':', 1)[1] for l in open(f'{P}/tt_paths.txt')]
data = open(f'{P}/tt_batch.txt', 'rb').read().decode('utf-8', 'replace')
alloc = {}
for l in open(f'{P}/tasks.tsv'):
    f = l.rstrip('\n').split('\t')
    if f[0] != 'req': alloc[(f[0], f[1])] = int(f[2]) * int(f[6])
pos = 0; uses = collections.defaultdict(list)
for p in paths:
    he = data.index('\n', pos); h = data[pos:he].split()
    if h[1] == 'missing': pos = he + 1; continue
    n = int(h[2]); body = data[he+1:he+1+n]; pos = he + 1 + n + 1
    _, r, t, _ = p.split('/')
    m = re.search(r'research/data/[A-Za-z0-9_/.-]+\.spec', body)
    if m: uses[m.group(0)].append((r, t, alloc.get((r, t), 0)))
nuse = sum(len(v) for v in uses.values())
print('distinct specs', len(uses), 'task uses', nuse, 'repeats', nuse - len(uses))
print('tasks per request:', dict(collections.Counter(r for v in uses.values() for r, _, _ in v)))
print('uses per spec:', sorted(collections.Counter(len(v) for v in uses.values()).items()))
tot = sum(a for v in uses.values() for _, _, a in v)
print(f'alloc of these tasks {tot/3600:.0f} core-h')
