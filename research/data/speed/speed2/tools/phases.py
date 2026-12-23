import re, sys, collections
P = sys.argv[1]
tasks = {}
for l in open(f'{P}/tasks.tsv'):
    f = l.rstrip('\n').split('\t')
    if f[0] == 'req': continue
    tasks[(f[0], f[1])] = dict(cores=int(f[2]), sec=int(f[6]), state=f[5])
# parse batch
data = open(f'{P}/phases_batch.txt', 'rb').read().decode('utf-8', 'replace')
paths = [l.strip() for l in open(f'{P}/phase_paths.txt')]
ph = {}
pos = 0
for p in paths:
    hdr_end = data.index('\n', pos)
    hdr = data[pos:hdr_end].split()
    n = int(hdr[2])
    body = data[hdr_end+1: hdr_end+1+n]
    pos = hdr_end + 1 + n + 1
    _, req, task, _ = p.split('/')
    d = {}; tops = {}
    for l in body.splitlines():
        m = re.match(r'^(\S+)\s+(\d+)\s+[\d.]+%\s+(\d+)', l)
        if m and m.group(1) != 'total': d[m.group(1)] = float(m.group(3))
        m = re.match(r'^# phase_prof: root \d+, interval \S+ s, elapsed (\d+) s', l)
        if m: d['_elapsed'] = float(m.group(1))
        m = re.match(r'^unseen_cpu_s (-?\d+)', l)
        if m: d['unseen'] = max(0.0, float(m.group(1)))
        m = re.match(r'^# (\S+) top: (.*)', l)
        if m:
            for it in m.group(2).split(', '):
                mm = re.match(r'(.*) (\d+)s$', it)
                if mm: tops[(m.group(1), mm.group(1))] = float(mm.group(2))
    ph[(req, task)] = (d, tops)
json_out = open(f'{P}/phase_rows.tsv', 'w')
agg = collections.defaultdict(lambda: collections.defaultdict(float))
topagg = collections.defaultdict(lambda: collections.defaultdict(float))
for k, t in tasks.items():
    if k not in ph: continue
    d, tops = ph[k]
    alloc = t['cores'] * t['sec']
    cpu = sum(v for kk, v in d.items() if not kk.startswith('_'))
    a = agg[k[0]]
    a['n'] += 1; a['alloc'] += alloc
    for kk, v in d.items():
        if kk.startswith('_') or kk == 'idle': continue
        a[kk] += v
    a['idle_alloc'] += max(0.0, alloc - cpu)
    a['outside_prof'] += max(0.0, t['sec'] - d.get('_elapsed', 0)) * t['cores']
    for kk, v in tops.items(): topagg[k[0]][kk] += v
phs = ['nextpnr','yosys','rule','bitstream','gls-compile','gls-sim','gls-delaycalc','gls-decode','gls-equiv','gls-gen','eventgraph','checks','bdc','python-other','shell-other','other','unseen','idle_alloc']
print('req n alloc_h ' + ' '.join(phs))
tot = collections.defaultdict(float)
for r, a in sorted(agg.items(), key=lambda kv: -kv[1]['alloc']):
    print(f"{r:18s} {int(a['n']):4d} {a['alloc']/3600:6.1f} " + ' '.join(f"{a[p]/3600:5.1f}" for p in phs))
    for p in phs + ['alloc']: tot[p] += a[p]
print(f"{'TOTAL':18s}      {tot['alloc']/3600:6.1f} " + ' '.join(f"{tot[p]/3600:5.1f}" for p in phs))
import pickle; pickle.dump((dict((k, dict(v)) for k, v in agg.items()), dict((k, dict(v)) for k, v in topagg.items())), open(f'{P}/agg.pkl', 'wb'))
