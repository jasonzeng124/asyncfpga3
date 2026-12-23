import re, sys, collections
P = sys.argv[1]; SW = '2026-12-23T00:13:01Z'
sub = {}
import glob, os
for f in glob.glob(f'{P}/status/*.txt'):
    for l in open(f):
        if l.startswith('submitted'): sub[os.path.basename(f)[:-4]] = l.split()[1]
cores = {}
for l in open(f'{P}/tasks.tsv'):
    f = l.rstrip('\n').split('\t')
    if f[0] != 'req': cores[(f[0], f[1])] = int(f[2])
data = open(f'{P}/phases_batch.txt', 'rb').read().decode('utf-8', 'replace')
paths = [l.strip() for l in open(f'{P}/phase_paths.txt')]
pos = 0
idle = collections.defaultdict(lambda: collections.defaultdict(float)); W = collections.defaultdict(float)
for p in paths:
    he = data.index('\n', pos); n = int(data[pos:he].split()[2]); body = data[he+1:he+1+n]; pos = he + 1 + n + 1
    _, r, t, _ = p.split('/')
    era = 'post' if sub.get(r, '') >= SW else 'pre'
    c = cores.get((r, t), 2)
    for l in body.splitlines():
        m = re.match(r'^(\S+)\s+(\d+)\s+[\d.]+%\s+(\d+)', l)
        if m and m.group(1) != 'total':
            ph, w, cp = m.group(1), float(m.group(2)), float(m.group(3))
            idle[era][ph] += max(0.0, w * c - cp)
            W[era] += w * c
for era in ('post', 'pre'):
    tot = sum(idle[era].values())
    print(era, 'idle core-h by phase running at the time (wall x cores - cpu):', round(tot/3600, 1), 'of', round(W[era]/3600, 1))
    for ph, v in sorted(idle[era].items(), key=lambda kv: -kv[1])[:12]:
        print(f'   {ph:14s} {v/3600:6.1f}')
