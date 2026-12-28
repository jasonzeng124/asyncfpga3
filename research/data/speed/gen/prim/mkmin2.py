#!/usr/bin/env python3
"""mkmin2.py OUTDIR -- minimal netlists of the differences the second gen_prim helper found (same detector as mkmin.py
#4: two sources change in the same ps and reach a RAMB18's CLK and EN, both behind vvp XOR .functors, through equal
ICBUFs; EN = 1 before, so the edge's order is printed as an EN SETUP (EN first) or HOLD (CLK first) line).  Runs vvp,
gensim default and gensim -faithful; GP_GEN selects the generator (the committed one, or a patched copy)."""
import sys, os
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from mknet import NL
from cases import St, ram_net, RAM_D
import harness

MIN = {}
def two(srcf):
    nl = NL()
    c, e = srcf(nl)
    ram_net(nl, {'CLKARDCLK': c, 'ENARDEN': e, 'RSTRAMARSTRAM': nl.ch(105), 'WEA0': nl.ch(106), 'ADDRARDADDR4': nl.ch(104)},
            sorted(RAM_D.items()), ic=500, stagger=False)
    st = St()
    for ch in (104, 106, 105, 100, 101):
        st.s(1000, ch, 1 if ch == 104 else 0)
    st.s(7000, 100, 1); st.s(7000, 101, 1)          # both sources change at 8000; the CLK source's line first
    return nl, st.ev, 12, []

# 5. vvp .functor hops: CARRY4 CO3 from CIN (cin|cyinit, then 4 MUXZ: 5 ACTIVE hops before FID_SAMPLE wakes) on CLK,
#    a latch (#1, no hop) on EN.  vvp: the latch's #1 is armed first -> EN first -> SETUP; the committed gensim
#    evaluates the carry chain at once and can arm the carry's sampler first.
def s5(nl):
    s = nl.ch(100)
    ins = {'CIN': s, 'CYINIT': nl.ngnd, 'S0': nl.nvcc, 'S1': nl.nvcc, 'S2': nl.nvcc, 'S3': nl.nvcc,
           'DI0': nl.ngnd, 'DI1': nl.ngnd, 'DI2': nl.ngnd, 'DI3': nl.ngnd}
    d = {p: 0 for p in ins}; d['CIN'] = 876
    c = nl.carry4(ins, d, arcs={'TCINCO3': 124}, outs=('CO3',))['CO3']
    e = nl.lat(nl.nvcc, nl.ch(101), nl.nvcc, nl.ngnd, [0, 876, 0, 0], tckq=124)
    return c, e
MIN['c4_depth_vs_lat'] = two(s5)

# 6. ICBUF collapse, copy NBA order: two LUTs, ICBUF 876 + arc 124 and ICBUF 376 + arc 624: both copies land at
#    8000 - 1 in the same NBA round; vvp orders them by when they were scheduled (the 376 one first: at 7376), gensim's
#    collapse schedules both at 7000 in stimulus-line order.  -faithful is exact.
def s6(nl):
    c = nl.lut(0xaaaaaaaaaaaaaaaa, [nl.ch(100), None, None, None, None, None], 876, T=[124, None, None, None, None, None], seed=5)
    e = nl.lut(0xaaaaaaaaaaaaaaaa, [nl.ch(101), None, None, None, None, None], 376, T=[624, None, None, None, None, None], seed=6)
    return c, e
MIN['collapse_lut_lutB'] = two(s6)

# 7. ICBUF collapse, copy delay 0: a latch with TCKQ 1 (`d <= #0 D`) lands in the SECOND NBA round of its ps in vvp (the
#    pin thread schedules it), in the first one under the collapse; a SELMUX2_1 on the other pin.
def s7(nl):
    c = nl.lat(nl.nvcc, nl.ch(100), nl.nvcc, nl.ngnd, [0, 999, 0, 0], tckq=1)
    e = nl.mux(nl.ch(101), nl.ch(101), nl.ngnd, [876, 876, 0], T=(124, 124, 124))
    return c, e
MIN['collapse_lat0_mux'] = two(s7)

if __name__ == '__main__':
    out = os.path.abspath(sys.argv[1])
    def v(s): return [('SETUP ' if 'SETUP' in l else 'HOLD ') + l.split(' at ')[0].split('.viol ')[-1] + ' @' + l.split(' at ')[1].split(' ')[0] for l in s.split('\n') if 'VIOLATION' in l]
    for name, (nl, ev, tend, plus) in MIN.items():
        b = os.path.join(out, name); os.makedirs(b, exist_ok=True); nl.write(os.path.join(b, 'net.v'))
        harness.write_stim(os.path.join(b, 'stim.txt'), ev)
        ok, msg = harness.build(open(os.path.join(b, 'net.v')).read(), b)
        if not ok:
            print(name, 'BUILD', msg[:300]); continue
        r = harness.run(b, 'm', ev, tend, plus)
        g = r['res']['gensim']
        print('%-22s %s | default: %s out_same %s | faithful: %s out_same %s' % (name, 'SAME' if harness.same(r) else 'DIFF',
              g['n']['summ'], g['n']['out_same'], g['all']['summ'], g['all']['out_same']))
        print('    vvp:              %s' % v(r['vvp_out']))
        print('    gensim default:   %s' % v(g['n']['gs_out']))
        print('    gensim -faithful: %s' % v(g['all']['gs_out']))
