#!/usr/bin/env python3
"""run_nc2.py OUTDIR -- negative controls on the probes the first NC run (run_nc.py) lacked (gen_prim, second helper).
nc_samp_inact (FID_SAMPLE's #1 wake in the INACTIVE region) can only show when a sampler's #1 and another ACTIVE #1
of the same ps were armed in the other order: a latch whose copy delay is 0 (TCKQ = 1: `d <= #0 D`, a second NBA
batch of the same ps) arms its #1 AFTER a sampler armed from the first batch.  Source kind 'lat0' is that latch
(ICBUF 999 + 0 + #1 = the same 1000 ps as the other kinds); paired with every sampler kind, both creation orders.
A control is caught on a probe when the clean binary is SAME as vvp there and the NC binary is not."""
import sys, os, json, itertools
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import probes2, probes, harness          # probes2 adds c4d / c4m to probes.source

_src = probes.source
def source(nl, kind, chs, k):
    if kind == 'lat0':
        s = nl.ch(chs[k])
        return nl.lat(nl.nvcc, s, nl.nvcc, nl.ngnd, [0, 999, 0, 0], tckq=1), chs[k], 0
    return _src(nl, kind, chs, k)
probes.source = source

if __name__ == '__main__':
    out = os.path.abspath(sys.argv[1])
    ALLNC = [n for n in harness.NC if not n.endswith('_s3')]   # _s3: controls for the pre-stage-4 rt.c
    others = ('lut', 'mux', 'c4', 'celem', 'c4d', 'lat', 'stim', 'ff')
    pairs = [(a, b) for o in others for a, b in (('lat0', o), (o, 'lat0'))]
    os.makedirs(out, exist_ok=True)
    with open(os.path.join(out, 'nc2.jsonl'), 'a') as f:
        for kc, ka in pairs:
            for first in ('c', 'a'):
                nl, ev, tend = probes.probe(kc, ka, first, 'en')
                b = os.path.join(out, '%s_%s_%s' % (kc, ka, first)); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
                ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b, ncs=ALLNC)
                if not ok:
                    print(kc, ka, first, 'BUILD', msg[:300], flush=True); continue
                r = harness.run(b, 'p', ev, tend, gs_bins=['gensim'] + ['gensim_' + n for n in ALLNC])
                rec = dict(kind='probe', cls='order', case='%s_%s_%s' % (kc, ka, first), tag='p', clean=harness.same(r))
                for n in ALLNC:
                    rec[n] = harness.same(r, 'gensim_' + n)
                f.write(json.dumps(rec) + '\n'); f.flush()
                print('probe', kc, ka, first, 'clean', rec['clean'], ' '.join('%s=%s' % (n, 'same' if rec[n] else 'DIFF') for n in ALLNC), flush=True)
                for root, ds, fs in os.walk(b):
                    for x in fs:
                        if x in ('run.vvp', 'delays.bin') or x.startswith('gensim') or x.endswith(('.c', '.vcd', '.tr')):
                            os.remove(os.path.join(root, x))
