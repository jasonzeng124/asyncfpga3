#!/usr/bin/env python3
"""edge_from.py REF GDIR -- edge_task.sh's search, replayed on the generated simulator's verdicts.
REF: the task's reference (mkref.py); GDIR/<rung>_m<k>/verdict.txt and benchres.txt: gs_task.sh's runs.
The chain is the judged rungs in edge_task.sh's order (ship ke ke1 d1 d2 ... all1; a rung it dropped as equal to the
one above is never judged).  EDGE = the lowest rung passing META 0, 1 and 2 above the first META-0 failure, as
edge_task.sh.  A verdict the search needs that gs_task.sh has no run for (the reference never judged that rung / META)
makes the edge INCOMPLETE.  Prints `edge=.. first_fail=.. status=.. lat_ship=.. lat_edge=.. ratio=.. cyc_ship=..
cyc_edge=..` from the generator's runs, then `ref ...` and `edge_same=yes|no`."""
import os, re, sys
ref, gd = sys.argv[1], sys.argv[2]
R = open(ref).read().splitlines()
res = dict(re.findall(r'(\w+)=(\S+)', ([l for l in R if l.startswith('result ')] or ['result '])[0]))
judged = []
for l in R:
    if l.startswith('row\t'):
        r = l.split('\t')[1]
        if r not in judged:
            judged.append(r)
def key(r):
    if r == 'ship': return (0, 0)
    if r == 'ke': return (1, 0)
    if r == 'ke1': return (2, 0)
    m = re.match(r'd(\d+)$', r)
    if m: return (3, int(m.group(1)))
    if r == 'all1': return (9, 0)
    return (5, 0)
L = sorted(judged, key=key)
def verdict(r, m):
    p = os.path.join(gd, '%s_m%d' % (r, m), 'verdict.txt')
    return open(p).readline().strip() if os.path.exists(p) else None
class Incomplete(Exception):
    pass
def passes(r, m):
    v = verdict(r, m)
    if v is None:
        raise Incomplete('%s META %d' % (r, m))
    return v.startswith('PASS ')
def latsum(r, m=0):
    p = os.path.join(gd, '%s_m%d' % (r, m), 'benchres.txt')
    if not os.path.exists(p): return 'NA'
    per = {}
    for l in open(p):
        d = dict(re.findall(r"(\w+)=(\S+)", l))
        if l.startswith("BENCHRES") and "batch" in d and "latmin" in d:
            per[int(d["batch"])] = int(d["latmin"]) * 12
    return str(sum(per.values())) if per else 'NA'
def cyc(r, m=0):
    v = verdict(r, m) or ''
    m_ = re.search(r' cycles (\d+)', v)
    return m_.group(1) if m_ else ''
out = {}
try:
    if not passes('ship', 0):
        out = dict(status='SHIP-FAILED')
    else:
        ff = None
        for i in range(1, len(L)):
            if not passes(L[i], 0):
                ff = i; break
        if ff is None and L[-1] != 'all1' and res.get('status') != 'EDGE-AT-FLOOR':
            raise Incomplete('below %s (no failing rung among the judged ones)' % L[-1])
        c = (ff if ff is not None else len(L)) - 1
        while c >= 0:
            if passes(L[c], 1) and passes(L[c], 2):
                break
            c -= 1
        if c < 0:
            out = dict(status='SHIP-META-FAILED')
        else:
            E = L[c]; F = L[c + 1] if c + 1 < len(L) else 'none'
            st = 'EDGE-AT-FLOOR' if ff is None and F == 'none' else 'EDGE'
            ls, le = latsum('ship'), latsum(E)
            rt = '%.4f' % (float(le) / float(ls)) if ls not in ('NA', '0') and le != 'NA' else 'NA'
            out = dict(status=st, edge=E, first_fail=F, lat_ship=ls, lat_edge=le, ratio=rt, cyc_ship=cyc('ship'), cyc_edge=cyc(E))
except Incomplete as e:
    out = dict(status='INCOMPLETE', need=str(e).replace(' ', '_'))
ks = ['status', 'edge', 'first_fail', 'lat_ship', 'lat_edge', 'ratio', 'cyc_ship', 'cyc_edge']
print('gen ' + ' '.join('%s=%s' % (k, out.get(k, 'NA')) for k in ks + (['need'] if 'need' in out else [])))
print('ref ' + ' '.join('%s=%s' % (k, res.get(k, 'NA')) for k in ks))
same = all(out.get(k, 'NA') == res.get(k, 'NA') for k in ks)
print('edge_same=%s' % ('incomplete' if out.get('status') == 'INCOMPLETE' else 'yes' if same else 'no'))
