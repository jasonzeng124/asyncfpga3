#!/usr/bin/env python3
"""probes4.py OUTDIR [pairs] -- LUT mux-tree depth probes (gen_prim, second helper).  FID_LUT6's f6 is a chain of vvp
.functors (`u5 = a6 ? INIT[63:32] : INIT[31:0]`, .part selects, one MUXZ per level, `f6 = a1 ? u1[1] : u1[0]`): a copy
change on A6 reaches FID_SAMPLE many ACTIVE hops later than one on A1; gensim's lut_cp evaluates the tree at once.
Kinds: lut6 = LUT with O6 = A6 driven on A6 (ICBUF 876 + arc 124); lut3 = O6 = A3 on A3; plus probes.py's kinds."""
import sys, os
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import probes3, probes, harness

_src = probes.source
A6 = 0xFFFFFFFF00000000
A3 = sum(1 << i for i in range(64) if (i >> 2) & 1)
def source(nl, kind, chs, k):
    if kind in ('lut6', 'lut3'):
        s = nl.ch(chs[k])
        pin = 5 if kind == 'lut6' else 2
        pins = [None] * 6; pins[pin] = s
        T = [None] * 6; T[pin] = 124
        return nl.lut(A6 if kind == 'lut6' else A3, pins, 876, T=T, seed=11 + k), chs[k], 0
    return _src(nl, kind, chs, k)
probes.source = source

if __name__ == '__main__':
    out = os.path.abspath(sys.argv[1])
    pairs = [tuple(p.split(',')) for p in sys.argv[2:]] or [('lut', 'lut6'), ('lut6', 'lut'), ('lut', 'lut3'), ('lut3', 'lut6')]
    def v(s): return ''.join('S' if 'SETUP' in l else 'H' if 'HOLD' in l else '' for l in s.split('\n') if ' EN ' in l)
    for kc, ka in pairs:
        for first in ('c', 'a'):
            nl, ev, tend = probes.probe(kc, ka, first, 'en')
            b = os.path.join(out, '%s_%s_%s' % (kc, ka, first)); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
            ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b)
            if not ok:
                print(kc, ka, first, 'BUILD', msg[:200], flush=True); continue
            r = harness.run(b, 'p', ev, tend)
            print('%-5s %-5s %s vvp %-5s gensim %-5s faithful %-5s %s' % (kc, ka, first, v(r['vvp_out']), v(r['res']['gensim']['n']['gs_out']),
                  v(r['res']['gensim']['all']['gs_out']), 'SAME' if harness.same(r) else 'DIFF'), flush=True)
            for root, ds, fs in os.walk(b):
                for x in fs:
                    if x in ('run.vvp', 'delays.bin') or x.startswith('gensim') or x.endswith(('.c', '.vcd', '.tr')):
                        os.remove(os.path.join(root, x))
