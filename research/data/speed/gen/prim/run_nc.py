#!/usr/bin/env python3
"""run_nc.py OUTDIR -- the negative controls: each NC is a patched copy of rt.c (harness.NC); run on the cases and
ordering probes listed below, on the same stimuli as the clean binary.  A control is caught on a stimulus when the
clean binary is SAME as vvp there and the NC binary is not."""
import sys, os, json, itertools, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import cases, harness, probes
out = os.path.abspath(sys.argv[1])
ALLNC = [n for n in harness.NC if not n.endswith('_s3')]   # _s3: controls for the pre-stage-4 rt.c
PLAN = [('lut', 'lut6_rand'), ('lut', 'celem6'), ('lut', 'lutlatch'), ('mux', 'f7f8'), ('carry4', 'c4_all'), ('ff', 'fdre_sdf'),
        ('ff', 'fdce_sdf'), ('latch', 'ldce_g1'), ('ramb18', 'ramb18_a'), ('mixed', 'mixed0'), ('mixed', 'mixed3')]
def slim(b):     # keep the netlist and stimuli, not the binaries (the shared file system's quota)
    for root, ds, fs in os.walk(b):
        for x in fs:
            if x in ('run.vvp', 'delays.bin') or x.startswith('gensim') or x.endswith('.c'):
                os.remove(os.path.join(root, x))
bycase = {}
for cls, name in PLAN:
    for c in cases.ALL[cls]():
        if c[1] == name:
            bycase[(cls, name)] = c
os.makedirs(out, exist_ok=True)
with open(os.path.join(out, 'nc.jsonl'), 'a') as f:
    for (cls, name), (_, _, nl, stims) in bycase.items():
        b = os.path.join(out, cls, name); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
        ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b, ncs=ALLNC)
        if not ok:
            print(cls, name, 'BUILD', msg[:300], flush=True); continue
        for tag, ev, tend, plus in stims:
            r = harness.run(b, tag, ev, tend, plus, gs_bins=['gensim'] + ['gensim_' + n for n in ALLNC])
            rec = dict(kind='case', cls=cls, case=name, tag=tag, clean=harness.same(r))
            for n in ALLNC:
                rec[n] = harness.same(r, 'gensim_' + n)
                d = r['res']['gensim_' + n]['n']
                rec[n + '_first'] = (d['diffs'][:1], d['out_same'])
            f.write(json.dumps(rec) + '\n'); f.flush()
            print(cls, name, tag, 'clean', rec['clean'], ' '.join('%s=%s' % (n, 'same' if rec[n] else 'DIFF') for n in ALLNC), flush=True)
        slim(b)
    for kc, ka in itertools.product(probes.KINDS, probes.KINDS):
        if 'bufg' == kc == ka:
            continue
        nl, ev, tend = probes.probe(kc, ka, 'c', 'en')
        b = os.path.join(out, 'probe_en', '%s_%s' % (kc, ka)); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
        ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b, ncs=ALLNC)
        if not ok:
            print('probe', kc, ka, 'BUILD', msg[:300], flush=True); continue
        r = harness.run(b, 'p', ev, tend, gs_bins=['gensim'] + ['gensim_' + n for n in ALLNC])
        rec = dict(kind='probe', cls='order', case='%s_%s' % (kc, ka), tag='p', clean=harness.same(r))
        for n in ALLNC:
            rec[n] = harness.same(r, 'gensim_' + n)
        f.write(json.dumps(rec) + '\n'); f.flush()
        print('probe', kc, ka, 'clean', rec['clean'], ' '.join('%s=%s' % (n, 'same' if rec[n] else 'DIFF') for n in ALLNC), flush=True)
        slim(b)
