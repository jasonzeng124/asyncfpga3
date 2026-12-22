#!/usr/bin/env python3
"""match.py -- match every row of the Dynamatic tables to its edge38 source(s) by value.

key = (kernel, seed, sta_meas_gls_ps, edge_ps, first_fail_ps, cycles, nextpnr_ps, sta_meas_dyncorner_ps, runs, sim_wall_s)
A looser key (kernel, seed, sta_meas_gls_ps, edge_ps, first_fail_ps, cycles) is tried when the full key finds nothing.
usage: python3 -I match.py sources.json RESEARCH_DATA out_matches.json
"""
import json, sys, os, collections

S = json.load(open(sys.argv[1]))
RD = sys.argv[2]
TABLES = ['headline38/dyn_v30s.tsv', 'headline38/dyn_v30best.tsv', 'headline38/dyn_u8ms.tsv', 'headline38/dyn_u8mbest.tsv',
          'validation/table/dyn_all.tsv', 'validation/table/dyn_vals.tsv']


def fkey(e):
    return (e['kernel'], str(int(e['seed'])), e['sta_meas_gls_ps'], e['edge_ps'], e['first_fail_ps'], e['cycles'],
            e['nextpnr_ps'], e['sta_meas_dyncorner_ps'], e['runs'], e['sim_wall_s'])


def lkey(e):
    return fkey(e)[:6]


full, loose = collections.defaultdict(list), collections.defaultdict(list)
for s in S:
    e = s.get('edge')
    if not e:
        continue
    full[fkey(e)].append(s['src'])
    loose[lkey(e)].append(s['src'])

out = []
for t in TABLES:
    lines = open(os.path.join(RD, t)).read().splitlines()
    hdr = lines[0].split('\t')
    for ln in lines[1:]:
        f = dict(zip(hdr, ln.split('\t')))
        rec = dict(table=t, kernel=f['kernel'], seed=f['seed'], status=f['status'], edge_ps=f['edge_ps'],
                   first_fail_ps=f['first_fail_ps'], cycles=f['cycles'], form=f.get('form'), req=f.get('req'),
                   task=f.get('task'), runs=f['runs'], sim_wall_s=f['sim_wall_s'], sta_ps=f['sta_ps'], ratio=f['ratio'])
        if f['status'] in ('OK', 'CONTROL-FAILED') or f['edge_ps'] not in ('-', '', 'NA'):
            k = (f['kernel'], str(int(f['seed'])), f['sta_ps'], f['edge_ps'], f['first_fail_ps'], f['cycles'], f['nextpnr_ps'],
                 f['sta_dyncorner_ps'], f['runs'], f['sim_wall_s'])
            src = full.get(k, [])
            how = 'full' if src else None
            if not src:
                src = loose.get(k[:6], [])
                how = 'loose' if src else 'NONE'
            rec.update(sources=src, how=how)
        else:
            rec.update(sources=[], how='not-OK')
        out.append(rec)
json.dump(out, open(sys.argv[3], 'w'))
c = collections.Counter((r['table'], r['how']) for r in out)
for k in sorted(c):
    print(k, c[k])
for r in out:
    if r['how'] in ('NONE', 'loose'):
        print('UNMATCHED' if r['how'] == 'NONE' else 'LOOSE', r['table'], r['kernel'], r['seed'], r['status'], r['edge_ps'], r['runs'], r['sources'])
