#!/usr/bin/env python3
"""run_nc3.py OUTDIR -- the two queue-order controls on probes where only gensim -faithful is exact (gen_prim, second
helper): the default mode's ICBUF collapse already differs from vvp on lat0 / lutB probes (probes3.py), so a control is
judged on the -faithful traces + printed lines alone: caught = clean -faithful SAME as vvp and NC -faithful not."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import probes3, probes, harness
out = os.path.abspath(sys.argv[1])
NCS = ['nc_samp_inact', 'nc_fanout_rev', 'nc_ff_sr_order']
pairs = [('lat0', 'mux'), ('mux', 'lat0'), ('lat0', 'c4'), ('c4', 'lat0'), ('lat0', 'c4d'), ('c4d', 'lat0'),
         ('lut', 'lutB'), ('lutB', 'lut'), ('mux', 'muxB'), ('muxB', 'mux')]
os.makedirs(out, exist_ok=True)
def ok1(x): return x['nd'] == 0 and x['out_same'] and x['rc'] == 0
with open(os.path.join(out, 'nc3.jsonl'), 'a') as f:
    for kc, ka in pairs:
        for first in ('c', 'a'):
            nl, ev, tend = probes.probe(kc, ka, first, 'en')
            b = os.path.join(out, '%s_%s_%s' % (kc, ka, first)); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
            ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b, ncs=NCS)
            if not ok:
                print(kc, ka, first, 'BUILD', msg[:300], flush=True); continue
            r = harness.run(b, 'p', ev, tend, gs_bins=['gensim'] + ['gensim_' + n for n in NCS], modes=('all',))
            rec = dict(case='%s_%s_%s' % (kc, ka, first), clean_faithful=ok1(r['res']['gensim']['all']))
            for n in NCS:
                rec[n] = ok1(r['res']['gensim_' + n]['all'])
            f.write(json.dumps(rec) + '\n'); f.flush()
            print(rec['case'], 'clean-faithful', 'SAME' if rec['clean_faithful'] else 'DIFF',
                  ' '.join('%s=%s' % (n, 'same' if rec[n] else 'DIFF') for n in NCS), flush=True)
            for root, ds, fs in os.walk(b):
                for x in fs:
                    if x in ('run.vvp', 'delays.bin') or x.startswith('gensim') or x.endswith(('.c', '.vcd', '.tr')):
                        os.remove(os.path.join(root, x))
