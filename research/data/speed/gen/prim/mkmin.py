#!/usr/bin/env python3
"""mkmin.py OUTDIR -- the minimal netlists of the differences found, each with its stimulus; run on vvp and gensim
(and on GP_GEN's generator: point it at a patched copy to check a fix).  Prints the verdict lines of both."""
import sys, os
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from mknet import NL
from cases import St, ram_net, RAM_D, X, Z
import harness

MIN = {}

# 1. ?: with an x / z select and both data z: vvp's MUXZ passes z, gensim's k_tern gives x
nl = NL(); o = nl.mux(nl.ch(100), nl.ch(101), nl.ch(102), 300, T=(97, 98, 155))
st = St(); st.s(1000, 100, Z); st.s(1000, 101, Z); st.s(1000, 102, 0); st.s(3000, 102, X)
MIN['mux_zz_xsel'] = (nl, st.ev, 6, [])

# 2. RAMB18: CLK and ADDR4 change in the same ps (equal ICBUFs from two stimulus lines, CLK's line first)
nl = NL(); ram_net(nl, {'CLKARDCLK': nl.ch(100), 'ADDRARDADDR4': nl.ch(101)}, sorted(RAM_D.items()), ic=500, stagger=False)
st = St(); st.s(1000, 100, 0); st.s(1000, 101, 0); st.s(3000, 100, 1); st.s(3000, 101, 1)
MIN['ram_clk_addr_tie'] = (nl, st.ev, 6, [])

# 3. the same with WEA0 instead of ADDR4 and EN = 0: vvp prints a SETUP VIOLATION WE line (the gate fails the run),
#    gensim prints nothing (the hold check needs the edge's enable)
nl = NL(); ram_net(nl, {'CLKARDCLK': nl.ch(100), 'WEA0': nl.ch(101), 'ENARDEN': nl.ch(102)}, sorted(RAM_D.items()), ic=500, stagger=False)
st = St(); st.s(1000, 100, 0); st.s(1000, 101, 0); st.s(1000, 102, 0); st.s(3000, 100, 1); st.s(3000, 101, 1)
MIN['ram_clk_we_tie_en0'] = (nl, st.ev, 6, [])

# 4. source order: a latch (#1 evaluation) and a SELMUX2_1 (1 ps sampler) whose outputs change in the same ps reach a
#    RAM's CLK and RST (both behind XOR functors) through equal ICBUFs; EN = 0, so only a RST-first order prints a line
nl = NL()
a, b = nl.ch(100), nl.ch(101)
lq = nl.lat(nl.ch(103), a, nl.ch(103), nl.ch(104), [50, 876, 50, 50], tckq=124)
mo = nl.mux(b, b, nl.ngnd, [876, 876, 0], T=(124, 124, 124))
ram_net(nl, {'CLKARDCLK': lq, 'RSTRAMARSTRAM': mo, 'ENARDEN': nl.ch(102)}, sorted(RAM_D.items()), ic=500, stagger=False)
st = St(); st.s(1000, 103, 1); st.s(1000, 104, 0); st.s(1000, 102, 0); st.s(1000, 100, 0); st.s(1000, 101, 0)
st.s(6000, 101, 1); st.s(6000, 100, 1)        # the mux's line first: gensim samples the mux first
MIN['src_order_lat_mux_rst'] = (nl, st.ev, 12, [])

if __name__ == '__main__':
    out = os.path.abspath(sys.argv[1])
    for name, (nl, ev, tend, plus) in MIN.items():
        b = os.path.join(out, name); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
        harness.write_stim(os.path.join(b, 'stim.txt'), ev)
        ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b)
        if not ok:
            print(name, 'BUILD', msg[:300]); continue
        r = harness.run(b, 'm', ev, tend, plus)
        g = r['res']['gensim']
        print('%-24s %s | n: %s %s | all: %s' % (name, 'SAME' if harness.same(r) else 'DIFF', g['n']['summ'], g['n']['diffs'][:2], g['all']['summ']))
        vl = [l for l in r['vvp_out'].split('\n') if l.startswith('RAMB18')]
        gl = [l for l in g['n']['gs_out'].split('\n') if l.startswith('RAMB18')]
        print('    vvp:    %s' % (vl or '-'))
        print('    gensim: %s' % (gl or '-'))
