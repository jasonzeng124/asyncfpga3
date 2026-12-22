#!/usr/bin/env python3
"""exps.py NAME... -- the T267 targeted cases (each a small netlist built with tgen.NL); prints one verdict line each
and writes cases/NAME/result.json.  `exps.py list` lists them."""
import sys, json, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tgen import NL, case

E = {}
def exp(f):
    E[f.__name__] = f
    return f

def buf_init(k):          # LUT INIT: O = A_k (A1..A6 -> k = 1..6)
    return sum(1 << i for i in range(64) if (i >> (k - 1)) & 1)

@exp
def e2_partdepth():
    """two LUTs whose copies land in one NBA batch: X moves on A6 (root of the ?: tree, 5 .part levels in vvp),
    Y on A1 (leaf, none).  vvp wakes Y's sampler first, the generator in batch order."""
    nl = NL()
    f = nl.fclk
    x = nl.lut(buf_init(6), [None, None, None, None, None, (f, 100)], T=[124] * 6)
    y = nl.lut(buf_init(1), [(f, 100)], T=[124] * 6)
    # both outputs on to two more LUTs and an XOR of them at equal arrival
    z = nl.lut(0x6, [(x, 50), (y, 50)], T=[124, 124])
    return nl, '+FCLK_PS=2000 +TEND=20'

@exp
def e2b_partdepth_order():
    """as e2 with X's copy NBA scheduled before Y's (X's ICBUF shorter, its pin arc longer)"""
    nl = NL()
    f = nl.fclk
    x = nl.lut(buf_init(6), [None, None, None, None, None, (f, 90)], T=[None, None, None, None, None, 135])
    y = nl.lut(buf_init(1), [(f, 100)], T=[125])
    z = nl.lut(0x6, [(x, 50), (y, 50)], T=[124, 124])
    return nl, '+FCLK_PS=2000 +TEND=20'

def lutfn(fn):
    """64-bit INIT from a function of the 6 pin values (a1..a6)"""
    return sum(1 << i for i in range(64) if fn(*[(i >> k) & 1 for k in range(6)]))

def _xy_pair(nl, dx=90, dy=100, S=300, W=200):
    """X = A6 xor A5 (root pins: a deep .part chain in vvp), Y = A1 xor A2 (leaf pins); both pulse W ps from +S after
    each fclk edge (+1 sampler); X's copy NBAs are scheduled (dy - dx) ps before Y's into the same slots"""
    f = nl.fclk
    x = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a5 ^ a6), [None, None, None, None, (f, dx), (f, dx)],
               T=[None, None, None, None, S + W + 1 - dx, S + 1 - dx])
    y = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, dy), (f, dy)], T=[S + 1 - dy, S + W + 1 - dy])
    return x, y

@exp
def e2c_ram_order():
    """RAMB18 CLK from X, ADDR4 from Y (equal ICBUFs): vvp's order (Y first) gives a SETUP violation, the
    generator's (X first) a HOLD violation -- if the intra-step order differs"""
    nl = NL()
    x, y = _xy_pair(nl)
    c0, c1 = nl.const(0), nl.const(1)
    pt = {'CLKARDCLK': nl.ic(x, 50), 'ADDRARDADDR4': nl.ic(y, 50), 'ENARDEN': c1, 'RSTRAMARSTRAM': c0}
    for i in range(4):
        pt['WEA%d' % i] = c0
    for i in range(14):
        pt.setdefault('ADDRARDADDR%d' % i, c0)
    for i in range(4):
        pt['DOADO%d' % i] = nl.net()
    nl.raw('RAMB18E1_RAMB18E1', {'TCLK_DO': 500, 'TCLK_DOP': 500, 'TSU_ADDR': 20, 'THD_ADDR': 20}, pt, 'ram0')
    return nl, '+FCLK_PS=2000 +TEND=12'

@exp
def e2d_runt_order():
    """runt monitor on X and Y: both runt (200 ps) in the same ps; RUNT lines print in the samplers' order"""
    nl = NL()
    x, y = _xy_pair(nl)
    return nl, '+FCLK_PS=2000 +TEND=12', dict(rmon=([x, y], nl.ps_out('MAXIGP0ARESETN')))

@exp
def e2e_ram_order_ctl():
    """control for e2c: X on leaf pins too (A1/A2) -> both engines should agree"""
    nl = NL()
    f = nl.fclk
    S, W, dx, dy = 300, 200, 90, 100
    x = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, dx), (f, dx)], T=[S + 1 - dx, S + W + 1 - dx])
    y = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, dy), (f, dy)], T=[S + 1 - dy, S + W + 1 - dy])
    c0, c1 = nl.const(0), nl.const(1)
    pt = {'CLKARDCLK': nl.ic(x, 50), 'ADDRARDADDR4': nl.ic(y, 50), 'ENARDEN': c1, 'RSTRAMARSTRAM': c0}
    for i in range(4):
        pt['WEA%d' % i] = c0
    for i in range(14):
        pt.setdefault('ADDRARDADDR%d' % i, c0)
    for i in range(4):
        pt['DOADO%d' % i] = nl.net()
    nl.raw('RAMB18E1_RAMB18E1', {'TCLK_DO': 500, 'TCLK_DOP': 500, 'TSU_ADDR': 20, 'THD_ADDR': 20}, pt, 'ram0')
    return nl, '+FCLK_PS=2000 +TEND=12'

