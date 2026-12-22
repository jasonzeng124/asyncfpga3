#!/usr/bin/env python3
"""edgeself.py -- T268 audit: does edge_from.py (the campaign's edge replay) reproduce each reference's OWN edge from the
reference's OWN verdicts?  For every route of routes.tsv parts a b c v: GDIR = the source's g/ (file references: the
farm's verdict.txt / benchres.txt) or, for rows-only references, a scratch dir with one verdict.txt per rows.tsv line
(no benchres: lat_* then read NA, so only status / edge / first_fail / cyc_* are compared for those).  A route where the
replay of vvp's verdicts does not give vvp's result line means the comparator would call a perfect generator
DIFFERS / NO-CHECK (or the replay is not the search that ran).
usage: edgeself.py RESEARCH_DIR CLUSTER_RESULTS_DIR SCRATCH OUT.tsv"""
import os, re, subprocess, sys
RS, CR, SC, OUT = sys.argv[1:5]
EF = os.path.join(RS, 'research/data/speed/gen/suite/edge_from.py')
res = []
for l in open(os.path.join(RS, 'research/data/speed/gen/suite/routes.tsv')):
    if l.startswith('#') or not l.strip():
        continue
    f = l.rstrip('\n').split('\t')
    if f[1] not in ('a', 'b', 'c', 'v'):
        continue
    src = f[7].split(' (')[0]
    S = os.path.join(CR, src[len('origin/claude/cluster:results/'):]) if src.startswith('origin/') else os.path.join(RS, src)
    ref = os.path.join(RS, f[6])
    rows_only = 'verdict_md5 NONE' in open(ref).read()
    if rows_only:
        G = os.path.join(SC, 'edgeself_%s_%s' % (f[1], f[0]))
        os.makedirs(G, exist_ok=True)
        for x in open(os.path.join(S, 'rows.tsv')):
            y = x.rstrip('\n').split('\t')
            if len(y) >= 3:
                d = os.path.join(G, '%s_m%s' % (y[0], y[1]))
                os.makedirs(d, exist_ok=True)
                open(os.path.join(d, 'verdict.txt'), 'w').write(y[2] + '\n')
    else:
        G = os.path.join(S, 'g')
    out = subprocess.run([sys.executable, '-I', EF, ref, G], capture_output=True, text=True).stdout
    gl = dict(re.findall(r'(\w+)=(\S+)', ([x for x in out.splitlines() if x.startswith('gen ')] or [''])[0]))
    rl = dict(re.findall(r'(\w+)=(\S+)', ([x for x in out.splitlines() if x.startswith('ref ')] or [''])[0]))
    keys = ['status', 'edge', 'first_fail', 'cyc_ship', 'cyc_edge'] + ([] if rows_only else ['lat_ship', 'lat_edge', 'ratio'])
    bad = [k for k in keys if gl.get(k) != rl.get(k)]
    res.append([f[1], f[0], f[2], f[3], f[4], 'rows-only' if rows_only else 'files', 'ok' if not bad else 'MISMATCH:' + ','.join(
        '%s(replay %s ref %s)' % (k, gl.get(k), rl.get(k)) for k in bad), gl.get('need', '-')])
with open(OUT, 'w') as fo:
    fo.write('# part n kernel seed form ref_kind replay_of_vvp_verdicts_vs_vvp_result need\n')
    for r in res:
        fo.write('\t'.join(r) + '\n')
print(len(res), 'routes;', sum(1 for r in res if r[6] == 'ok'), 'replay = reference')
for r in res:
    if r[6] != 'ok':
        print(r)
