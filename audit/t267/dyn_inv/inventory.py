#!/usr/bin/env python3
"""inventory.py -- join table rows (match.py), sources (index.py) and replays (replay_all.py) into
dyn_inventory.tsv (one line per table row), sources.tsv (one line per replayed source) and missing_runs.txt.
usage: python3 -I inventory.py sources.json replay.json matches.json OUTDIR
"""
import json, sys, os, re, collections

S = {s['src']: s for s in json.load(open(sys.argv[1]))}
R = {r['src']: r for r in json.load(open(sys.argv[2]))}
M = json.load(open(sys.argv[3]))
OUT = sys.argv[4]


def form_of(s):
    if s['kind'] == 'farm':
        q = s['req']
        m = re.search(r'form (\w+)', s['tasktxt'])
        if m:
            return m.group(1)
        if q.startswith('dynedge38_u8'):
            return 'x8'
        if q.startswith(('dynedge38_u4')):
            return 'x4'
        if q.startswith('dynedge38_v20s'):
            return 'v20same'
        if q.startswith('dynedge38_v22pb'):
            return 'v22same_portB'
        if q.startswith('dynedge38_v22s'):
            return 'v22same'
        if q.startswith(('dynedge38_a', 'dynedge38_b', 'dynedge38_c')):
            return 'orig'
        if q.startswith('smax_dyn'):
            return 'smax'
        return q
    p = s['path']
    if p.startswith('pred8v29'):
        return 'p8'
    if p.startswith('unroll8'):
        return 'x8'
    if p.startswith('dynsame/local_u4b'):
        return 'x4'
    if p.startswith('unroll_collatz'):
        return 'collatz_' + p.split('/')[-1]
    return p


def family(s):
    """sources that share a resume state dir (same NAME) -> one search history"""
    e = s.get('edge') or {}
    k = e.get('kernel'); sd = e.get('seed')
    if not k:
        m = re.search(r'kernel (\S+) seed (\d+)', s['tasktxt'])
        if m:
            k, sd = m.group(1), m.group(2)
    if s['kind'] == 'farm':
        q = s['req']
        if q.startswith(('dynedge38_u8r', 'dynedge38_u8v')):
            return ('u8', k, sd)
        if q.startswith('dynedge38_u8bf'):
            return ('u8b', k, sd)
        if q.startswith('val_dyn'):
            m = re.search(r'form (\w+)', s['tasktxt'])
            return ('val', k, sd, m.group(1) if m else None)
        return (q, k, sd)
    return ('local:' + s['path'], k, sd)


fam = collections.defaultdict(list)
for s in S.values():
    fam[family(s)].append(s['src'])


def resumed(s, r):
    ev = []
    rt = s['resume_txt'] + ' ' + s['result_line']
    m = re.search(r'resume=(yes\(\d+\)|route-differs|missed|never-checked)', rt)
    if m:
        ev.append('resume=' + m.group(1))
    if s['kind'] == 'local' and re.search(r'^resume ', s['tasktxt'], re.M):
        ev.append('task.txt:%d resume lines' % len(re.findall(r'^resume ', s['tasktxt'], re.M)))
    if r and not r['ladder_match']:
        ev.append('ladder-line!=replay')
    return ev


def lat(e, c):
    try:
        return int(e) * int(c) / 1000.0
    except (TypeError, ValueError):
        return None


rows = []
for m in M:
    srcs = m['sources']
    prim = None
    for x in srcs:
        if x.startswith('farm:'):
            prim = x; break
    if prim is None and srcs:
        prim = srcs[0]
    d = dict(table=m['table'].split('/')[-1], kernel=m['kernel'], seed=m['seed'], status=m['status'], edge=m['edge_ps'],
             ff=m['first_fail_ps'], cycles=m['cycles'], runs=m['runs'], how=m['how'], sources=','.join(srcs) or '-')
    if prim:
        s = S[prim]; r = R.get(prim)
        hist = sorted(set(fam[family(s)]) - {prim} - set(srcs))
        st = len(s['log']['starts']) if s['kind'] == 'farm' else None
        hstarts = sum(len(S[h]['log']['starts']) for h in hist if S[h]['kind'] == 'farm' and
                      S[h]['req'] < s['req'])      # earlier requests of the same state dir
        ev = resumed(s, r)
        d.update(form=m.get('form') or form_of(s), starts=(str(st) if st is not None else 'local?') +
                 ('' if not hstarts else '+%d earlier' % hstarts),
                 history=','.join(h for h in hist if S[h]['kind'] == 'farm' and S[h]['req'] < s['req']) or '-',
                 resumed='y' if ev else 'n', resume_ev=';'.join(ev) or '-', patch='y' if s['patch'] else 'n',
                 J=(r or {}).get('J'), exact=(r or {}).get('exact'), nmiss=len((r or {}).get('missing') or []),
                 edge_pass=(r or {}).get('edge_pass'), edge_listed=(r or {}).get('edge_listed'),
                 edge_worst=(r or {}).get('edge_worst'))
        if r is None:
            d.update(exact='no-sweep', nmiss='?', edge_pass='?', edge_listed='?', edge_worst='?')
    else:
        d.update(form=m.get('form') or '-', starts='-', history='-', resumed='-', resume_ev='-', patch='-', J='-', exact='-',
                 nmiss='-', edge_pass='-', edge_listed='-', edge_worst='-')
    d['lat_ns'] = lat(d['edge'], d['cycles'])
    d['lat_listed_ns'] = lat(d['edge_listed'], d['cycles'])
    d['lat_worst_ns'] = lat(d['edge_worst'], d['cycles'])
    rows.append(d)

