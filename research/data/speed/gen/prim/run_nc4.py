#!/usr/bin/env python3
"""run_nc4.py OUTDIR -- nc_fanout_rev on its own: ONE net drives a RAMB18's CLK and EN through two equal ICBUFs (both
behind XOR functors, so the two ICBUF threads' order is the order the RAM sees); creation order CLK-first and EN-first,
and the same with a LUT source and with a stimulus line. Caught = clean SAME as vvp (both modes) and NC not."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from mknet import NL
from cases import St, ram_net, RAM_D
import harness
out = os.path.abspath(sys.argv[1])
NCS = ['nc_fanout_rev', 'nc_samp_inact', 'nc_ff_sr_order']
os.makedirs(out, exist_ok=True)
for src in ('stim', 'lut', 'mux'):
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
        for k in range(4):
            st.s(t, 100, (k + 1) & 1); t += 6000
        b = os.path.join(out, '%s_%s' % (src, first)); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
        ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b, ncs=NCS)
        if not ok:
            print(src, first, 'BUILD', msg[:300], flush=True); continue
        r = harness.run(b, 'p', st.ev, t // 1000 + 3, gs_bins=['gensim'] + ['gensim_' + n for n in NCS])
        vl = [('S ' if 'SETUP' in l else 'H ') + l.split(' at ')[0].split('.viol ')[-1] for l in r['vvp_out'].split('\n') if 'VIOLATION' in l]
        print('%s_%s vvp %s clean %s ' % (src, first, vl, 'SAME' if harness.same(r) else 'DIFF') +
              ' '.join('%s=%s' % (n, 'same' if harness.same(r, 'gensim_' + n) else 'DIFF') for n in NCS), flush=True)
