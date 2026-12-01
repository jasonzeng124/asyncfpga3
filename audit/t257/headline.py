#!/usr/bin/env python3
"""T257 (audit, own code): research's headline of 2026-12-01 20:20 UTC (0a1b35a948, research/data/fifteen/README.md and
research/data/suite/headline_v16/) from the farm's raw result lines at the claude/cluster commit it names (16b06e49eb).
For flows v14 / v15 / v16: the BASE flow's parts only (suite13t_s5a_v1X_<n><a|b> with _dsp / _pr / _rN resumes; not the
A/B arms v14tp / v14ps / v14st2 / v14fc8 / v15u2), ordered base -> _dsp/_pr -> _r1 -> _r1b -> _r2; then
  (1) the audit's kept routes (PASS, rule=clean, numeric P / P_slowmax / P_meas, as research's results_to_rows) against
      research's v1X_rows.tsv, route by route; a research row not in the base flow is looked up in every part;
  (2) audit/tools/own_corner_ratio.py on the same ordered parts (Dynamatic side: the audit's own STA, T187), its
      per-kernel ratios and geomeans; and the geomeans over research's common kernel list.
usage: headline.py CLUSTER_REF WORKDIR(with research's files) OUTDIR"""
import re, subprocess, sys, math, statistics as st, os
ref, W, O = sys.argv[1], sys.argv[2], sys.argv[3]
def git(*a): return subprocess.run(['git', '-C', '/tmp/bot/repo'] + list(a), capture_output=True, text=True).stdout
allp = git('ls-tree', '--name-only', ref + ':results').split()
def rank(p):
    m = re.search(r'_(dsp|pr|r(\d+)(b?))$', p)
    if not m: return (0, 0)
    if m.group(1) in ('dsp', 'pr'): return (1, 0)
    return (2 + int(m.group(2)), 1 if m.group(3) else 0)
def base(p): return re.sub(r'_(dsp|pr|r\d+b?)$', '', p)
cache = {}
def lines(p):
    if p not in cache:
        out = {}
        for t in git('ls-tree', '--name-only', '%s:results/%s' % (ref, p)).split():
            l = git('show', '%s:results/%s/%s/result.txt' % (ref, p, t)).split('\n')[0]; w = l.split()
            if len(w) >= 3 and 'status=' in l: out[(w[0], w[1])] = l
        cache[p] = out
    return cache[p]
def kept_of(l):
    kv = dict(re.findall(r'(\w+)=(\S+)', l))
    if kv.get('status') != 'PASS' or kv.get('rule') != 'clean' or not all(kv.get(f, '').isdigit() for f in ('P', 'P_slowmax', 'P_meas')): return None
    return (int(kv['P']), int(kv['P_slowmax']), int(kv['P_meas']))
common = [x.strip() for x in open(os.path.join(W, 'common.txt')) if x.strip() and not x.startswith('#')]
print('research common list: %d names' % len(common))
gm = lambda v: math.exp(sum(map(math.log, v)) / len(v))
per = {}
for v in ('v14', 'v15', 'v16'):
    ps = sorted([p for p in allp if re.fullmatch(r'suite13t_s5a_%s_\d[ab](_dsp|_pr|_r\d+b?)?' % v, p)], key=lambda p: (base(p), rank(p)))
    best = {}
    for p in ps:
        for k, l in lines(p).items(): best[k] = (l, p)
    mine = {k: kept_of(l) for k, (l, p) in best.items() if kept_of(l)}
    theirs = {}
    for l in open(os.path.join(W, '%s_rows.tsv' % v)):
        f = l.rstrip('\n').split('\t')
        if len(f) < 6 or not f[2].isdigit(): continue
        theirs[(f[0], f[1])] = (int(f[2]), int(f[4].split('=')[1]), int(f[5].split('=')[1]))
    only_m = sorted(set(mine) - set(theirs)); only_t = sorted(set(theirs) - set(mine))
    diff = sorted(k for k in set(mine) & set(theirs) if mine[k] != theirs[k])
    print('\n== %s: %d parts (%s .. %s); best lines %d; audit kept %d; research rows %d; only audit %d, only research %d, value differences %d' % (v, len(ps), ps[0], ps[-1], len(best), len(mine), len(theirs), len(only_m), len(only_t), len(diff)))
    for k in only_m: print('   only audit: %s s%s %s (%s)' % (k[0], k[1], mine[k], best[k][1]))
    for k in only_t + diff:
        src = [p for p in allp if k in lines(p) and kept_of(lines(p)[k]) == theirs[k]] if True else []
        print('   research row %s s%s %s; audit %s (%s); research value found in parts: %s' % (k[0], k[1], theirs[k], mine.get(k), best.get(k, ('', '-'))[1], src))
    r = subprocess.run(['python3', '-I', '/tmp/bot/repo/audit/tools/own_corner_ratio.py', '--commit', ref, '--parts', ','.join(ps), '--t187', '/tmp/bot/repo/audit/t187/t187_summary.tsv', '--ref', os.path.join(W, 'dynamatic_ref.tsv')], capture_output=True, text=True)
    open(os.path.join(O, 'own_%s.txt' % v), 'w').write(r.stdout + '\n# left out (stderr)\n' + r.stderr)
    per[v] = {}
    for l in r.stdout.split('\n'):
        f = l.split('\t')
        if len(f) == 11 and f[0] != 'kernel': per[v][f[0]] = (float(f[8]), float(f[9]), float(f[10]))
    print('   own_corner_ratio: ' + ' | '.join(x for x in r.stdout.split('\n') if x.startswith('routes kept') or x.startswith('geomean')))
# v10 per kernel from research's corner README table (T200: every entry = the audit's own data)
per['v10'] = {}
for l in open(os.path.join(W, 'v10_corner_readme.md')):
    c = [x.strip() for x in l.split('|')]
    if len(c) >= 10 and re.match(r'^[a-z_0-9]+$', c[1] or '') and re.match(r'^[0-9.]+$', c[7] or ''):
        per['v10'][c[1]] = (float(c[9]), float(c[8]), float(c[7]))   # flow, meas, slowmax
print('\nv10 kernels parsed from research/data/corner/README.md: %d' % len(per['v10']))
for name, ks in (('research common list', common), ('own common (ratio in all four)', sorted(set.intersection(*[set(per[v]) for v in per])))):
    print('\n%s: %d kernels' % (name, len(ks)))
    for v in ('v10', 'v14', 'v15', 'v16'):
        have = [k for k in ks if k in per[v]]; miss = [k for k in ks if k not in per[v]]
        if not have: continue
        print('  %s over %d: flow %.3f  meas %.3f  slowmax %.3f%s' % (v, len(have), gm([per[v][k][0] for k in have]), gm([per[v][k][1] for k in have]), gm([per[v][k][2] for k in have]), ('   missing: %s' % miss) if miss else ''))
