#!/usr/bin/env python3
"""run_probes.py OUTDIR -- every (CLK source, ADDR source, creation order) probe: the RAM's verdict line per edge on
vvp and on gensim (default and -faithful)."""
import sys, os, subprocess, itertools
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import probes, harness
out = os.path.abspath(sys.argv[1]); det = sys.argv[2] if len(sys.argv) > 2 else 'addr'
rows = []
for kc, ka in itertools.product(probes.KINDS, probes.KINDS):
    for first in ('c', 'a'):
        if 'bufg' == kc == ka: continue
        nl, ev, tend = probes.probe(kc, ka, first, det)
        b = os.path.join(out, '%s_%s_%s' % (kc, ka, first))
        os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
        ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b)
        if not ok:
            print(kc, ka, first, 'BUILD', msg[:200]); continue
        r = harness.run(b, 'p', ev, tend, keep=True)
        def verdicts(s):
            key = 'ADDR' if det == 'addr' else ' EN '
            return ''.join('S' if 'SETUP VIOLATION' in l and key in l else 'H' if 'HOLD VIOLATION' in l and key in l else ''
                           for l in s.split('\n'))
        v = verdicts(r['vvp_out'])
        g = verdicts(r['res']['gensim']['n']['gs_out'])
        same = harness.same(r)
        print('%-5s %-5s %s vvp %-6s gensim %-6s %s' % (kc, ka, first, v, g, 'SAME' if same else 'DIFF'), flush=True)
