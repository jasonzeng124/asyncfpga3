#!/usr/bin/env python3
"""probes3.py OUTDIR [pairs...] -- ICBUF-collapse ordering probes (gen_prim, second helper).  gensim's default mode
collapses an ICBUF (`w <= #D I`) and its reader's pin copy (`cp <= #(d) w`) into one NBA scheduled when I changes; vvp
schedules the copy when w changes, D later, so same-ps copies from different nets land in another order, and a copy with
d = 0 lands in the NEXT NBA round of that ps in vvp but in the first one in gensim.  Kinds (all 1000 ps after their
channel, like probes.py's):  lutB = LUT, ICBUF 376 + arc 624;  muxB = SELMUX2_1, ICBUF 376 + arcs 624;
lat0 = latch with TCKQ 1 (copy delay 0), ICBUF 999.  -> per probe: vvp / gensim default / gensim -faithful verdicts."""
import sys, os, itertools
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import run_nc2, probes, harness          # run_nc2 adds lat0, probes2 c4d / c4m

_src = probes.source
def source(nl, kind, chs, k):
    s = None
    if kind == 'lutB':
        s = nl.ch(chs[k])
        return nl.lut(0xaaaaaaaaaaaaaaaa, [s, None, None, None, None, None], 376, T=[624, None, None, None, None, None], seed=7 + k), chs[k], 0
    if kind == 'muxB':
        s = nl.ch(chs[k])
        return nl.mux(s, s, nl.ngnd, [376, 376, 0], T=(624, 624, 624)), chs[k], 0
    return _src(nl, kind, chs, k)
probes.source = source

if __name__ == '__main__':
    out = os.path.abspath(sys.argv[1])
    pairs = [tuple(p.split(',')) for p in sys.argv[2:]] or \
        [('lut', 'lutB'), ('lutB', 'lut'), ('mux', 'muxB'), ('muxB', 'mux'), ('lut', 'muxB'), ('muxB', 'lut'),
         ('lutB', 'mux'), ('mux', 'lutB'), ('lat', 'lutB'), ('lutB', 'lat'), ('lat0', 'mux'), ('mux', 'lat0'),
         ('lat0', 'c4'), ('c4', 'lat0'), ('lat0', 'stim'), ('stim', 'lat0')]
    key = ' EN '
    def v(s): return ''.join('S' if 'SETUP' in l else 'H' if 'HOLD' in l else '' for l in s.split('\n') if key in l)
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
