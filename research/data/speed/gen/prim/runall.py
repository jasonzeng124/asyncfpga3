#!/usr/bin/env python3
"""runall.py OUTDIR CLASS... [-j N] -- run the cases of each class (cases.py) on vvp and gensim, one JSON line per
stimulus in OUTDIR/results.jsonl; a differing stimulus keeps its traces (r_<tag>/)."""
import sys, os, json, time, traceback
from concurrent.futures import ProcessPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import cases, harness, cases_s5, cases_s6, cases_s7


def one_case(args):
    outdir, cls, idx = args
    c = cases.ALL[cls]()[idx]
    _, name, nl, stims = c
    bdir = os.path.join(outdir, cls, name)
    os.makedirs(bdir, exist_ok=True)
    nl.write(os.path.join(bdir, 'net.v'))
    t0 = time.time()
    ok, msg = harness.build(open(os.path.join(bdir, 'net.v')).read(), bdir)
    recs = []
    if not ok:
        recs.append(dict(cls=cls, case=name, tag='-', status='REFUSED' if 'refused' in msg else 'BUILD-FAIL', msg=msg[-400:]))
        return recs
    for tag, ev, tend, plus in stims:
        try:
            r = harness.run(bdir, tag, ev, tend, plus)
            same = harness.same(r)
            if not same:
                r = harness.run(bdir, tag, ev, tend, plus, keep=True)
            rec = dict(cls=cls, case=name, tag=tag, status='SAME' if same else 'DIFF', nev=len(ev), tend=tend, plus=plus,
                       n=r['res']['gensim']['n']['summ'], all=r['res']['gensim']['all']['summ'])
            if not same:
                rec['detail'] = {m: dict(diffs=x['diffs'], out_same=x['out_same'], rc=x['rc'], err=x['err'], gs_out=x['gs_out'][-300:])
                                 for m, x in r['res']['gensim'].items()}
                rec['vvp_out'] = r['vvp_out'][-300:]
        except Exception as e:
            rec = dict(cls=cls, case=name, tag=tag, status='ERROR', msg=traceback.format_exc()[-600:])
        recs.append(rec)
    recs.append(dict(cls=cls, case=name, tag='#time', sec=round(time.time() - t0, 1)))
    return recs


if __name__ == '__main__':
    outdir = os.path.abspath(sys.argv[1])
    a = sys.argv[2:]
    j = 2
    if '-j' in a:
        k = a.index('-j'); j = int(a[k + 1]); del a[k:k + 2]
    jobs = []
    for cls in a:
        n = len(cases.ALL[cls]())
        jobs += [(outdir, cls, i) for i in range(n)]
    os.makedirs(outdir, exist_ok=True)
    with ProcessPoolExecutor(j) as ex, open(os.path.join(outdir, 'results.jsonl'), 'a') as f:
        for recs in ex.map(one_case, jobs):
            for r in recs:
                f.write(json.dumps(r) + '\n')
                if r['tag'] != '#time':
                    print('%-9s %-24s %-12s %s %s' % (r['cls'], r['case'], r['tag'], r['status'], r.get('n', r.get('msg', ''))[:140]), flush=True)
            f.flush()
