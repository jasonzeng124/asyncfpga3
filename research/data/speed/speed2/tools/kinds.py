import re, sys, collections, pickle
P = sys.argv[1]
SWITCH = '2026-12-23T00:13:01Z'
def kind(r):
    if r.startswith('np_'): return 'npnr-peer flow runs (np_*)'
    if re.match(r'(fofall|divack|pm_ab|pf_ab|loopexit|if_ab|ffm_ab|so_ab)', r): return 'our flow A/B arms'
    if r.startswith('gensuite'): return 'gensuite (our edges)'
    if re.match(r'(val_dyn|dynedge38)', r): return 'Dynamatic edges'
    if r.startswith('gendyn'): return 'gendyn (Dynamatic gen sims)'
    if r.startswith('kwin'): return 'kwin'
    if re.match(r'(racefind|ruleval)', r): return 'rebuild + rule A/B (racefind, ruleval)'
    if re.match(r'(ship_|v32|v33)', r): return 'builds / ship'
    if re.match(r'(sm_|sc_|bp_)', r): return 'u8 route checks (sm/sc/bp)'
    if r.startswith('dynsta'): return 'dynsta'
    if r.startswith('dynbuf'): return 'dynbuf'
    return 'other'
sub = {}
for r in open(f'{P}/reqs.txt'):
    r = r.strip()
    for l in open(f'{P}/status/{r}.txt'):
        if l.startswith('submitted'): sub[r] = l.split()[1]
agg, top = pickle.load(open(f'{P}/agg.pkl', 'rb'))
tasks = collections.defaultdict(lambda: [0, 0.0])
for l in open(f'{P}/tasks.tsv'):
    f = l.rstrip('\n').split('\t')
    if f[0] == 'req': continue
    tasks[f[0]][0] += 1; tasks[f[0]][1] += int(f[2]) * int(f[6])
G = [('route', ['nextpnr', 'yosys', 'bdc']), ('rule', ['rule']), ('unseen', ['unseen']),
     ('bitstream', ['bitstream']), ('gls_prep', ['gls-delaycalc', 'gls-decode', 'gls-equiv', 'gls-gen']),
     ('compile', ['gls-compile']), ('sim', ['gls-sim']), ('eventgraph', ['eventgraph']),
     ('python_other', ['python-other']), ('shell_other', ['shell-other', 'other', 'checks']), ('idle', ['idle_alloc'])]
rows = []
for r, (n, alloc) in tasks.items():
    a = agg.get(r)
    d = {'req': r, 'kind': kind(r), 'era': 'post-switch' if sub.get(r, '') >= SWITCH else 'pre-switch',
         'tasks': n, 'alloc_h': alloc / 3600}
    if a and sum(a.get(x, 0) for g in G for x in g[1] if x != 'idle_alloc') > 0:
        prof = 0.0
        for g, xs in G:
            d[g] = sum(a.get(x, 0) for x in xs) / 3600; prof += d[g]
        # tasks finished in window but without phases -> unprofiled remainder
        d['unprofiled'] = max(0.0, d['alloc_h'] - prof)
    else:
        for g, _ in G: d[g] = 0.0
        d['unprofiled'] = d['alloc_h']
    rows.append(d)
cols = ['kind', 'req', 'era', 'tasks', 'alloc_h'] + [g for g, _ in G] + ['unprofiled']
with open(sys.argv[2], 'w') as f:
    f.write('# speed2 farm profile: tasks finished 2026-12-22T12:00Z .. 2026-12-23T10:55Z (origin/claude/cluster 00191b056b).\n')
    f.write('# alloc_h = cores x status seconds (core-h). Phase columns = phase_prof cpu_s (core-h); idle = alloc - sampled - unseen;\n')
    f.write('# unseen = short processes (research/data/speed/unseen: ~74% corner_audit forks, ~21% race_mc); unprofiled = no phases.txt.\n')
    f.write('\t'.join(cols) + '\n')
    for d in sorted(rows, key=lambda d: (d['kind'], -d['alloc_h'])):
        f.write('\t'.join(str(d[c]) if isinstance(d[c], (str, int)) else f'{d[c]:.1f}' for c in cols) + '\n')
# summary by kind and era
K = collections.defaultdict(lambda: collections.defaultdict(float))
for d in rows:
    for key in (d['kind'], 'ALL'):
        for c in cols[3:]: K[key][c] += d[c]
print(f"{'kind':40s} " + ' '.join(f'{c[:8]:>8s}' for c in cols[3:]))
for k, v in sorted(K.items(), key=lambda kv: -kv[1]['alloc_h']):
    print(f'{k:40s} ' + ' '.join(f'{v[c]:8.1f}' for c in cols[3:]))
K2 = collections.defaultdict(lambda: collections.defaultdict(float))
for d in rows:
    if d['era'] != 'post-switch': continue
    for key in (d['kind'], 'ALL post-switch'):
        for c in cols[3:]: K2[key][c] += d[c]
print('--- post-switch requests only (submitted after 2026-12-23T00:13Z)')
for k, v in sorted(K2.items(), key=lambda kv: -kv[1]['alloc_h']):
    print(f'{k:40s} ' + ' '.join(f'{v[c]:8.1f}' for c in cols[3:]))
