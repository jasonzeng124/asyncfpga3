#!/usr/bin/env python3
"""replay_all.py -- replay every indexed source (index.py's JSON) against its own recorded rows with search38.py.

For each source with an edge38 row and sweep rows:
  J_rec    the J the record implies: farm (and farm copies with a log.txt): the last start's cpus (= $JOBS = DYN38_J);
           local runs: 4 (job_dyn.sh's JOBS=4; the p8 runner is not committed)
  J_ok     every J in 1..16 whose ladder phase asks for exactly the recorded ladder rows (no missing ladder run, no
           unrequested recorded ladder point at META 0)
  J_use    J_rec if in J_ok, else min(J_ok), else J_rec.   (EDGE does not depend on J: J only changes which ladder points
           below the first failing batch are run.)
  exact    replay at J_use with missing runs = PASS needs no unrecorded run, uses every recorded row, and gives the
           recorded EDGE / FIRST_FAIL / runs / sim_wall_s (edge38.sh's awk sum)
  missing  runs the uninterrupted search asks for that are not recorded (missing taken as PASS, search followed)
  edge_pass      EDGE if every missing run PASSes
  edge_listed    EDGE if every listed missing run FAILs and any further unrecorded run the search then asks for PASSes
  edge_worst     EDGE if every unrecorded run the search asks for FAILs, followed to the end (the brief's worst case)
  singles        per missing run: EDGE if only that run FAILs
usage: python3 -I replay_all.py sources.json out.json
"""
import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from search38 import replay, per, LADDER_X, awk_wall

S = json.load(open(sys.argv[1]))
out = []


def table_of(rows):
    t, dup, conflict = {}, 0, []
    for f in rows:
        k = (int(f[0]), int(f[1]))
        v = f[2]
        if k in t:
            dup += 1
            if t[k] != v:
                conflict.append(k)
            if v != 'PASS':
                t[k] = v
        else:
            t[k] = v
    return t, dup, conflict


def ladder_check(mb, J, tab):
    rp = replay(mb, J, tab, 'PASS')
    lad_req = [(p, ms) for ph, ms, ps in rp['search'].calls if ph.startswith('ladder') for p in ps]
    lm = [k for k in lad_req if k not in tab]
    A = set(per(mb, x) for x in LADDER_X) | {per(mb, '2.0'), per(mb, '3.0')}
    le = [k for k in rp['extras'] if k[1] == 0 and k[0] in A]
    return lm, le


def one(mb, J, tab, rows, rec):
    rp = replay(mb, J, tab, 'PASS')
    rw = replay(mb, J, tab, 'FAIL')
    r = rp['result']
    wall = awk_wall(['\t'.join(f) for f in rows])
    ff = r.get('ff')
    ok = (not rp['missing'] and not rp['extras'] and str(r.get('edge')) == rec['edge_ps'] and
          str(ff if ff is not None else 'NA') == rec['first_fail_ps'] and
          str(r.get('runs')) == rec['runs'] and str(wall) == rec['sim_wall_s'])
    rl = replay(mb, J, tab, 'PASS', fail_set=rp['missing'])
    singles = []
    for m in rp['missing']:
        r1 = replay(mb, J, tab, 'PASS', fail_set=[m])['result']
        singles.append((m, r1.get('edge'), r1.get('ff')))
    miss_set = set(map(tuple, rp['missing']))
    return dict(J=J, exact=ok, missing=rp['missing'], extras=rp['extras'], edge_pass=r.get('edge'), ff_pass=ff,
                runs_pass=r.get('runs'), status_pass=r.get('status'),
                edge_listed=rl['result'].get('edge'), ff_listed=rl['result'].get('ff'),
                more_after_listed=[m for m in rl['missing'] if tuple(m) not in miss_set],
                edge_worst=rw['result'].get('edge'), ff_worst=rw['result'].get('ff'), status_worst=rw['result'].get('status'),
                n_unrec_worst=len(rw['missing']), singles=singles, wall=wall, eA=rp['search'].eA, fA=rp['search'].fA,
                conv=getattr(rp['search'], 'conv', None),
                calls=[(c[0], c[1], c[2]) for c in rp['search'].calls],
                missing_phase=[(ph, ms, p) for ph, ms, ps in rp['search'].calls for p in ps if (p, ms) in miss_set])


for s in S:
    e, rows = s.get('edge'), s.get('sweep')
    if not e or not rows or s.get('ladder') is None:
        continue
    if e['edge_ps'] == 'NA':
        continue
    tab, dup, conflict = table_of(rows)
    cp = (s.get('log') or {}).get('cpus') or []
    Jrec = cp[-1] if cp else 4
    mb = e['sta_meas_gls_ps']
    J_ok = [J for J in range(1, 17) if ladder_check(mb, J, tab) == ([], [])]
    pref = [Jrec] + ([2] if s["kind"] == "local" else [])   # the p8 local runner (not committed) fits J = 2
    J_use = next((J for J in pref if J in J_ok), min(J_ok) if J_ok else Jrec)
    res = dict(src=s['src'], kind=s['kind'], kernel=e['kernel'], seed=e['seed'], nrows=len(rows), dup=dup, conflict=conflict,
               Jrec=Jrec, J_ok=J_ok, cpus=cp)
    a = one(mb, J_use, tab, rows, e)
    res.update(a)
    lad = s['ladder']
    res['ladder_rec'] = lad
    res['ladder_match'] = (str(a['eA']) == lad['eA'] and str(a['fA'] if a['fA'] is not None else 'NA') == lad['fA'])
    res['conv_match'] = (str(a['conv']) == lad['conv'])
    out.append(res)

json.dump(out, open(sys.argv[2], 'w'))
n = len(out); ex = sum(1 for r in out if r['exact'])
print('replayed', n, 'exact', ex, '; exact at J_rec', sum(1 for r in out if r['exact'] and r['J'] == r['Jrec']))
for r in out:
    if not r['exact'] or r['J'] != r['Jrec'] or not r['ladder_match'] or not r['conv_match']:
        print('%-50s %-18s s%s J_rec %s J_ok %s used %s exact %s miss %d extra %d ladder_match %s conv_match %s edge rec/pass/listed/worst %s/%s/%s/%s' % (
            r['src'], r['kernel'], r['seed'], r['Jrec'], r['J_ok'][:6], r['J'], r['exact'], len(r['missing']), len(r['extras']),
            r['ladder_match'], r['conv_match'], r['ladder_rec']['E'], r['edge_pass'], r['edge_listed'], r['edge_worst']))