# ---------------------------------------------------------------- FF: clock vs data at every offset, runts, SR, CE
@exp
def e3a_ff_aperture():
    """FFs clocked by fclk (via ICBUF 200), D = fclk via ICBUF 200+k, k = -40..40: every rising edge has D moving
    k ps from CK -> setup / hold resolution draws (TSU 30 / THD 20, and the default aperture)"""
    nl = NL()
    f = nl.fclk
    qs = []
    for k in list(range(-40, 41, 1)):
        qs.append(nl.ff((f, 200), (f, 200 + k), tsu=30, thd=20, seed=1000 + k))
    for k in range(-30, 31, 3):
        qs.append(nl.ff((f, 200), (f, 200 + k), seed=2000 + k))
    return nl, '+FCLK_PS=2000 +TEND=60'

@exp
def e3a2_ff_aperture_seed7():
    """e3a with +META_SEED=7 +META_TAU_FF=200 +META_FFW=80"""
    nl, _ = E['e3a_ff_aperture']()
    return nl, '+FCLK_PS=2000 +TEND=60 +META_SEED=7 +META_TAU_FF=200 +META_FFW=80'

@exp
def e3b_ff_runt_clock():
    """CK = fclk@a xor fclk@a+w: high pulses of w = 5..140 ps on the clock pin (FF_MPW 70 / WMPW 40 law), D toggling"""
    nl = NL()
    f = nl.fclk
    for w in list(range(5, 141, 5)) + [49, 50, 51, 69, 70, 71, 89, 90, 91]:
        ck = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 100), (f, 100 + w)], T=[124, 124])
        d = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: 1 - a1), [(f, 150)], T=[124])
        nl.ff((ck, 50), (d, 30), seed=3000 + w, tckq=99)
    return nl, '+FCLK_PS=3000 +TEND=60'

@exp
def e3b2_ff_runt_clock_mpw():
    """e3b with +FF_MPW=90 +FF_MPW_WIN=60 +META_SEED=3"""
    nl, _ = E['e3b_ff_runt_clock']()
    return nl, '+FCLK_PS=3000 +TEND=60 +FF_MPW=90 +FF_MPW_WIN=60 +META_SEED=3'

@exp
def e3c_ff_sr_ce():
    """ASYNC / sync SR pulses and CE moving near the clock, SRVAL 1, INIT 1, CE driven x at start"""
    nl = NL()
    f = nl.fclk
    rst = nl.ps_out('MAXIGP0ARESETN')
    for k in range(-30, 31, 6):
        sr = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & (1 - a2)), [(f, 300 + k), (f, 330 + k)], T=[124, 124])
        ce = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(f, 260 + k), (rst, 20)], T=[124, 124])
        nl.ff((f, 400), (f, 380 + k), ce=(ce, 10), sr=(sr, 10), asyn=1, srval=1, init=1, seed=4000 + k)
        nl.ff((f, 400), (f, 380 + k), ce=(ce, 10), sr=(sr, 10), asyn=0, srval=0, init=0, seed=5000 + k)
    return nl, '+FCLK_PS=2000 +TEND=60'

@exp
def e3d_ff_same_step():
    """D pin changes exactly 1 ps after CK pin (its copy and the CK copy land in one step), and 0 / 2 ps"""
    nl = NL()
    f = nl.fclk
    for k in (-1, 0, 1, 2):
        nl.ff((f, 100), (f, 100 + k), tsu=5, thd=5, seed=6000 + k)
        nl.ff((f, 100), (f, 100 + k), tsu=1, thd=1, seed=6100 + k)
    return nl, '+FCLK_PS=2000 +TEND=40'

# ---------------------------------------------------------------- X / Z
@exp
def e5a_unconnected_pins():
    """unconnected data pins: MUX D0, CARRY4 DI0 / CIN, FF D, LAT D, LUT A3; an undriven net into a FF D and PS7 RDATA0"""
    nl = NL()
    f = nl.fclk
    m = nl.mux(None, (f, 100), (f, 150))                     # D0 unconnected: s0=0 passes D0
    c = nl.carry4({'S0': (f, 120), 'CYINIT': (f, 130)})       # DI0, CIN unconnected
    q1 = nl.ff((f, 200), None)                                # D unconnected
    l1 = nl.lat((f, 200), None)                               # D unconnected, open when CK high
    und = nl.net()                                            # a declared net nothing drives
    q2 = nl.ff((f, 200), (und, None))
    lu = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 | a3), [(f, 100)], T=[124])
    nl.ps_in('MAXIGP0RDATA0', und, None)
    nl.ps_in('MAXIGP0RDATA1', q1, 50)
    nl.ps_in('MAXIGP0RDATA2', m, 50)
    nl.ps_in('MAXIGP0RVALID', nl.ps_out('MAXIGP0ARVALID'), 50)
    nl.ps_in('MAXIGP0BVALID', nl.ps_out('MAXIGP0AWVALID'), 50)
    return nl, '+FCLK_PS=2000 +TEND=200'

