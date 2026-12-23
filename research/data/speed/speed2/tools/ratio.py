import re, sys, collections, glob, os
P = sys.argv[1]; SW = '2026-12-23T00:13:01Z'
sub = {}
for f in glob.glob(f'{P}/status/*.txt'):
    for l in open(f):
        if l.startswith('submitted'): sub[os.path.basename(f)[:-4]] = l.split()[1]
data = open(f'{P}/phases_batch.txt', 'rb').read().decode('utf-8', 'replace')
paths = [l.strip() for l in open(f'{P}/phase_paths.txt')]
pos = 0
w = collections.defaultdict(float); c = collections.defaultdict(float)
for p in paths:
    he = data.index('\n', pos); n = int(data[pos:he].split()[2]); body = data[he+1:he+1+n]; pos = he + 1 + n + 1
    r = p.split('/')[1]
    if sub.get(r, '') < SW: continue
    for l in body.splitlines():
        m = re.match(r'^(\S+)\s+(\d+)\s+[\d.]+%\s+(\d+)', l)
        if m and m.group(1) != 'total':
            w[m.group(1)] += float(m.group(2)); c[m.group(1)] += float(m.group(3))
tw = sum(w.values())
for ph in sorted(w, key=lambda k: -w[k]):
    print(f'{ph:14s} wall {w[ph]/3600:7.1f} h ({100*w[ph]/tw:4.1f}%) cpu {c[ph]/3600:7.1f} h  cpu/wall {c[ph]/max(w[ph],1):.2f}')
