#!/usr/bin/env python3
"""run_wake_parity.py OUTDIR -- vvp's ICBUF wake order (bug 5). ONE net drives a RAMB18's CLK and EN through two
equal ICBUFs (both pins go through the RAM's XOR functor, so the RAM sees the order the two ICBUF threads ran in), with
the CLK ICBUF created first and the EN ICBUF created first, from a stimulus line and from a LUT. The net rises at its
2nd change and again at its 5th (0->1, 1->x, x->0, 0->1), so a fixed order cannot match both edges if vvp alternates.
Prints vvp's and gensim -faithful's SETUP (S) / HOLD (H) lines; SAME = both gensim modes match vvp. GP_GEN selects
the generator, as in harness.py."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from mknet import NL
from cases import St, ram_net, RAM_D
import harness
out = os.path.abspath(sys.argv[1])
NCS = []
os.makedirs(out, exist_ok=True)
for src in ('stim', 'lut'):
    for first in ('clk', 'en'):
        nl = NL()
        s = nl.ch(100)
        if src == 'lut':
            s = nl.lut(0xaaaaaaaaaaaaaaaa, [s, None, None, None, None, None], 876, T=[124, None, None, None, None, None], seed=5)
        elif src == 'mux':
            s = nl.mux(s, s, nl.ngnd, [876, 876, 0], T=(124, 124, 124))
        pins = [('CLKARDCLK', s), ('ENARDEN', s)]
        if first == 'en':
            pins.reverse()
        pins += [('RSTRAMARSTRAM', nl.ch(105)), ('WEA0', nl.ch(106)), ('ADDRARDADDR4', nl.ch(104))]
        ram_net(nl, dict(pins), sorted(RAM_D.items()), ic=500, stagger=False)
        st = St()
        for ch in (104, 106, 105, 100):
            st.s(1000, ch, 1 if ch == 104 else 0)
        t = 7000
        for v in (1, 2, 0, 1, 0):   # changes 2..6 of n5: 0->1 (2), 1->x (3), x->0 (4), 0->1 (5), 1->0 (6)
            st.s(t, 100, v); t += 6000
        b = os.path.join(out, '%s_%s' % (src, first)); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
        ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b, ncs=NCS)
        if not ok:
            print(src, first, 'BUILD', msg[:300], flush=True); continue
        r = harness.run(b, 'p', st.ev, t // 1000 + 3, gs_bins=['gensim'] + ['gensim_' + n for n in NCS])
        vl = [('S ' if 'SETUP' in l else 'H ') + l.split(' at ')[1].split(' ')[0] for l in r['vvp_out'].split('\n') if 'VIOLATION' in l]; gl = [('S ' if 'SETUP' in l else 'H ') + l.split(' at ')[1].split(' ')[0] for l in r['res']['gensim']['all']['gs_out'].split('\n') if 'VIOLATION' in l]
        print('%s_%s vvp %s gensim-all %s clean %s ' % (src, first, vl, gl, 'SAME' if harness.same(r) else 'DIFF') +
              ' '.join('%s=%s' % (n, 'same' if harness.same(r, 'gensim_' + n) else 'DIFF') for n in NCS), flush=True)