cols = ['table', 'kernel', 'seed', 'form', 'status', 'sources', 'starts', 'history', 'resumed', 'resume_ev', 'patch', 'J',
        'exact', 'edge', 'ff', 'runs', 'nmiss', 'edge_pass', 'edge_listed', 'edge_worst', 'cycles', 'lat_ns', 'lat_listed_ns',
        'lat_worst_ns', 'how']
with open(os.path.join(OUT, 'dyn_inventory.tsv'), 'w') as f:
    f.write('\t'.join(cols) + '\n')
    for d in rows:
        f.write('\t'.join('NA' if d.get(c) is None else str(d.get(c)) for c in cols) + '\n')

# per-source table
cols2 = ['src', 'kernel', 'seed', 'form', 'status', 'starts', 'cpus', 'resume_ev', 'patch', 'J_rec', 'J_ok', 'J_used', 'exact',
         'nrows', 'edge_rec', 'ff_rec', 'runs_rec', 'nmiss', 'nextra', 'edge_pass', 'edge_listed', 'edge_worst', 'in_tables']
used = collections.defaultdict(set)
for m in M:
    for x in m['sources']:
        used[x].add(m['table'].split('/')[-1].replace('.tsv', ''))
with open(os.path.join(OUT, 'sources.tsv'), 'w') as f:
    f.write('\t'.join(cols2) + '\n')
    for src in sorted(S):
        s = S[src]; r = R.get(src); e = s.get('edge') or {}
        ev = resumed(s, r)
        vals = [src, e.get('kernel', '-'), e.get('seed', '-'), form_of(s), s.get('status'),
                len(s['log']['starts']) if s['kind'] == 'farm' else 'local', ','.join(map(str, s['log'].get('cpus') or [])) or '-',
                ';'.join(ev) or '-', 'y' if s['patch'] else 'n', r['Jrec'] if r else '-', ','.join(map(str, r['J_ok'])) if r else '-',
                r['J'] if r else '-', r['exact'] if r else 'no-replay', r['nrows'] if r else '-', e.get('edge_ps', '-'),
                e.get('first_fail_ps', '-'), e.get('runs', '-'), len(r['missing']) if r else '-', len(r['extras']) if r else '-',
                r['edge_pass'] if r else '-', r['edge_listed'] if r else '-', r['edge_worst'] if r else '-',
                ','.join(sorted(used.get(src, []))) or '-']
        f.write('\t'.join('NA' if v is None else str(v) for v in vals) + '\n')

# missing runs
with open(os.path.join(OUT, 'missing_runs.txt'), 'w') as f:
    f.write('# per source whose replay is not exact: every run the uninterrupted 8acc13adfc search asks for that is not recorded\n'
            '# (missing taken as PASS, search followed). phase = ladder / refineN / negctl; (p ms) = period ps, META_SEED.\n'
            '# single: EDGE if only that run FAILs (rest PASS). listed: every listed run FAILs, further unrecorded runs PASS.\n'
            '# worst: every unrecorded run the search asks for FAILs, followed to the end (NA = no edge at all).\n\n')
    for src in sorted(R):
        r = R[src]
        if r['exact']:
            continue
        s = S[src]; e = s['edge']
        f.write('== %s  %s s%s  J=%s  recorded EDGE %s FIRST_FAIL %s runs %s cycles %s; ladder line eA/fA %s/%s (replay %s/%s)\n' % (
            src, r['kernel'], r['seed'], r['J'], e['edge_ps'], e['first_fail_ps'], e['runs'], e['cycles'],
            r['ladder_rec']['eA'], r['ladder_rec']['fA'], r['eA'], r['fA']))
        f.write('   missing %d; extras %d %s\n' % (len(r['missing']), len(r['extras']), r['extras'][:10] if r['extras'] else ''))
        sing = {tuple(m): (ed, ff) for m, ed, ff in r['singles']}
        for ph, ms, p in r['missing_phase']:
            ed, ff = sing.get((p, ms), (None, None))
            f.write('   %-8s p=%d m=%d  single-fail EDGE %s\n' % (ph, p, ms, ed))
        f.write('   EDGE if all PASS: %s (FF %s); listed all FAIL: %s (FF %s; %d further unrecorded runs asked); worst: %s (%d unrecorded runs asked)\n\n' % (
            r['edge_pass'], r['ff_pass'], r['edge_listed'], r['ff_listed'], len(r['more_after_listed']), r['edge_worst'],
            r['n_unrec_worst']))
print('rows', len(rows))
