#!/usr/bin/env python3
"""tables.py RESULTS_TSV -- the README's route tables from queue.sh's results.tsv (markdown on stdout)."""
import sys, csv
rows = list(csv.DictReader(open(sys.argv[1]), delimiter='\t'))
by = {}
for r in rows:
    by.setdefault(r['task'], {})[r['arm']] = r
name = {'152': 'mul_example s2 x2 (task 152)', '174': 'share_test_2 s1 x2 (task 174)'}
farm = {'152': ('e71f3953af2f', 'cae4c5558502'), '174': ('b5eb1f6247fe', 'e4fb5c8d1ef6')}
img = {'152': '140.83', '174': '112.65'}
desc = {'base': 'tc/base (e79c6b16)', 'inst': 'installed binary', 'a21': 'tc/a21', 'v34': 'tc/v34', 'v34b': 'tc/v34b',
        'k': 'a21k', 'k_off4': 'a21k, A B C D off', 'k_onA': 'a21k, A only', 'k_onB': 'a21k, B only',
        'k_onC': 'a21k, C only', 'k_onD': 'a21k, D only', 'k_offA': 'a21k, A off', 'k_offB': 'a21k, B off',
        'k_offC': 'a21k, C off', 'k_offD': 'a21k, D off', 'k_offAB': 'a21k, A B off (= research\'s a18off)',
        'v34_hchk': 'tc/v34, NEXTPNR_HOLD_CHECK=1', 'v34_hfix': 'tc/v34, NEXTPNR_HOLD_FIX=1'}
def same(t, a):
    r = by[t][a]; out = []
    for ref in ('base', 'a21'):
        b = by[t].get(ref)
        if b and a != ref:
            f = r['fasm'] == b['fasm']; s = r['sdf'] == b['sdf']
            if f and s: out.append('**= %s**' % ref)
            elif not f and not s: out.append('!= %s' % ref)
            else: out.append('fasm %s, sdf %s %s' % ('=' if f else '!=', '=' if s else '!=', ref))
    if a == 'a21' or a == 'k' or a.startswith('v34'):
        fa, ns = farm[t]
        out.append('farm a21 row: fasm %s, npsdf %s' % ('=' if r['fasm'] == fa else '!=', '=' if r['npsdf'] == ns else '!='))
    if a in ('base', 'inst'):
        out.append('Fmax %s image record' % ('=' if r['fmax_last'] == img[t] else '!='))
    return '; '.join(out)
for t in ('152', '174'):
    print('\n**%s**\n' % name[t])
    print('| arm | nextpnr sha256 | env | fasm | SDF | npsdf | Fmax (last report) | LUT A6 alone/moved/swapped | same as |')
    print('|---|---|---|---|---|---|---|---|---|')
    for a, r in by[t].items():
        env = r['env'] if r['env'] != '-' else ''
        env = env.replace('NEXTPNR_', '')
        print('| %s | %s | %s | %s | %s | %s | %s | %s | %s |' % (desc.get(a, a), r['binary'], env or '-', r['fasm'], r['sdf'],
              r['npsdf'], r['fmax_last'], r['A6'], same(t, a)))