@exp
def e5b_x_logic():
    """x propagation: LUT / MUX / CARRY4 / FF / LAT on nets that stay x until the reset releases (aresetn via a LUT
    with an x-select), CE x, SR x"""
    nl = NL()
    f = nl.fclk
    rst = nl.ps_out('MAXIGP0ARESETN')
    und = nl.net()
    xs = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & a2), [(rst, 20), (f, 30)], T=[124, 124])   # x-free
    xx = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(und, 20), (f, 30)], T=[124, 124])   # always x
    m = nl.mux((f, 10), (xs, 10), (xx, 10))
    m2 = nl.mux((f, 10), (f, 10), (xx, 10))                  # x select, equal data -> defined
    c = nl.carry4({'S0': (xx, 5), 'S1': (f, 7), 'DI0': (f, 9), 'DI1': (xs, 11), 'CYINIT': (rst, 13), 'S2': (m, 3), 'DI2': (m2, 3)})
    q = nl.ff((f, 200), (xs, 10), ce=(xx, 5), sr=(c['CO1'], 5))
    q2 = nl.ff((m2, 200), (c['O2'], 10), ce=(rst, 5))
    l = nl.lat((xx, 30), (f, 10), ce=(rst, 5))
    l2 = nl.lat((f, 30), (c['CO2'], 10), sr=(xx, 5), init=1, srval=1)
    return nl, '+FCLK_PS=2000 +TEND=80'

# ---------------------------------------------------------------- time 0
@exp
def e6a_time0():
    """time-0 sources: LUT INIT constant (no pins), FF INIT 1, LAT INIT 1, PSEUDO_VCC/GND through D=0 / D=5 ICBUFs and
    straight into pins, a LUT pin straight on aresetn, a MUX / CARRY4 on constants"""
    nl = NL()
    f = nl.fclk
    c0, c1 = nl.const(0), nl.const(1)
    k1 = nl.lut(0xffffffffffffffff, [], T=[])
    k0 = nl.lut(0, [], T=[])
    q1 = nl.ff((f, 200), (k1, 10), init=1)
    q0 = nl.ff((f, 200), (k0, 0), init=1, srval=1, sr=(c0, 0))
    l1 = nl.lat((c0, 0), (f, 10), init=1)
    a = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2 ^ a3), [(c1, 0), (c1, None), (q1, 0)], T=[1, 124, 2])
    b = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 & a2), [(nl.ps_out('MAXIGP0ARESETN'), None), (l1, 3)], T=[124, 124])
    m = nl.mux((c0, 0), (c1, 0), (q0, 0), T=(1, 1, 1))
    c = nl.carry4({'CYINIT': (c1, 0), 'S0': (c0, 0), 'DI0': (c1, 0), 'S1': (c1, 5), 'DI1': (c0, 5)})
    d = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 | a2), [(c['CO0'], 0), (c['O1'], 0)], T=[1, 1])
    e = nl.lut(lutfn(lambda a1, a2, a3, a4, a5, a6: a1 ^ a2), [(k1, 0), (m, 0)], T=[0, 0])
    nl.ff((f, 200), (e, 0), init=0)
    return nl, '+FCLK_PS=2000 +TEND=20'

if __name__ == '__main__':
    names = sys.argv[1:] or list(E)
    if names == ['list']:
        for k, f in E.items():
            print(k, '-', (f.__doc__ or '').split('\n')[0])
        sys.exit()
    for n in names:
        r = E[n]()
        nl, plus = r[0], r[1]
        kw = r[2] if len(r) > 2 else {}
        res = case(n, nl, plus, **kw)
        print('%-28s %s' % (n, res.get('verdict') or res.get('gen') or res.get('vvp')))
        for k in ('default', 'faithful'):
            if k in res and res[k]['verdict'] != 'SAME':
                print('   %s: L1 %d L2 %d L3 %d/%d  first %s' % (k, res[k]['L1_nets_diff'], res[k]['L2_nets_diff'],
                      res[k]['L3_steps_diff'], res[k]['L3_steps'], [x for x in res[k]['L1_first'] + res[k]['L2_first'] + res[k]['L3_first']
                      if not x.startswith('(%d,' % max(res[k]['last_t_v'] or 0, res[k]['last_t_g'] or 0))][:2]))
        if not res.get('log_same', True):
            print('   log vvp', res.get('log_v'), '\n   log gen', res.get('log_g'))
