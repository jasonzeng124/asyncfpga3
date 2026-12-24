#!/usr/bin/env python3
"""edge_sim.py SWEEP_SORTED.tsv EDGE.txt [J...] -- research/tools/dyn38/edge38.sh's search (ladder A in batches of J,
2.0 / 3.0 x STA, the refinement loop, the 0.5 x STA control) replayed with a reference's own verdicts as the oracle.
edge38.sh runs the ladder J = DYN38_J periods at a time and stops after the first batch with a failure, so WHICH rows a
search runs depends on J (the request's JOBS), which the farm did not record.  For each J tried (default 4 8 2 1 3 5 6 7)
this prints "J n_rows match|needs-row P_M|differs": match = the search with that J runs exactly the reference's rows.
The first line is "jref J" (the first J that matches, else "jref none").  A deterministic search on the same verdicts:
if the generator's verdicts equal the reference's, edge38.sh with DYN38_J = jref runs the same rows."""
import sys, collections

def load(p):
    ok = {}
    for l in open(p):
        f = l.rstrip('\n').split('\t')
        if len(f) >= 3:
            ok[(int(f[0]), int(f[1]))] = (f[2] == 'PASS')
    return ok

def search(ref, mb, J):
    per = lambda x: int(round(mb * float(x) / 10.0)) * 10
    A = [per(x) for x in ['1.5', '1.4', '1.3', '1.2', '1.1', '1.0'] + ['%.2f' % (0.98 - 0.02 * i) for i in range(20)] + ['0.55', '0.50']]
    NEG = per('0.50')
    run = {}
    def sw(ms, ps):
        for p in ps:
            if (p, ms) not in ref:
                raise KeyError('%d_%d' % (p, ms))
            run[(p, ms)] = ref[(p, ms)]
    untested = lambda ms, ps: [p for p in ps if (p, ms) not in run]
    failed_any = lambda ps: any(not v for (p, m), v in run.items() if p in ps)
    not_failed = lambda ps: [p for p in ps if not failed_any([p])]
    def edge_of():
        ok = collections.defaultdict(lambda: True)
        for (p, m), v in run.items():
            ok[p] = ok[p] and v
        edge = ff = None
        for p in sorted(ok, reverse=True):
            if ok[p]:
                edge = p
            else:
                ff = p
                break
        return edge, ff
    i = 0
    while i < len(A):
        batch = A[i:i + J]; i += J
        u = untested(0, batch)
        if u:
            sw(0, u)
        if failed_any(batch):
            break
    eA, fA = edge_of()
    if eA is None:
        for x in ('2.0', '3.0'):
            p = per(x); sw(0, untested(0, [p]))
            if not failed_any([p]):
                break
        eA, fA = edge_of()
    if eA is None:
        return set(run)
    for it in range(12):
        E, FF = edge_of()
        if E is None:
            break
        Bp = ([p for p in range(FF + 25, E, 25)] if FF is not None else []) + [E]
        todo = 0
        for ms in (0, 1, 2):
            u = untested(ms, not_failed(Bp))
            if not u:
                continue
            todo = 1; sw(ms, u)
        if not todo:
            break
    E, FF = edge_of()
    if E is None:
        return set(run)
    sw(0, untested(0, [NEG]))
    return set(run)

ref = load(sys.argv[1])
row = open(sys.argv[2]).read().rstrip('\n').split('\n')[-1].split('\t')
mb = float(row[6])
Js = [int(x) for x in sys.argv[3:]] or [4, 8, 2, 1, 3, 5, 6, 7]
res, jref = [], None
for J in Js:
    try:
        s = search(ref, mb, J)
        r = 'match' if s == set(ref) else 'differs(ref-only %d, sim-only %d)' % (len(set(ref) - s), len(s - set(ref)))
    except KeyError as e:
        s, r = set(), 'needs-row-%s' % e.args[0]
    if r == 'match' and jref is None:
        jref = J
    res.append('%d %d %s' % (J, len(s), r))
print('jref %s' % (jref if jref is not None else 'none'))
print('\n'.join(res))
