#!/usr/bin/env python3
"""probes2.py OUTDIR [det] [GP_GEN env] -- functor-depth ordering probes (gen_prim, second helper): probes.py's
detector with two more source kinds whose output change reaches FID_SAMPLE through several vvp .functor hops:
  c4d  = CARRY4 CO3 driven from CIN with S0..S3 = 1, DI = 0, CYINIT = 0 (cin|cyinit, then 4 MUXZ: 5 active hops)
  c4m  = CARRY4 CO1 driven from S0 with S1 = 1, CIN = 1, DI = 0 (2 MUXZ hops)
paired with every probes.py kind in both creation orders."""
import sys, os, itertools
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import probes, harness

_src = probes.source
def source(nl, kind, chs, k):
    if kind == 'c4d':
        s = nl.ch(chs[k])
        ins = {'CIN': s, 'CYINIT': nl.ngnd, 'S0': nl.nvcc, 'S1': nl.nvcc, 'S2': nl.nvcc, 'S3': nl.nvcc,
               'DI0': nl.ngnd, 'DI1': nl.ngnd, 'DI2': nl.ngnd, 'DI3': nl.ngnd}
        d = {p: 0 for p in ins}; d['CIN'] = 876
        return nl.carry4(ins, d, arcs={'TCINCO3': 124}, outs=('CO3',))['CO3'], chs[k], 0
    if kind == 'c4m':
        s = nl.ch(chs[k])
        ins = {'CIN': nl.nvcc, 'CYINIT': nl.ngnd, 'S0': s, 'S1': nl.nvcc, 'DI0': nl.ngnd, 'DI1': nl.ngnd}
        d = {p: 0 for p in ins}; d['S0'] = 876
        return nl.carry4(ins, d, arcs={'TS0CO1': 124}, outs=('CO1',))['CO1'], chs[k], 0
    return _src(nl, kind, chs, k)
probes.source = source

if __name__ == '__main__':
    out = os.path.abspath(sys.argv[1]); det = sys.argv[2] if len(sys.argv) > 2 else 'en'
    new = ('c4d', 'c4m')
    pairs = [(a, b) for a, b in itertools.product(new + probes.KINDS, new + probes.KINDS) if (a in new or b in new) and not (a == b == 'bufg')]
    for kc, ka in pairs:
        for first in ('c', 'a'):
            nl, ev, tend = probes.probe(kc, ka, first, det)
            b = os.path.join(out, '%s_%s_%s' % (kc, ka, first))
            os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
            ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b)
            if not ok:
                print(kc, ka, first, 'BUILD', msg[:200], flush=True); continue
            r = harness.run(b, 'p', ev, tend)
            key = 'ADDR' if det == 'addr' else ' EN '
            def verdicts(s):
                return ''.join('S' if 'SETUP VIOLATION' in l and key in l else 'H' if 'HOLD VIOLATION' in l and key in l else ''
                               for l in s.split('\n'))
            print('%-5s %-5s %s vvp %-6s gensim %-6s %s' % (kc, ka, first, verdicts(r['vvp_out']),
                  verdicts(r['res']['gensim']['n']['gs_out']), 'SAME' if harness.same(r) else 'DIFF'), flush=True)
            for root, ds, fs in os.walk(b):          # keep the netlist, not the binaries
                for x in fs:
                    if x in ('run.vvp', 'delays.bin') or x.startswith('gensim') or x.endswith(('.c', '.vcd', '.tr')):
                        os.remove(os.path.join(root, x))
