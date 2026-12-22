#!/usr/bin/env python3
"""effect.py -- what the resume gap can do to each table's geomean (ours / Dynamatic at the GLS edge).
Per table: the kernel's Dynamatic column = mean over its OK seeds of edge_ps x cycles / 1000 (checked against the
table_*.txt value); a resumed row's edge is replaced by edge_listed (every listed missing run FAILs) and by edge_worst
(every unrecorded run FAILs, followed; NA = no edge -> reported, not used); best-form tables take min(new x8 / p8, the
v30 form-matched row) for the same (kernel, seed).  The geomean over the table's kernels moves by the product of the
per-kernel ratio changes ^ (1 / n_kernels).
usage: python3 -I effect.py dyn_inventory.tsv RESEARCH_DATA/headline38
"""
import sys, os, re, math, collections

inv = [dict(zip(*[l.rstrip('\n').split('\t') for l in (open(sys.argv[1]).readline(),)] * 1, l.rstrip('\n').split('\t')))
       for l in open(sys.argv[1]).readlines()[1:]]
hdr = open(sys.argv[1]).readline().rstrip('\n').split('\t')
inv = [dict(zip(hdr, l.rstrip('\n').split('\t'))) for l in open(sys.argv[1]).readlines()[1:]]
H = sys.argv[2]


def tsv(name):
    L = open(os.path.join(H, name)).read().splitlines()
    h = L[0].split('\t')
    return [dict(zip(h, l.split('\t'))) for l in L[1:]]


def table_txt(name):
    out, gm, nk = {}, None, None
    for l in open(os.path.join(H, name)):
        m = re.match(r'\| (\w+) \| (\d+) / (\d+) \| (\d+) \| (\d+) \| \*\*([\d.]+)\*\*', l)
        if m:
            out[m.group(1)] = dict(ours=int(m.group(4)), dyn=int(m.group(5)), ratio=float(m.group(6)))
        m = re.search(r'geomean over (\d+) kernels.*?GLS edge: ([\d.]+)\*\*', l)
        if m:
            nk, gm = int(m.group(1)), float(m.group(2))
    return out, gm, nk


ALT = collections.defaultdict(list)     # other forms' rows for the best-form tables (v29 form, v30 best)
for name in ('dyn_v29s.tsv', 'dyn_v29best.tsv', 'dyn_v30s.tsv', 'dyn_v30best.tsv'):
    for r in tsv(name):
        if r['status'] == 'OK':
            ALT[(r['kernel'], r['seed'])].append((int(r['edge_ps']), int(r['cycles'])))
for tname, dname, best in (('table_v30s.txt', 'dyn_v30s.tsv', False), ('table_v30best.txt', 'dyn_v30best.tsv', True),
                           ('table_u8ms.txt', 'dyn_u8ms.tsv', False), ('table_u8mbest.txt', 'dyn_u8mbest.tsv', True)):
    kt, gm, nk = table_txt(tname)
    rows = tsv(dname)
    ch = {(d['kernel'], d['seed']): d for d in inv if d['table'] == dname and d['exact'] == 'False'}
    if not ch:
        continue
    print('== %s (geomean %.3f over %d kernels)' % (tname, gm, nk))
    logf = {'listed': 0.0, 'worst': 0.0}
    for k in sorted(set(c[0] for c in ch)):
        if k not in kt:
            print('  %s: not a table row' % k); continue
        seeds = [r for r in rows if r['kernel'] == k and r['status'] == 'OK']
        lat = {r['seed']: int(r['edge_ps']) * int(r['cycles']) / 1000.0 for r in seeds}
        mean0 = sum(lat.values()) / len(lat)
        note = '' if abs(mean0 - kt[k]['dyn']) <= 1 else ' (table Dynamatic %d != my mean %.0f over %d OK rows: seed set differs)' % (kt[k]['dyn'], mean0, len(lat))
        for mode in ('listed', 'worst'):
            new = dict(lat); na = []
            for (kk, sd), d in ch.items():
                if kk != k:
                    continue
                e = d['edge_' + mode]
                if e in ('NA', 'None', ''):
                    na.append(sd); continue
                x = int(e) * int(d['cycles']) / 1000.0
                if best:
                    others = [e2 * c2 / 1000.0 for e2, c2 in ALT[(k, sd)] if (str(e2), str(c2)) != (d['edge'], d['cycles'])]
                    if others:
                        x = min(x, min(others))
                new[sd] = x
            mean1 = sum(new.values()) / len(new)
            r0 = kt[k]['ours'] / mean0; r1 = kt[k]['ours'] / mean1
            logf[mode] += math.log(r1 / r0)
            print('  %-18s %-6s Dynamatic %.0f -> %.0f ns, ratio %.3f -> %.3f%s%s' % (
                k, mode, mean0, mean1, r0, r1, ('; seeds with NO edge in this bound: ' + ','.join(na)) if na else '', note if mode == 'listed' else ''))
    for mode in ('listed', 'worst'):
        print('  geomean %s bound: %.3f -> %.3f' % (mode, gm, gm * math.exp(logf[mode] / nk)))
